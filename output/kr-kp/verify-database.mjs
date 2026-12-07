import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
const read = async file => JSON.parse(await readFile('output/kr-kp/' + file, 'utf8'));
const actual = await read('database-verification.json');
const backup = await read('database-backup.json');
const promotions = await read('promoted.json');
const shared = await read('shared.json');
const areas = await read('areas.json');
const plan = await read('species-distribution.json');
assert.equal(actual.areas.length,20);
assert.equal(actual.species.length,41);
assert.equal(actual.memberships.length,189);
assert.equal(actual.vault,null);
for (const area of areas) {
  const row = actual.areas.find(a => a.scene_path === area.scene_path);
  assert.ok(row,area.title);
  assert.equal(row.title,area.title);
  assert.equal(row.country_id,backup.countries.find(c => c.code === area.country).id);
  assert.equal(row.zone_id,backup.zones.find(z => z.code === area.zone).id);
  assert.equal(row.timezone,area.timezone);
  assert.equal(row.is_available,true);
  assert.deepEqual(row.location,area.location);
  assert.deepEqual(row.fishing_boundary,area.fishing_boundary);
  const expectedLinks = plan.find(a => a.scene_path === area.scene_path).species;
  const got = actual.memberships.filter(s => s.scene_path === area.scene_path);
  assert.deepEqual(Object.fromEntries(got.map(s => [s.species_id,s.weight_rate])),Object.fromEntries(expectedLinks.map(s => [s.id,s.weight_rate])));
}
for (const spec of [...promotions,...shared]) {
  const promoted = promotions.some(s => s.id === spec.id);
  const before = (promoted ? backup.vault : backup.species).find(s => s.id === spec.id);
  const after = actual.species.find(s => s.id === spec.id);
  assert.ok(after,spec.name);
  for (const [key,value] of Object.entries(before)) {
    if (['location','image','fish_type'].includes(key)) continue;
    if (key === 'created_at') assert.equal(new Date(after[key]).getTime(),new Date(value).getTime());
    else assert.deepEqual(after[key],value,`${spec.name}.${key}`);
  }
  assert.equal(after.image,promoted ? spec.image : before.image);
  assert.equal(after.fish_type,promoted ? spec.fish_type : before.fish_type);
  const countryTags = promoted ? spec.location : [...new Set([...(before.location || '').split(','),...spec.countries].filter(Boolean))].join(',');
  assert.equal(after.location,countryTags);
}
console.log('Remote verification passed: 20 areas, 23 preserved promotions, 18 shared species, 189 memberships and all portrait paths.');
