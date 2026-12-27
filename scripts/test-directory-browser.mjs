// Booking directory and favorites in a real browser and an isolated server.
// Requires Node >= 22 (built-in WebSocket) and Chrome/Chromium. No npm packages.
// Run from the repository root: node scripts/test-directory-browser.mjs
// CALRS_BINARY and CHROME_BINARY can override the executable paths.
import assert from 'node:assert/strict'
import { withBrowser } from './browser.mjs'

await withBrowser('directory', async ({ base, call, evaluate, go, screenshot, sql, submit, text, until }) => {
  const password = 'directory-browser-password'
  await go('/auth/register')
  await submit('form', { name: 'Directory Viewer', email: 'directory@example.test', password })
  sql(`
    INSERT INTO users (id,email,name,username,role,enabled) VALUES ('andy','andy@example.test','Andy Lewis','andy-lewis','user',1);
    INSERT INTO accounts (id,name,email,timezone,user_id) VALUES ('andy-account','Andy','andy@example.test','UTC','andy');
    INSERT INTO event_types (id,account_id,slug,title,duration_min,visibility) VALUES
      ('consulting','andy-account','consulting','Consulting',60,'public'),
      ('tam','andy-account','tam','TAM',30,'internal'),
      ('private','andy-account','private','Hidden private meeting',30,'private');
    INSERT INTO teams (id,name,slug,visibility) VALUES ('sales','Sales France','sales-fr','public');
    INSERT INTO event_types (id,account_id,team_id,slug,title,duration_min,visibility) VALUES
      ('demo','andy-account','sales','demo-fr','Démo FR',45,'public');
  `)
  const rows = () => evaluate(`Array.from(document.querySelectorAll('.directory-entry')).map(row => row.dataset.eventId)`)
  const click = selector => evaluate(`document.querySelector(${JSON.stringify(selector)}).click()`)
  const star = async (id, desired) => {
    await click(`[data-event-id="${id}"] .directory-star`)
    await until(() => evaluate(`(() => {
      const button = document.querySelector('[data-event-id="${id}"] .directory-star');
      return button && !button.disabled && button.getAttribute('aria-pressed') === '${desired}';
    })()`), `favorite ${id}: ${desired}`)
  }
  await go('/dashboard/directory')
  assert.deepEqual(await rows(), ['consulting', 'tam', 'demo'])
  await submit('form[method=get]', { q: 'Andy TAM' })
  assert.deepEqual(await rows(), ['tam'])
  await star('tam', true)
  await go('/dashboard/directory?q=Sales')
  assert.deepEqual(await rows(), ['demo'])
  await star('demo', true)
  await go('/dashboard/directory?q=Consulting')
  await star('consulting', true)
  await go('/dashboard')
  assert.deepEqual(await rows(), ['consulting', 'tam', 'demo'])
  await screenshot('dashboard-favorites')

  await call('Page.bringToFront')
  await call('Browser.grantPermissions', { origin: base, permissions: ['clipboardReadWrite', 'clipboardSanitizedWrite'] })
  await click('[data-event-id="consulting"] .directory-share')
  await until(() => evaluate(`document.querySelector('[data-event-id="consulting"] .directory-status').textContent === 'Copied!'`), 'public link copied')
  assert.equal(await evaluate('navigator.clipboard.readText()'), `${base}/u/andy-lewis/consulting`)
  await click('[data-event-id="tam"] .directory-share')
  await until(() => evaluate(`document.querySelector('[data-event-id="tam"] .directory-status').textContent === 'Copied!'`), 'internal invite copied')
  const firstInvite = await evaluate('navigator.clipboard.readText()')
  assert(firstInvite.startsWith(`${base}/u/andy-lewis/tam?invite=`))
  await click('[data-event-id="tam"] .directory-share')
  await until(() => evaluate(`!document.querySelector('[data-event-id="tam"] .directory-share').disabled`), 'second invite completed')
  assert.notEqual(await evaluate('navigator.clipboard.readText()'), firstInvite)

  // Clipboard denial keeps a newly generated invite available for manual copy.
  await evaluate(`Object.defineProperty(navigator, 'clipboard', { configurable: true, value: { writeText: async () => { throw new Error('denied'); } } })`)
  await click('[data-event-id="tam"] .directory-share')
  await until(() => evaluate(`!document.querySelector('[data-event-id="tam"] .directory-manual').hidden`), 'manual copy fallback')
  assert((await evaluate(`document.querySelector('[data-event-id="tam"] .directory-manual input').value`)).includes('/tam?invite='))
  assert.equal(await evaluate(`document.querySelector('[data-event-id="tam"] .directory-share').disabled`), false)

  // A failed save neither changes the star nor leaves the button stuck.
  await evaluate(`window.realFetch = window.fetch; window.fetch = async () => new Response('', {status: 500})`)
  await click('[data-event-id="consulting"] .directory-star')
  await until(() => evaluate(`document.querySelector('[data-event-id="consulting"] .directory-status').textContent.includes('could not')`), 'failed save message')
  assert.equal(await evaluate(`document.querySelector('[data-event-id="consulting"] .directory-star').getAttribute('aria-pressed')`), 'true')
  assert.equal(await evaluate(`document.querySelector('[data-event-id="consulting"] .directory-star').disabled`), false)
  await evaluate('window.fetch = window.realFetch')

  sql(`UPDATE event_types SET title='TAM customer session', slug='tam-updated' WHERE id='tam';`)
  await go('/dashboard')
  assert((await text()).includes('TAM customer session'))
  assert.equal(await evaluate(`document.querySelector('[data-event-id="tam"] .directory-share').dataset.url`), '/u/andy-lewis/tam-updated')
  sql(`UPDATE event_types SET visibility='private' WHERE id='tam'; UPDATE event_types SET enabled=0 WHERE id='consulting';`)
  await go('/dashboard')
  assert.deepEqual(await rows(), ['demo'])
  await click('[data-event-id="demo"] .directory-star')
  await until(async () => (await rows()).length === 0, 'remove last visible favorite')
  assert.equal(await evaluate(`document.querySelector('.directory-empty').hidden`), false)
  sql(`UPDATE event_types SET visibility='internal' WHERE id='tam'; UPDATE event_types SET enabled=1 WHERE id='consulting';`)

  await go('/dashboard/directory?favorites=true')
  assert.deepEqual(await rows(), ['consulting', 'tam'])
  await go('/dashboard/directory')
  await screenshot('directory-desktop')
  await call('Emulation.setDeviceMetricsOverride', { width: 390, height: 844, deviceScaleFactor: 1, mobile: true })
  await screenshot('directory-mobile')
  assert.equal(await evaluate('document.documentElement.scrollWidth <= window.innerWidth'), true, 'mobile horizontal overflow')
  await star('demo', true)
  sql(`UPDATE users SET language='fr' WHERE email='directory@example.test';`)
  await go('/dashboard/directory')
  assert((await text()).includes('Annuaire des rendez-vous'))
  assert((await text()).includes('Générer un lien'))
  await screenshot('directory-french-mobile')
  console.log('PASS: search, independent favorites, persistence, dashboard, clipboard, fresh invites, fallback, save failures, live rename and visibility, mobile layout, French, no browser exceptions')
})
