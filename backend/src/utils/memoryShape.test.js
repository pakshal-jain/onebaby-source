const assert = require('assert');
const { fromRequest, toPublic } = require('./memoryShape');

const photo = 'data:image/jpeg;base64,' + Buffer.alloc(450 * 1024, 7).toString('base64');

const appBody = {
  title: 'First smile',
  note: 'At grandma’s',
  photoUrl: photo,
  babyAge: '2 months old',
  date: '2026-10-20T09:15:00.000',
};
const r = fromRequest(appBody);
assert.ok(!r.error, r.error);
assert.strictEqual(r.value.uri, photo);
assert.strictEqual(r.value.caption, 'At grandma’s');
assert.strictEqual(r.value.ts, Date.parse(appBody.date));

const out = toPublic({ _id: 'abc', ...r.value });
for (const k of ['_id', 'title', 'note', 'photoUrl', 'date', 'babyAge']) {
  assert.ok(k in out, `missing ${k}`);
}
assert.strictEqual(out.photoUrl, photo);
assert.strictEqual(out.title, 'First smile');
assert.strictEqual(out.babyAge, '2 months old');
assert.strictEqual(Date.parse(out.date), r.value.ts);

assert.ok(!fromRequest({ title: 'First tooth', date: new Date().toISOString() }).error);

const legacy = fromRequest({ uri: 'https://cdn.example.com/a.jpg', caption: 'x', ts: 1700000000000 });
assert.ok(!legacy.error);
assert.strictEqual(legacy.value.ts, 1700000000000);

assert.ok(fromRequest({}).error, 'empty body');
assert.ok(fromRequest({ title: '   ' }).error, 'whitespace-only title, no photo');
assert.ok(fromRequest({ title: 'a', photoUrl: 'javascript:alert(1)' }).error, 'script URL');
assert.ok(fromRequest({ title: 'a', photoUrl: 'http://insecure/a.jpg' }).error, 'plain http');
assert.ok(fromRequest({ title: 'a', photoUrl: 'data:text/html;base64,PGgxPg==' }).error, 'non-image data URL');

const now = Date.now();
assert.ok(Math.abs(fromRequest({ title: 'a' }).value.ts - now) < 5000);
assert.ok(Math.abs(fromRequest({ title: 'a', date: 'garbage' }).value.ts - now) < 5000);
assert.ok(fromRequest({ title: 'a', date: '2099-01-01T00:00:00Z' }).value.ts <= Date.now());

const old = toPublic({ _id: 'x', uri: 'https://a/b.jpg', caption: 'hi', ts: 1700000000000 });
assert.strictEqual(old.title, '');
assert.strictEqual(old.note, 'hi');
assert.strictEqual(old.photoUrl, 'https://a/b.jpg');

console.log('all memoryShape checks passed');
