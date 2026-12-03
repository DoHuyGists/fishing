import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
const read=async n=>JSON.parse(await readFile('output/gl/'+n,'utf8'));
const plan=await read('species-distribution.json'),backup=await read('database-backup.json'),remote=await read('database-verification.json');
assert.equal(remote.vault_remaining,0);
assert.equal(remote.species.length,14);
assert.equal(remote.areas.length,10);
assert.equal(remote.memberships.length,66);
for(const before of backup.vault){
const after=remote.species.find(s=>s.id===before.id),spec=plan.promoted.find(s=>s.id===before.id);
assert.deepEqual(after,{...before,location:'GL',image:spec.image,fish_type:spec.fish_type});
}
for(const expected of plan.areas){
const actual=remote.areas.find(a=>a.scene_path===expected.scene_path);
for(const key of ['title','location','timezone','fishing_boundary'])assert.deepEqual(actual[key],expected[key]);
assert.equal(actual.country_id,plan.country_id);assert.equal(actual.is_available,true);
assert.equal(actual.allow_depth_tool,false);assert.equal(actual.survival_mode,false);
const links=remote.memberships.filter(m=>m.scene_path===expected.scene_path);
assert.deepEqual(Object.fromEntries(links.map(m=>[m.species_id,m.weight_rate])),Object.fromEntries(expected.species.map(s=>[s.id,s.weight_rate])));
}
console.log('Remote verified: 10 available areas, 14 source-preserving promotions and image paths, 66 memberships, zero selected vault rows.');
