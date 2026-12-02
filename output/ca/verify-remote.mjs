import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
const read = async name => JSON.parse(await readFile(`output/ca/${name}`, 'utf8'));
const plan = await read('species-distribution.json');
const source = await read('promotion-source-backup.json');
const shared = await read('shared-species-backup.json');
const remote = await read('database-verification-20261202.json');
assert.equal(remote.vault_remaining, 0);
assert.equal(remote.species.length, 46);
assert.equal(remote.areas.length, 10);
assert.equal(remote.memberships.length, 110);
for (const before of [...source, ...shared]) {
  const after = remote.species.find(s => s.id === before.id);
  const promoted = plan.promoted.find(s => s.id === before.id);
  assert.deepEqual(after, { ...before, location: promoted ? 'CA' : `${before.location},CA`, image: promoted ? promoted.image : before.image });
}
for (const expected of plan.areas) {
  const actual = remote.areas.find(a => a.scene_path === expected.scene_path);
  for (const field of ['title', 'location', 'timezone', 'fishing_boundary']) assert.deepEqual(actual[field], expected[field]);
  assert.equal(actual.country_id, 'e123f5ef-6f25-4bc0-a832-36fb12b5fdfa');
  assert.equal(actual.is_available, true);
  assert.equal(actual.allow_depth_tool, false);
  assert.equal(actual.survival_mode, false);
  const links = remote.memberships.filter(m => m.scene_path === expected.scene_path);
  assert.deepEqual(Object.fromEntries(links.map(m => [m.species_id, m.weight_rate])), Object.fromEntries(expected.species.map(s => [s.species_id, s.weight_rate])));
}
console.log('Remote verified: 10 areas, 15 promotions, 31 preserved shared species, 110 memberships, 0 selected vault records.');
