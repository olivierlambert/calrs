// Run from the repository root with Node 22+, Python 3 and Chrome.
// No external calendars, notifications or real accounts are used.
import assert from 'node:assert/strict'
import { withBrowser } from './browser.mjs'

await withBrowser('decisions', async ({ base, call, evaluate, go, navigation, screenshot, sql, submit }) => {
  await go('/auth/register')
  await submit('form', { name: 'Test Host', email: 'host@example.test', password: 'local-browser-test-password' })
  sql(`
    UPDATE users SET timezone='Europe/Paris';
    INSERT INTO event_types (id,account_id,slug,title,duration_min,requires_confirmation,timezone,description)
      SELECT 'ev',id,'review','Project review',30,1,'UTC','Project plan' FROM accounts LIMIT 1;
    INSERT INTO availability_rules (id,event_type_id,day_of_week,start_time,end_time)
      VALUES ('rule','ev',1,'09:00','17:00');
    INSERT INTO bookings (id,event_type_id,uid,guest_name,guest_email,guest_timezone,start_at,end_at,status,
                          cancel_token,reschedule_token,confirm_token,time_version,pending_expires_at)
      SELECT name,'ev',name,name,name || '@example.test','UTC',
             strftime('%Y-%m-%dT12:00:00Z','now',offset_days),
             strftime('%Y-%m-%dT12:30:00Z','now',offset_days),'pending',
             name || '-cancel',name || '-move',name || '-approve',1,deadline
        FROM (SELECT 'Earlier' name, '+5 days' offset_days, strftime('%Y-%m-%dT%H:%M:%SZ','now','+90 minutes') deadline
              UNION ALL SELECT 'Sooner','+3 days',NULL
              UNION ALL SELECT 'Overdue','-2 days',NULL);
  `)
  const queue = () => evaluate(`Array.from(document.querySelectorAll('.wait li'), row => ({
    guest: row.querySelector('.person-who').firstChild.textContent.trim(),
    urgent: !row.querySelector('.decision-time strong').hidden,
    timer: row.querySelector('[role=timer]').innerText
  }))`)
  for (const [lang, duration] of [['en', '1 h 30 min'], ['fr', '1 h 30'], ['ar', '1 س 30 د']]) {
    sql("UPDATE users SET language='" + lang + "'")
    for (const width of [1240, 390]) {
      await call('Emulation.setDeviceMetricsOverride', { width, height: 900, deviceScaleFactor: 1, mobile: width < 500 })
      await go('/dashboard')
      assert.equal(await evaluate('getComputedStyle(document.documentElement).direction'), lang === 'ar' ? 'rtl' : 'ltr')
      assert(await evaluate(`(() => {
        const today = document.querySelector('.wk-day.is-today').getBoundingClientRect()
        const week = document.querySelector('.wk-scroll').getBoundingClientRect()
        const who = document.querySelector('.wait .person-who')
        const name = who.querySelector('bdi').getBoundingClientRect()
        const email = who.querySelector('a').getBoundingClientRect()
        return today.left >= week.left - 1 && today.right <= week.right + 1 &&
          (email.top >= name.bottom || name.right < email.left || email.right < name.left)
      })()`), lang + ' current weekday and contact spacing')
      const rows = await queue()
      assert.deepEqual(rows.map(row => row.guest), ['Earlier', 'Sooner'])
      assert.equal(rows[0].urgent, true)
      assert.equal(rows[1].urgent, false)
      assert.equal(rows[0].timer, duration)
      assert(await evaluate('document.documentElement.scrollWidth <= innerWidth + 1'), lang + ' overflow')
      await screenshot('decisions-' + lang + '-' + width)

      // Advance the tab's clock without waiting or changing the server.
      const advance = minutes => evaluate(`(() => {
        const previous = Date.now;
        Date.now = () => previous() + ${minutes} * 60000;
        document.dispatchEvent(new Event('visibilitychange'));
      })()`)
      await advance(60)
      assert.match((await queue())[0].timer, /^30 /)
      await advance(31)
      assert.equal(await evaluate('document.querySelector("#ov-pending .num").textContent'), '1')
      assert.deepEqual((await queue()).map(row => row.guest), ['Sooner'])
      if (lang === 'en') assert.equal(await evaluate('document.querySelector("#pending-sum").innerText'), 'One request is waiting for your answer.')
      await advance(7 * 1440)
      assert.equal(await evaluate('document.querySelector("#pending-sum").textContent'), '')
      assert.equal(await evaluate('document.querySelector(".wait")'), null)
      assert(await evaluate(`(() => {
        const top = document.querySelector('.ov-top')
        return !top.classList.contains('has-wait') &&
          Math.abs(top.querySelector('.hero').getBoundingClientRect().width - top.getBoundingClientRect().width) <= 1
      })()`), lang + ' full width after the last decision expires')
    }
  }

  // Moving a pending request confirms it. Only explicit opt-in adds
  // the agenda to an invitation, even after the host changes the time.
  sql("UPDATE users SET language='en', timezone='UTC'")
  await go('/dashboard/event-types/review/edit')
  assert.equal(await evaluate('document.querySelector("[name=include_description_in_calendar]").checked'), false)
  const monday = new Date(Date.now() + 8 * 86400000)
  while (monday.getUTCDay() !== 1) monday.setUTCDate(monday.getUTCDate() + 1)
  await go('/dashboard/bookings')
  assert(await evaluate('document.querySelector(\'a[href="/dashboard/bookings/Earlier/move"]\') !== null'))
  // A travelling host keeps the profile zone until they change the picker.
  await call('Emulation.setTimezoneOverride', { timezoneId: 'Asia/Tokyo' })
  await go('/dashboard/bookings/Earlier/move')
  assert.equal(await evaluate('document.getElementById("tz-select").value'), 'UTC')
  await go('/dashboard/bookings/Earlier/move?date=' + monday.toISOString().slice(0, 10) + '&time=10%3A00&tz=UTC')
  assert.equal(await evaluate('document.querySelector("[name=host_revision]").value'), 'pending-0')
  assert.equal(await evaluate('document.querySelectorAll(".detail bdi").length'), 2)
  assert(await evaluate('Array.from(document.querySelectorAll(".detail bdi")).every(el => el.innerText.includes("UTC"))'))
  await navigation(() => evaluate('document.querySelector("[name=host_revision]").form.requestSubmit()'))
  assert.equal(await evaluate('document.querySelector(".detail bdi").innerText'), 'UTC')
  await call('Emulation.setTimezoneOverride', { timezoneId: '' })
  assert(!await evaluate('document.body.innerHTML.includes("/booking/ics/")'))
  // Use a known test token only after confirming the old one rotated.
  sql(`UPDATE bookings SET cancel_token='test-download'
       WHERE id='Earlier' AND status='confirmed' AND cancel_token!='Earlier-cancel' AND ics_sequence=1;`)
  const invitation = async () => {
    const response = await fetch(base + '/booking/ics/test-download')
    assert(response.ok)
    const ics = await response.text()
    assert(ics.includes('BEGIN:VCALENDAR'))
    return ics
  }
  assert(!(await invitation()).includes('Project plan'))
  sql('UPDATE event_types SET include_description_in_calendar=1')
  assert((await invitation()).includes('DESCRIPTION:Project plan'))

  sql(`
    INSERT INTO caldav_sources (id, account_id, name, url, username, password_enc)
      SELECT 'source',id,'Example','https://calendar.example.test/','test','unused' FROM accounts LIMIT 1;
    INSERT INTO calendars (id,source_id,href,display_name,sync_enabled)
      VALUES ('work','source','/work','Work',0),('personal','source','/personal','Personal',0);
    UPDATE users SET language='ar';
  `)
  await go('/dashboard/sources/source/calendars?setup=1')
  assert.equal(await evaluate('document.documentElement.dir'), 'rtl')
  assert.deepEqual(await evaluate('Array.from(document.querySelectorAll("input[name=sync],input[name=sync_new]"), el => el.checked)'), [false, false, false])
  await screenshot('calendar-selection-ar')
})
console.log('PASS decision timing, expiry in an open tab, RTL, host move, calendar invitation and sync defaults')
