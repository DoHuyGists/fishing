import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
import { PGlite } from '@electric-sql/pglite';

const plan = JSON.parse(await readFile('output/vn/species-distribution.json', 'utf8'));
const sources = JSON.parse(await readFile('output/vn/promotion-source-backup.json', 'utf8'));
const backup = JSON.parse(await readFile('output/vn/database-backup.json', 'utf8'));
const sql = await readFile('scripts/supabase/seed-vn-forest-species.sql', 'utf8');
const db = new PGlite();
try {
  const columns = Object.keys(sources[0]).map(key => {
    const type = key === 'id' ? 'uuid PRIMARY KEY' : key === 'created_at' ? 'timestamptz' : typeof sources[0][key] === 'number' ? 'numeric' : 'text';
    return `"${key}" ${type}`;
  }).join(',');
  await db.exec(`CREATE TABLE species(${columns}); CREATE TABLE species_in_vault(LIKE species INCLUDING ALL);
    CREATE TABLE fishing_areas(id uuid PRIMARY KEY, created_at timestamptz,country_id uuid,is_available boolean,title text,location jsonb,scene_path text,fishing_boundary jsonb,zone_id uuid,max_depth bigint,timezone text,allow_depth_tool boolean,survival_mode boolean);
    CREATE TABLE species_in_area(id uuid DEFAULT gen_random_uuid(),area_id uuid REFERENCES fishing_areas(id),species_id uuid REFERENCES species(id),weight_rate integer NOT NULL,depth_scope_id uuid,boundary jsonb,PRIMARY KEY(area_id,species_id));`);
  for (const [table, rows] of [['species_in_vault', sources], ['species', backup.shared], ['fishing_areas', backup.areas]]) {
    for (const row of rows) await db.query(`INSERT INTO ${table} SELECT (jsonb_populate_record(NULL::${table},$1::jsonb)).*`, [JSON.stringify(row)]);
  }
  for (let run = 1; run <= 2; run++) {
    await db.exec(sql);
    assert.equal((await db.query('SELECT count(*)::int AS n FROM species_in_vault')).rows[0].n, 0);
    assert.equal((await db.query('SELECT count(*)::int AS n FROM species_in_area')).rows[0].n, 28);
    for (const source of sources) {
      const expected = { ...source, location: 'VN', image: plan.promoted.find(p => p.id === source.id).image };
      const { rows } = await db.query('SELECT to_jsonb(s)=$2::jsonb AS matches FROM species s WHERE id=$1', [source.id, JSON.stringify(expected)]);
      assert.equal(rows[0].matches, true, source.name);
    }
    for (const area of plan.areas) for (const fish of area.fish) {
      const { rows } = await db.query('SELECT weight_rate,depth_scope_id,boundary FROM species_in_area WHERE area_id=$1 AND species_id=$2', [area.id,fish.id]);
      assert.deepEqual(rows, [{ weight_rate:fish.weight_rate,depth_scope_id:null,boundary:null }]);
    }
    for (const area of backup.areas) {
      assert.equal((await db.query('SELECT to_jsonb(a)=$2::jsonb AS matches FROM fishing_areas a WHERE id=$1', [area.id,JSON.stringify(area)])).rows[0].matches,true);
    }
    for (const original of backup.shared) {
      const { rows } = await db.query("SELECT (to_jsonb(s)-'location')=($2::jsonb-'location') AS matches, location FROM species s WHERE id=$1", [original.id,JSON.stringify(original)]);
      assert.equal(rows[0].matches,true,original.name);
      assert.equal(rows[0].location.split(',').filter(x => x.trim()==='VN').length,1,original.name);
    }
    console.log(`Run ${run}: 10 promotions, 28 memberships, source fields and area settings preserved.`);
  }
} finally { await db.close(); }
