// Run with node scripts/test-sync-loader.mjs. Exercise the actual inline script
// without requiring a browser or adding a JS runtime to cargo test.
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { runInNewContext } from 'node:vm';

const template = readFileSync(new URL('../templates/base.html', import.meta.url), 'utf8');
const script = [...template.matchAll(/<script>([\s\S]*?)<\/script>/g)]
  .find(([, body]) => body.includes('var calrsLoader'));
assert.ok(script, 'missing loader script');
const overlay = { style: {} };
const page = {
  window: new EventTarget(),
  document: { getElementById: id => id === 'calrs-sync-loader' ? overlay : null },
};
runInNewContext(script[1], page);

for (const [type, persisted, expected] of [
  ['pageshow', false, 'flex'],
  ['pageshow', true, 'none'],
  ['popstate', undefined, 'none'],
]) {
  page.calrsLoader.show();
  assert.equal(overlay.style.display, 'flex');
  page.window.dispatchEvent(Object.assign(new Event(type), { persisted }));
  assert.equal(overlay.style.display, expected, type + ' persisted=' + persisted);
}
