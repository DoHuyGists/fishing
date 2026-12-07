import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
const read=async name=>JSON.parse(await readFile('output/in/'+name,'utf8'));
const result=await read('database-verification.json');
const before=await read('database-backup.json');
const promoted=await read('promoted.json');
const shared=await read('shared.json');
const areas=await read('areas.json');
const links=await read('species-distribution.json');
assert.equal(result.areas.length,10);
assert.equal(result.species.length,35);
assert.equal(result.vault_remaining,0);
assert.equal(result.memberships.length,83);
for(const area of areas){
  const actual=result.areas.find(a=>a.scene_path===area.scene_path);
  assert.ok(actual,area.title);assert.equal(actual.title,area.title);
  assert.equal(actual.country_id,'0489a157-d390-42e6-919d-187734945fae');
  assert.equal(actual.is_available,true);assert.equal(actual.timezone,area.timezone);
  assert.deepEqual(actual.location,area.location);assert.deepEqual(actual.fishing_boundary,area.fishing_boundary);
}
for(const original of [...before.vault,...before.species]){
  const actual=result.species.find(s=>s.id===original.id);assert.ok(actual,original.name);
  for(const [key,value] of Object.entries(original)){
    if(['location','image','fish_type'].includes(key))continue;
    assert.deepEqual(actual[key],value,original.name+' '+key);
  }
  const promotion=promoted.find(s=>s.id===original.id);
  assert.equal(actual.image,promotion?promotion.image:original.image);
  assert.equal(actual.fish_type,promotion?promotion.fish_type:original.fish_type);
  assert.equal(actual.location,promotion?promotion.location:[...new Set([...(original.location||'').split(','),...(shared.find(s=>s.id===original.id)?.countries||'').split(',')].filter(Boolean))].join(','));
}
for(const link of links){
  const actual=result.memberships.find(m=>m.scene_path===link.scene_path&&m.species_id===link.species_id);
  assert.ok(actual,link.scene_path+' '+link.name);assert.equal(actual.weight_rate,link.weight_rate);
}
console.log('Remote read-back passed: 10 areas, 20 preserved promotions, 15 shared tags, 83 memberships, 0 selected vault records.');
