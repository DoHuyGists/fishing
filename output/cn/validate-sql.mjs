import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
import { PGlite } from '@electric-sql/pglite';

// Exercise the actual SQL locally against the backed-up catalog records.
const backup = JSON.parse(await readFile('output/cn/database-backup-20261201.json', 'utf8'));
const shared = JSON.parse(await readFile('output/cn/shared-species-backup-20261201.json', 'utf8'));
const plan = JSON.parse(await readFile('output/cn/species-distribution.json', 'utf8'));
const db = new PGlite();
try {
  await db.exec(`CREATE TABLE public.species (
    id uuid PRIMARY KEY, created_at timestamptz, information text, location text,
    name text, image text, rarity text, weight_min numeric, weight_max numeric,
    base_catch_rate numeric, active_time text, rare_weight numeric, experience_point bigint,
    fish_type text, strength numeric, alertness numeric, burst_multiplier numeric,
    season_weight numeric, classify text
  ); CREATE TABLE public.species_in_vault (LIKE public.species INCLUDING ALL);
  CREATE TABLE public.countries(id uuid PRIMARY KEY,code text);
  CREATE TABLE public.zones(id uuid PRIMARY KEY DEFAULT gen_random_uuid(),code text);
  CREATE TABLE public.fishing_areas(
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),country_id uuid REFERENCES public.countries(id),
    title text,location jsonb,zone_id uuid REFERENCES public.zones(id),timezone text,
    scene_path text,fishing_boundary jsonb,is_available boolean
  ); CREATE TABLE public.species_in_area(
    area_id uuid REFERENCES public.fishing_areas(id),species_id uuid REFERENCES public.species(id),
    weight_rate integer,PRIMARY KEY(area_id,species_id)
  ); INSERT INTO public.countries VALUES('a4b96157-0f9f-4431-9d02-3522378b3773','CN');
  INSERT INTO public.zones(code) VALUES('LAKES'),('RIVERLANDS'),('COASTAL');`);
  await db.query('INSERT INTO public.species_in_vault SELECT * FROM jsonb_populate_recordset(NULL::public.species_in_vault,$1::jsonb)', [JSON.stringify(backup.vault)]);
  await db.query('INSERT INTO public.species SELECT * FROM jsonb_populate_recordset(NULL::public.species,$1::jsonb)', [JSON.stringify(shared)]);
  const scripts = await Promise.all(['promote-cn-species.sql', 'insert-cn-fishing-areas.sql', 'seed-cn-distribution.sql'].map(f => readFile(`scripts/supabase/${f}`, 'utf8')));
  for (let pass = 0; pass < 2; pass++) {
    for (const sql of scripts) await db.exec(sql);
    const { rows: [counts] } = await db.query(`SELECT
      (SELECT count(*)::int FROM public.species) species,
      (SELECT count(*)::int FROM public.species_in_vault) vault,
      (SELECT count(*)::int FROM public.fishing_areas) areas,
      (SELECT count(*)::int FROM public.species_in_area) memberships`);
    assert.deepEqual(counts, { species: 28, vault: 0, areas: 10, memberships: 79 });
  }
  for (const original of backup.vault) {
    const { rows: [row] } = await db.query('SELECT to_jsonb(s) AS data FROM public.species s WHERE id=$1', [original.id]);
    const expected = { ...original, location: 'CN', image: `/fish/CN/${original.name.replaceAll(' ', '-')}.webp` };
    if (['Blackhead seabream', 'Large yellow croaker', 'Yellow croaker', 'Japanese Spanish mackerel'].includes(original.name)) expected.fish_type = 'salt_water';
    // PostgreSQL normalizes the timestamp representation when converting to JSON.
    expected.created_at = row.data.created_at;
    assert.deepEqual(row.data, expected);
  }
  for (const area of plan.areas) {
    const { rows } = await db.query('SELECT s.name,sa.weight_rate FROM public.species_in_area sa JOIN public.species s ON s.id=sa.species_id JOIN public.fishing_areas a ON a.id=sa.area_id WHERE a.scene_path=$1', [area.scene_path]);
    assert.deepEqual(Object.fromEntries(rows.map(r => [r.name,r.weight_rate])), area.species);
  }
  console.log('Local SQL validation passed: 23 promotions, 10 areas, 79 memberships; reruns are idempotent and source stats are preserved.');
} finally { await db.close(); }
