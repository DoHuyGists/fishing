import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
import { PGlite } from '@electric-sql/pglite';

const read = async file => JSON.parse(await readFile('output/kr-kp/' + file, 'utf8'));
const backup = await read('database-backup.json');
const metadata = await read('database-metadata.json');
const promotions = await read('promoted.json');
const shared = await read('shared.json');
const plan = await read('species-distribution.json');
const db = new PGlite();
try {
  await db.exec('CREATE TABLE countries(id uuid PRIMARY KEY,code text); CREATE TABLE zones(id uuid PRIMARY KEY,code text); CREATE TABLE depth_scope(id uuid PRIMARY KEY);');
  for (const table of ['species', 'species_in_vault', 'fishing_areas', 'species_in_area']) {
    const fields = backup.columns.filter(c => c.table_name === table).map(c => c.column_name + ' ' + c.data_type + (c.column_default ? ' DEFAULT ' + c.column_default : '') + (c.is_nullable === 'NO' ? ' NOT NULL' : ''));
    fields.push(table === 'species_in_area' ? 'PRIMARY KEY(area_id,species_id)' : 'PRIMARY KEY(id)');
    await db.exec('CREATE TABLE ' + table + '(' + fields.join(',') + ')');
  }
  for (const constraint of metadata.constraints) {
    if (!constraint.definition.startsWith('PRIMARY KEY')) await db.exec('ALTER TABLE ' + constraint.table + ' ADD ' + constraint.definition);
  }
  for (const c of backup.countries) await db.query('INSERT INTO countries VALUES($1,$2)', [c.id,c.code]);
  for (const z of backup.zones) await db.query('INSERT INTO zones VALUES($1,$2)', [z.id,z.code]);
  await db.query('INSERT INTO species_in_vault SELECT * FROM jsonb_populate_recordset(NULL::species_in_vault,$1::jsonb)', [JSON.stringify(backup.vault)]);
  await db.query('INSERT INTO species SELECT * FROM jsonb_populate_recordset(NULL::species,$1::jsonb)', [JSON.stringify(backup.species)]);
  const sql = await readFile('scripts/supabase/seed-kr-kp-content.sql','utf8');
  for (let pass = 0; pass < 2; pass++) {
    await db.exec(sql);
    const { rows: [counts] } = await db.query('SELECT (SELECT count(*)::int FROM species) species,(SELECT count(*)::int FROM species_in_vault) vault,(SELECT count(*)::int FROM fishing_areas) areas,(SELECT count(*)::int FROM species_in_area) memberships');
    assert.deepEqual(counts, { species: backup.vault.length + backup.species.length, vault: 0, areas: 20, memberships: 189 });
  }
  for (const before of [...backup.vault, ...backup.species]) {
    const { rows: [{ data: after }] } = await db.query('SELECT to_jsonb(s) data FROM species s WHERE id=$1', [before.id]);
    const promoted = promotions.find(s => s.id === before.id);
    for (const [key,value] of Object.entries(before)) {
      if (['location','image','fish_type','created_at'].includes(key)) continue;
      if (typeof value === 'number') assert.equal(Number(after[key]), value, key); else assert.deepEqual(after[key],value,key);
    }
    assert.equal(new Date(after.created_at).getTime(), new Date(before.created_at).getTime());
    assert.equal(after.image, promoted ? promoted.image : before.image);
    assert.equal(after.fish_type, promoted ? promoted.fish_type : before.fish_type);
    const expected = promoted ? promoted.location : [...new Set([...(before.location || '').split(','), ...(shared.find(s => s.id === before.id)?.countries || [])].filter(Boolean))].join(',');
    assert.equal(after.location, expected);
  }
  for (const area of plan) {
    const { rows } = await db.query('SELECT s.name,sa.weight_rate FROM species_in_area sa JOIN species s ON s.id=sa.species_id JOIN fishing_areas a ON a.id=sa.area_id WHERE a.scene_path=$1', [area.scene_path]);
    assert.deepEqual(Object.fromEntries(rows.map(s => [s.name,s.weight_rate])), Object.fromEntries(area.species.map(s => [s.name,s.weight_rate])));
  }
  console.log('Passed two seed runs: 23 preserved promotions, 18 shared species, 20 areas, 189 memberships; idempotent.');
} finally {
  await db.close();
}
