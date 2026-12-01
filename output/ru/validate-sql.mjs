import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
import { PGlite } from '@electric-sql/pglite';

const readJson = async file => JSON.parse(await readFile(`output/ru/${file}`, 'utf8'));
const plan = await readJson('species-distribution.json');
const source = await readJson('promotion-source-backup.json');
const shared = await readJson('shared-species-backup-20261201.json');
const db = new PGlite();
const normalize = row => Object.fromEntries(Object.entries(row).map(([key, value]) => [key,
  ['weight_min','weight_max','base_catch_rate','rare_weight','season_weight','strength','alertness','burst_multiplier'].includes(key) && value !== null ? Number(value) : value]));
try {
  await db.exec(`CREATE TABLE species (
    id uuid PRIMARY KEY,created_at timestamptz,information text,location text,name text,image text,
    rarity text,weight_min numeric,weight_max numeric,base_catch_rate numeric,active_time text,
    rare_weight numeric,experience_point bigint,fish_type text,strength numeric,alertness numeric,
    burst_multiplier numeric,season_weight numeric,classify text
  ); CREATE TABLE species_in_vault (LIKE species INCLUDING ALL);
  CREATE TABLE countries(id uuid PRIMARY KEY,code text);
  CREATE TABLE zones(id uuid PRIMARY KEY DEFAULT gen_random_uuid(),code text);
  CREATE TABLE fishing_areas(id uuid PRIMARY KEY DEFAULT gen_random_uuid(),country_id uuid REFERENCES countries(id),
    title text,location jsonb,zone_id uuid REFERENCES zones(id),timezone text,scene_path text,fishing_boundary jsonb,is_available boolean);
  CREATE TABLE species_in_area(area_id uuid REFERENCES fishing_areas(id),species_id uuid REFERENCES species(id),weight_rate integer,PRIMARY KEY(area_id,species_id));
  INSERT INTO countries VALUES('9c4d0153-dd42-4e57-92c8-22e40d03c417','RU');
  INSERT INTO zones(code) VALUES('LAKES'),('RIVERLANDS'),('SWAMPLANDS'),('COASTAL');`);
  await db.query('INSERT INTO species_in_vault SELECT * FROM jsonb_populate_recordset(NULL::species_in_vault,$1::jsonb)', [JSON.stringify(source)]);
  await db.query('INSERT INTO species SELECT * FROM jsonb_populate_recordset(NULL::species,$1::jsonb)', [JSON.stringify(shared)]);
  const sql = await readFile('scripts/supabase/seed-ru-content.sql', 'utf8');
  for (let pass = 0; pass < 2; pass++) {
    await db.exec(sql);
    const { rows: [counts] } = await db.query(`SELECT (SELECT count(*)::int FROM species) species,
      (SELECT count(*)::int FROM species_in_vault) vault,(SELECT count(*)::int FROM fishing_areas) areas,
      (SELECT count(*)::int FROM species_in_area) memberships`);
    assert.deepEqual(counts, { species: 43, vault: 0, areas: 10, memberships: 89 });
  }
  for (const original of source) {
    const { rows: [row] } = await db.query('SELECT to_jsonb(s) AS data FROM species s WHERE id=$1', [original.id]);
    const promoted = plan.promoted.find(s => s.id === original.id);
    assert.deepEqual(row.data, { ...normalize(original), created_at: row.data.created_at, location: 'RU', image: promoted.image, fish_type: promoted.fish_type });
  }
  for (const original of shared) {
    const { rows: [row] } = await db.query('SELECT to_jsonb(s) AS data FROM species s WHERE id=$1', [original.id]);
    assert.deepEqual(row.data, { ...normalize(original), created_at: row.data.created_at, location: `${original.location},RU` });
  }
  for (const area of plan.areas) {
    const { rows } = await db.query('SELECT s.name,sa.weight_rate FROM species_in_area sa JOIN species s ON s.id=sa.species_id JOIN fishing_areas a ON a.id=sa.area_id WHERE a.scene_path=$1', [area.scene_path]);
    assert.deepEqual(Object.fromEntries(rows.map(r => [r.name,r.weight_rate])), Object.fromEntries(area.species.map(s => [s.name,s.weight_rate])));
  }
  console.log('Passed: 25 promotions preserve source stats, 18 shared records preserve portraits, 10 areas, 89 memberships, idempotent rerun.');
} finally { await db.close(); }
