import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
const read=async n=>JSON.parse(await readFile('output/kh/'+n,'utf8'));
const plan=await read('species-distribution.json'),backup=await read('database-backup.json'),remote=await read('database-verification.json');
assert.equal(remote.vault_remaining,0);assert.equal(remote.species.length,33);assert.equal(remote.areas.length,10);assert.equal(remote.memberships.length,97);
for(const before of backup.vault){
const after=remote.species.find(s=>s.id===before.id),spec=plan.promoted.find(s=>s.id===before.id);
assert.deepEqual(after,{...before,location:'KH',image:spec.image,fish_type:spec.fish_type});
}
for(const before of backup.species){
const after=remote.species.find(s=>s.id===before.id);
assert.deepEqual(after,{...before,location:before.location+',KH'});
}
for(const expected of plan.areas){
const actual=remote.areas.find(a=>a.scene_path===expected.scene_path);
for(const key of ['title','location','timezone','fishing_boundary'])assert.deepEqual(actual[key],expected[key]);
assert.equal(actual.country_id,plan.country_id);assert.equal(actual.is_available,true);
assert.equal(actual.zone_id,backup.zones.find(z=>z.code===expected.zone_code).id);
assert.equal(actual.allow_depth_tool,false);assert.equal(actual.survival_mode,false);assert.equal(actual.max_depth,null);
const links=remote.memberships.filter(m=>m.scene_path===expected.scene_path);
assert.deepEqual(Object.fromEntries(links.map(m=>[m.species_id,m.weight_rate])),Object.fromEntries(expected.species.map(s=>[s.id,s.weight_rate])));
assert.ok(links.every(m=>m.depth_scope_id===null));
}
console.log('Remote verified: 10 available areas, 13 preserved promotions and image paths, 20 shared species, 97 memberships, zero selected vault rows.');
