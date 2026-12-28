// Prefilled booking links: the values travel through the slot picker to the
// booking form, in a real browser and an isolated server.
// Requires Node >= 22 (built-in WebSocket), Python 3 and Chrome/Chromium.
// Run from the repository root: node scripts/test-prefill-browser.mjs
// CALRS_BINARY and CHROME_BINARY can override the executable paths.
import assert from 'node:assert/strict'
import { withBrowser } from './browser.mjs'

// Characters a URL, an HTML attribute or a "+" for a space could mangle.
const values = {
  name: "Jeanne O'Martin & Co",
  email: 'jeanne+cal@example.test',
  notes: 'First line\nSecond "line" <b>',
  a_ticket: 'T#4711 100% + more',
}
// Not text questions: the form must ignore them.
const refused = { a_agree: '1', a_place: 'o1' }
const link = extra => new URLSearchParams({ ...extra, ...values, ...refused }).toString()

await withBrowser('prefill', async ({ call, evaluate, go, navigation, screenshot, sql, submit, text, until }) => {
  const carried = async where => {
    const params = await evaluate('Object.fromEntries(new URLSearchParams(location.search))')
    for (const [key, value] of Object.entries(values)) assert.equal(params[key], value, `${where}: ${key}`)
  }
  const month = () => evaluate(`document.querySelector('#cal-header-title, .cal-header-title').textContent.trim()`)
  // The page reloads itself once to apply the browser's timezone.
  const pickerReady = tz => until(async () => {
    try {
      return await evaluate(`document.readyState === 'complete' &&
        new URLSearchParams(location.search).get('tz') === ${JSON.stringify(tz)} &&
        !!document.querySelector('#cal-grid').children.length`)
    } catch { return false } // between two pages
  }, `slot picker in ${tz}`)
  const arrow = async label => {
    const before = await month()
    const address = await evaluate('location.href')
    await evaluate(`document.querySelector('#main-cal-nav a[aria-label=${JSON.stringify(label)}]').click()`)
    await until(async () => await month() !== before && await evaluate('location.href') !== address, `${label} month`)
  }
  const field = name => evaluate(`(() => {
    const el = document.querySelector('form').elements.namedItem(${JSON.stringify(name)});
    return { value: el.value, locked: el.readOnly || el.disabled };
  })()`)
  const slotLinks = selector => evaluate(`Array.from(document.querySelectorAll(${JSON.stringify(selector)})).map(a => a.href)`)

  await call('Emulation.setTimezoneOverride', { timezoneId: 'Europe/Berlin' })
  await go('/auth/register')
  await submit('form', { name: 'Prefill Admin', email: 'prefill@example.test', password: 'prefill-browser-password' })
  await go('/dashboard/settings')
  await submit('form:not([action])', { name: 'Prefill Admin', username: 'p-admin', timezone: 'UTC' })
  await go('/dashboard/event-types/new')
  await submit('form:not([action])', {
    title: 'Support', slug: 'support', location_value: 'https://example.test/meeting', min_notice_min: '0', timezone: 'UTC',
    avail_schedule: [0, 1, 2, 3, 4, 5, 6].map(d => `${d}:09:00-17:00`).join(';'),
  })
  sql(`
    INSERT INTO event_type_questions (id, event_type_id, position, key, kind, label, required, options, consent)
      SELECT 'q-ticket', id, 0, 'ticket', 'short_text', 'Ticket', 1, NULL, 0 FROM event_types WHERE slug = 'support';
    INSERT INTO event_type_questions (id, event_type_id, position, key, kind, label, required, options, consent)
      SELECT 'q-place', id, 1, 'place', 'single_choice', 'Place', 0, '[{"id":"o1","label":"Here"},{"id":"o2","label":"There"}]', 0 FROM event_types WHERE slug = 'support';
    INSERT INTO event_type_questions (id, event_type_id, position, key, kind, label, required, options, consent)
      SELECT 'q-agree', id, 2, 'agree', 'checkbox', 'I agree to the policy', 1, NULL, 1 FROM event_types WHERE slug = 'support';
    INSERT INTO booking_invites (id, event_type_id, token, guest_name, guest_email, max_uses, created_by_user_id)
      SELECT 'i-prefill', id, 'prefill-token', 'Invited Guest', 'invited@example.test', 1, (SELECT id FROM users) FROM event_types WHERE slug = 'support';
  `)
  // The guest is not signed in.
  await call('Network.clearBrowserCookies')

  // Through the picker: timezone detected, next month, back, forward to a
  // reload, another timezone.
  await go(`/u/p-admin/support?${link()}`)
  await pickerReady('Europe/Berlin')
  await carried('timezone detection')
  const firstMonth = await month()
  await arrow('Next')
  await carried('next month')
  await navigation(() => call('Page.reload'))
  await pickerReady('Europe/Berlin')
  await carried('reload after a month change')
  assert.notEqual(await month(), firstMonth, 'the reload keeps the month')
  await arrow('Next')
  await navigation(() => evaluate('history.back()'))
  await pickerReady('Europe/Berlin')
  await carried('back')
  await navigation(() => evaluate(`(() => {
    const tz = document.querySelector('#tz-select');
    tz.value = 'Europe/Paris';
    tz.dispatchEvent(new Event('change', { bubbles: true }));
  })()`))
  await pickerReady('Europe/Paris')
  await carried('timezone change')

  // The links themselves carry the values, so a new tab or a copied link
  // works too, in every view.
  for (const [view, selector] of [['week', '#week-view a[href]'], ['column', '#column-view a[href]'], ['month', 'a.slot-pill']]) {
    await evaluate(`document.querySelector('#view-toggle [data-view=${view}]').click()`)
    if (view === 'month') {
      await arrow('Next')
      await evaluate(`document.querySelector('#cal-grid .has-slots').click()`)
    }
    const links = await until(async () => {
      const found = (await slotLinks(selector)).filter(h => h.includes('/book?'))
      return found.length && found
    }, `${view} view slots`)
    for (const href of links) {
      const params = new URL(href).searchParams
      for (const [key, value] of Object.entries(values)) assert.equal(params.get(key), value, `${view} view: ${key}`)
    }
  }
  await screenshot('picker')
  await navigation(() => evaluate(`Array.from(document.querySelectorAll('a.slot-pill')).find(a => a.offsetParent).click()`))

  // The form: filled in, editable, nothing ticked for the guest.
  assert.equal(await evaluate('location.pathname'), '/u/p-admin/support/book')
  assert.deepEqual(await field('name'), { value: values.name, locked: false })
  assert.deepEqual(await field('email'), { value: values.email, locked: false })
  assert.deepEqual(await field('notes'), { value: values.notes, locked: false })
  assert.deepEqual(await field('q_q-ticket'), { value: values.a_ticket, locked: false })
  assert.equal(await evaluate(`document.querySelectorAll('form input:checked').length`), 0, 'no choice or consent is made for the guest')
  assert.equal(await evaluate(`document.querySelector('form').checkValidity()`), false, 'the consent is still to be given')
  await screenshot('form')
  await evaluate(`document.querySelector('[name="q_q-agree"]').click()`)
  await submit('form', { name: 'Jeanne Edited', 'q_q-ticket': 'T-42' })
  const confirmation = await text()
  assert(confirmation.includes('T-42') && !confirmation.includes('T#4711'), confirmation)
  sql(`SELECT 1;
    CREATE TEMP TABLE expected (ok INTEGER CHECK (ok = 1));
    INSERT INTO expected SELECT COUNT(*) FROM bookings WHERE guest_name = 'Jeanne Edited' AND guest_email = 'jeanne+cal@example.test';`)

  // An invite: its own name and email, the link's notes and answer.
  // Only private and internal event types have invites.
  sql(`UPDATE event_types SET visibility = 'private' WHERE slug = 'support'`)
  await go(`/u/p-admin/support?${link({ invite: 'prefill-token' })}`)
  await pickerReady('Europe/Berlin')
  await arrow('Next')
  await evaluate(`document.querySelector('#cal-grid .has-slots').click()`)
  await navigation(() => evaluate(`Array.from(document.querySelectorAll('a.slot-pill')).find(a => a.offsetParent).click()`))
  assert.deepEqual(await field('name'), { value: 'Invited Guest', locked: false })
  assert.deepEqual(await field('email'), { value: 'invited@example.test', locked: false })
  assert.equal((await field('notes')).value, values.notes)
  assert.equal((await field('q_q-ticket')).value, values.a_ticket)
  console.log('PASS: prefilled values survive timezone detection and change, month navigation, reload and back, in all three views; editable on the form; choices and consent left to the guest; an invite keeps its name and email')
})
