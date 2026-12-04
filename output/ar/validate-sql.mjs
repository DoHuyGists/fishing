import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
import { PGlite } from '@electric-sql/pglite';
const read=async n=>JSON.parse(await readFile('output/ar/'+n,'utf8'));
const backup=await read('database-backup.json'),plan=await read('species-distribution.json');
const metadata=await read('database-metadata.json');
const db=new PGlite();
try {
for(const table of ['species','species_in_vault','fishing_areas','species_in_area']){
const fields=metadata.columns.filter(c=>c.table_name===table).map(c=>c.column_name+' '+c.data_type+(c.column_default?' DEFAULT '+c.column_default:'')+(c.is_nullable==='NO'?' NOT NULL':''));
fields.push(table==='species_in_area'?'PRIMARY KEY(area_id,species_id)':'PRIMARY KEY(id)');
await db.exec('CREATE TABLE '+table+'('+fields.join(',')+')');
}
await db.exec("CREATE TABLE countries(id uuid PRIMARY KEY,code text); CREATE TABLE zones(id uuid PRIMARY KEY,code text);");
await db.exec('CREATE TABLE depth_scope(id uuid PRIMARY KEY)');
for(const constraint of metadata.constraints){
if(!constraint.definition.startsWith('PRIMARY KEY'))await db.exec('ALTER TABLE '+constraint.table+' ADD '+constraint.definition);
}
await db.query('INSERT INTO countries VALUES($1,$2)',[plan.country_id,'AR']);
for(const z of metadata.zones)await db.query('INSERT INTO zones VALUES($1,$2)',[z.id,z.code]);
await db.query('INSERT INTO species_in_vault SELECT * FROM jsonb_populate_recordset(NULL::species_in_vault,$1::jsonb)',[JSON.stringify(backup.vault)]);
await db.query('INSERT INTO species SELECT * FROM jsonb_populate_recordset(NULL::species,$1::jsonb)',[JSON.stringify(backup.shared)]);
const sql=await readFile('scripts/supabase/seed-ar-content.sql','utf8');
for(let pass=0;pass<2;pass++){
await db.exec(sql);
const {rows:[counts]}=await db.query('SELECT (SELECT count(*)::int FROM species) species,(SELECT count(*)::int FROM species_in_vault) vault,(SELECT count(*)::int FROM fishing_areas) areas,(SELECT count(*)::int FROM species_in_area) memberships');
assert.deepEqual(counts,{species:34,vault:0,areas:10,memberships:75});
}
for(const before of [...backup.vault,...backup.shared]){
const {rows:[{data:after}]}=await db.query('SELECT to_jsonb(s) data FROM species s WHERE id=$1',[before.id]);
const spec=plan.promoted.find(s=>s.id===before.id);
for(const [key,value] of Object.entries(before)){
if(['image','location','fish_type','created_at'].includes(key))continue;
if(typeof value==='number')assert.equal(Number(after[key]),value,key);else assert.deepEqual(after[key],value,key);
}
assert.equal(new Date(after.created_at).getTime(),new Date(before.created_at).getTime());
assert.equal(after.location,spec?'AR':before.location+',AR');
assert.equal(after.image,spec?spec.image:before.image);
assert.equal(after.fish_type,spec?spec.fish_type:before.fish_type);
}
for(const area of plan.areas){
const {rows}=await db.query('SELECT s.name,sa.weight_rate FROM species_in_area sa JOIN species s ON s.id=sa.species_id JOIN fishing_areas a ON a.id=sa.area_id WHERE a.scene_path=$1',[area.scene_path]);
assert.deepEqual(Object.fromEntries(rows.map(s=>[s.name,s.weight_rate])),Object.fromEntries(area.species.map(s=>[s.name,s.weight_rate])));
}
console.log('Passed two seed runs: 23 preserved promotions, 11 shared species, 10 areas, 75 memberships, idempotent.');
}catch(error){console.error(error.message);process.exitCode=1;}finally{await db.close();}
