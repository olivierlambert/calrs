// Run from the repository root with Node 22+, Python 3 and Chrome.
// Only the in-process loopback gateway can receive these fixtures.
import assert from 'node:assert/strict'
import { createServer } from 'node:http'
import { withBrowser } from './browser.mjs'

const messages = []
const gateway = createServer(async (req, res) => {
  let payload = ''
  for await (const chunk of req) payload += chunk
  messages.push(JSON.parse(payload))
  res.end('{}')
})
await new Promise(resolve => gateway.listen(0, '127.0.0.1', resolve))
for (const key of Object.keys(process.env)) {
  if (key.startsWith('CALRS_') && key !== 'CALRS_BINARY') delete process.env[key]
}
Object.assign(process.env, {
  CALRS_SMS_PROVIDER: 'webhook',
  CALRS_SMS_BASE_URL: 'http://127.0.0.1:' + gateway.address().port + '/sms',
  CALRS_SMS_SENDER: 'calrs',
  CALRS_BASE_URL: 'https://booking.example.test',
})

try {
  await withBrowser('host-alerts', async ({ base, call, evaluate, go, screenshot, sql, submit, until }) => {
    await go('/auth/register')
    await submit('form', { name: 'Test Host', email: 'host@example.test', password: 'local-browser-test-password' })
    const count = selector => evaluate('document.querySelectorAll("#host-notifications ' + selector + '").length')
    await go('/dashboard/settings')
    assert.equal(await count('[name^=email_]:checked'), 5)
    assert.equal(await count('[name^=sms_]:disabled'), 5)
    const phone = '+33612345678'
    await submit('form[action$="/notifications/send"]', { phone })
    assert.equal(messages.length, 1)
    assert.equal(messages[0].to, phone)
    const code = messages[0].text.match(/\d{6}/)[0]
    await submit('form[action$="/notifications/verify"]', { code })
    assert.equal(await count('[name^=sms_]:checked'), 0)
    assert.equal(await count('[name^=sms_]:disabled'), 0)
    await evaluate('document.querySelector("[name=sms_request]").click()')
    await evaluate('document.querySelector("[name=email_request]").click()')
    await submit('form[action$="/settings/notifications"]', {})
    for (const language of ['en', 'ar', 'fr']) {
      sql("UPDATE users SET language='" + language + "'")
      for (const width of [1240, 390]) {
        await call('Emulation.setDeviceMetricsOverride', { width, height: 900, deviceScaleFactor: 1, mobile: width < 500 })
        await go('/dashboard/settings?viewport=' + width + '#host-notifications')
        assert.equal(await count('[name=sms_request]:checked'), 1)
        assert.equal(await count('[name^=email_]:checked'), 4)
        assert(!await evaluate('document.body.innerText.includes("' + phone + '")'))
        assert(await evaluate(`(() => {
          const card = document.querySelector('#host-notifications')
          const rect = card.getBoundingClientRect()
          const label = card.querySelector('tbody th').getBoundingClientRect()
          return document.documentElement.scrollWidth <= innerWidth + 1 &&
            label.width >= card.querySelector('table').clientWidth / 2 &&
            card.scrollWidth <= card.clientWidth + 1 && rect.left >= -1 && rect.right <= innerWidth + 1
        })()`), language + ' notification card overflow at ' + width)
        await screenshot('notifications-' + language + '-' + width)
      }
    }
    sql(`
      UPDATE users SET username='host', timezone='UTC';
      INSERT INTO event_types (id,account_id,slug,title,duration_min,requires_confirmation,timezone,min_notice_min)
        SELECT 'ev',id,'review','Project review',30,1,'UTC',0 FROM accounts LIMIT 1;
      INSERT INTO availability_rules (id,event_type_id,day_of_week,start_time,end_time)
        VALUES ('rule','ev',1,'09:00','17:00');
    `)
    const monday = new Date(Date.now() + 8 * 86400000)
    while (monday.getUTCDay() !== 1) monday.setUTCDate(monday.getUTCDate() + 1)
    const response = await fetch(base + '/u/host/review/book', {
      method: 'POST', redirect: 'manual',
      headers: { Cookie: '__Host-calrs_csrf=fixture' },
      body: new URLSearchParams({ _csrf: 'fixture', date: monday.toISOString().slice(0, 10),
        time: '10:00', tz: 'UTC', name: 'Guest', email: 'guest@example.test' }),
    })
    assert(response.status < 400, String(response.status))
    await until(() => messages.length === 2, 'new request alert')
    assert.equal(messages[1].to, phone)
    assert.match(messages[1].text, /demande/i)
    assert.match(messages[1].text, / https:\/\/booking\.example\.test\/dashboard\/bookings$/)
    assert.doesNotMatch(messages[1].text, /guest|@|review|token/i)
    await submit('form[action$="/notifications/remove"]', {})
    assert.equal(await count('[name^=sms_]:disabled'), 5)
    assert.equal(await count('[name^=sms_]:checked'), 0)
    assert.equal(await count('[name^=email_]:checked'), 4)
  })
} finally {
  gateway.close()
}
