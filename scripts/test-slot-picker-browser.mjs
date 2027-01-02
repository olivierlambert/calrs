// Run with Node 22+, Python 3 and Chrome. Uses an isolated server and database.
import assert from 'node:assert/strict'
import { withBrowser } from './browser.mjs'

await withBrowser('slot-picker', async ({ call, evaluate, go, sql, submit, until }) => {
  await go('/auth/register')
  await submit('form', { name: 'Host', email: 'host@example.test', password: 'local-browser-test-password' })
  sql(`
    UPDATE users SET username='host', timezone='UTC', allow_dynamic_group=1;
    INSERT INTO users (id,username,name,email,allow_dynamic_group)
      VALUES ('peer','peer','Peer','peer@example.test',1);
    INSERT INTO event_types (id,account_id,slug,title,duration_min,timezone)
      SELECT 'ev',id,'review','Review',30,'UTC' FROM accounts LIMIT 1;
    INSERT INTO availability_rules (id,event_type_id,day_of_week,start_time,end_time)
      SELECT 'rule-' || value,'ev',value,'13:00','18:00' FROM json_each('[0,1,2,3,4,5,6]');
  `)
  const now = new Date()
  const month = new Date(Date.UTC(now.getUTCFullYear(), now.getUTCMonth() + 1, 1)).toISOString().slice(0, 7)
  const click = selector => evaluate(`document.querySelector('${selector}').click()`)
  const firstTime = view => evaluate(`document.querySelector('.${view}-slot-pill')?.textContent`)
  const group = `/u/host+peer/review?tz=UTC&month=${month}`

  // Hold the first availability response until the next month has rendered.
  const { identifier } = await call('Page.addScriptToEvaluateOnNewDocument', {
    source: `const fetchSlots = window.fetch.bind(window)
      window.fetch = async (url, options) => {
        if (!String(url).includes('deferred=1')) return fetchSlots(url, options)
        window.fetch = fetchSlots
        const html = await (await fetchSlots(url, options)).text()
        return new Promise(resolve => {
          window.releaseSlots = () => resolve({ text: () => html })
        })
      }`,
  })
  await go(group)
  await call('Page.removeScriptToEvaluateOnNewDocument', { identifier })
  await until(() => evaluate('!!window.releaseSlots'), 'held group slots')
  await click('#main-cal-nav a:last-child')
  const slotCount = () => evaluate('document.querySelectorAll(".cal-cell.has-slots").length')
  await until(async () => await slotCount() > 7, 'next month with group slots')
  const count = await slotCount()
  await evaluate('releaseSlots()')
  assert.equal(await slotCount(), count, 'late response must preserve the current month')

  // Dynamic groups load the actual slots separately. Move far enough to
  // need a full week outside the initial month's spill-over days.
  await go(group)
  await until(() => evaluate('document.querySelectorAll("a.slot-pill").length'), 'initial group slots')
  await click('[data-view="week"]')
  const title = () => evaluate('document.querySelector("#cal-header-title").textContent')
  for (let i = 0; i < 6; i++) {
    const previous = await title()
    await click('#main-cal-nav a:last-child')
    await until(async () => await title() !== previous, 'next week')
    assert.equal(await firstTime('week'), '13:00', await title())
  }

  // A fixed embed format overrides the guest's saved choice for this page only.
  await click('[data-format="12"]')
  const embed = `/u/host/review?embed=1&tz=UTC&month=${month}`
  await go(embed + '&time_format=24')
  assert.equal(await firstTime('week'), '13:00')
  assert.equal(await evaluate('localStorage.getItem("calrs_time_format")'), '12')

  // A browser can deny access to storage in a third-party booking frame.
  await call('Page.addScriptToEvaluateOnNewDocument', {
    source: `Object.defineProperty(window, 'localStorage', {
      get() { throw new DOMException('Storage denied', 'SecurityError') }
    })`,
  })
  await go(embed)
  assert.equal(await evaluate('document.querySelector("a.slot-pill")?.textContent'), '13:00')
  await click('[data-view="week"]')
  await click('.week-more')
  await click('[data-format="12"]')
  assert.equal(await firstTime('week'), '1:00 PM')
  assert(await evaluate('document.querySelector("[data-week-overflow]").checkVisibility()'))
  await click('[data-view="column"]')
  assert.equal(await firstTime('column'), '1:00 PM')
  await click('[data-format="24"]')
  assert.equal(await firstTime('column'), '13:00')
  const href = await evaluate('document.querySelector("a.column-slot-pill").getAttribute("href")')
  assert.equal(new URL(href, 'http://localhost').searchParams.get('embed'), '1')
  await go(href)
  await submit('form[action*="/book"]', { name: 'Guest', email: 'guest@example.test' })
  assert.equal(await evaluate('document.querySelector("h1").textContent'), "You're booked!")
  assert.equal(await evaluate('document.querySelector(".book-time").textContent'), '13:00')
})
