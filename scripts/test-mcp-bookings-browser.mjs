// End-to-end MCP consent and revocation with a disposable loopback client.
// Run from the repository root with Node 22+, Python 3 and Chrome.
import assert from 'node:assert/strict'
import { createHash, randomBytes } from 'node:crypto'
import { createServer } from 'node:http'
import { withBrowser } from './browser.mjs'

for (const key of Object.keys(process.env)) {
  if (key.startsWith('CALRS_') && key !== 'CALRS_BINARY') delete process.env[key]
}

await withBrowser('mcp-bookings', async ({ base, evaluate, go, sql, submit }) => {
  await go('/auth/register')
  await submit('form', { name: 'Test Host', email: 'host@example.test', password: 'local-browser-test-password' })
  // Simulate an existing identity verified on sign-in by the instance's IdP.
  sql(`
    UPDATE users SET email_verified_by_idp=1, timezone='Europe/Paris';
    INSERT INTO event_types (id,account_id,slug,title,duration_min,requires_confirmation,timezone)
      SELECT 'ev',id,'review','Project review',30,1,'UTC' FROM accounts LIMIT 1;
    INSERT INTO bookings (id,event_type_id,uid,guest_name,guest_email,guest_timezone,start_at,end_at,status,
                          cancel_token,reschedule_token,confirm_token,time_version,pending_expires_at)
      SELECT name,'ev',name || '@calrs',name,name || '@example.test','UTC',
             strftime('%Y-%m-%dT12:00:00Z','now',offset_days),
             strftime('%Y-%m-%dT12:30:00Z','now',offset_days),'pending',
             name || '-cancel',name || '-move',name || '-approve',1,deadline
        FROM (SELECT 'Future' name, '+90 days' offset_days, strftime('%Y-%m-%dT%H:%M:%SZ','now','+2 hours') deadline
              UNION ALL SELECT 'Expired','+3 days',strftime('%Y-%m-%dT%H:%M:%SZ','now','-2 hours'));
  `)
  const meta = await (await fetch(base + '/.well-known/oauth-protected-resource/mcp')).json()
  const resource = base + '/mcp'
  assert.equal(meta.resource, resource)
  const scope = 'profile:read bookings:read'
  const state = randomBytes(24).toString('base64url')
  const verifier = randomBytes(48).toString('base64url')
  const challenge = createHash('sha256').update(verifier).digest('base64url')
  let code
  const callback = createServer((request, response) => {
    const url = new URL(request.url, 'http://127.0.0.1')
    if (url.pathname === '/callback' && url.searchParams.get('state') === state) {
      code = url.searchParams.get('code')
    }
    response.end('Local client')
  })
  await new Promise(resolve => callback.listen(0, '127.0.0.1', resolve))
  try {
    const redirect = 'http://127.0.0.1:' + callback.address().port + '/callback'
    const registration = await fetch(base + '/oauth/register', {
      method: 'POST', headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ client_name: 'Local reader', redirect_uris: [redirect], token_endpoint_auth_method: 'none' }),
    })
    assert.equal(registration.status, 201)
    const { client_id } = await registration.json()
    const auth = { client_id, redirect_uri: redirect, resource }
    await go('/oauth/authorize?' + new URLSearchParams({
      ...auth, response_type: 'code', code_challenge_method: 'S256', code_challenge: challenge, scope, state,
    }))
    const permissions = await evaluate('Array.from(document.querySelectorAll(".oauth-consent-permissions li"), li => li.innerText)')
    assert.equal(permissions.length, 2)
    assert(permissions.some(item => item.includes('bookings')))
    assert(permissions.some(item => item.includes('email')))
    await submit('.oauth-consent-actions', {}, '[value=allow]')
    assert(code)
    const exchange = await fetch(base + '/oauth/token', {
      method: 'POST',
      body: new URLSearchParams({ ...auth, grant_type: 'authorization_code', code, code_verifier: verifier }),
    })
    assert.equal(exchange.status, 200)
    const tokens = await exchange.json()
    assert.equal(tokens.scope, scope)
    const send = (method, params) => fetch(resource, {
      method: 'POST',
      headers: { Authorization: 'Bearer ' + tokens.access_token, 'Content-Type': 'application/json',
        Accept: 'application/json, text/event-stream', 'MCP-Protocol-Version': '2025-11-25' },
      body: JSON.stringify({ jsonrpc: '2.0', id: 1, method, params }),
    })
    const init = await send('initialize', { protocolVersion: '2025-11-25', capabilities: {},
      clientInfo: { name: 'Local reader', version: '1' } })
    assert.equal((await init.json()).result.serverInfo.name, 'calrs')
    const rpc = (name, args = {}) => send('tools/call', { name, arguments: args })
    const read = async (name, args) => {
      const response = await rpc(name, args)
      assert.equal(response.status, 200)
      const { result } = await response.json()
      assert.equal(result.isError, false)
      return result.structuredContent
    }
    const account = await read('whoami')
    assert(account.email_verified && account.email === 'host@example.test')
    const queue = await read('list_pending_approvals')
    assert.equal(queue.total, 1)
    assert.equal(queue.dashboard_url, base + '/dashboard/bookings#bk-pending')
    assert.equal(queue.bookings[0].guest_name, 'Future')
    assert.equal(queue.bookings[0].can_decide, true)
    assert.equal((await rpc('get_available_slots')).status, 403)
    await go('/dashboard/bookings#bk-pending')
    assert.equal(await evaluate('document.querySelector("#bk-pending .num").innerText'), '1')
    sql("UPDATE bookings SET status='confirmed' WHERE id='Future'")
    assert.equal((await read('list_pending_approvals')).total, 0)
    assert.equal((await read('get_booking', { id: 'Future' })).booking.status, 'confirmed')
    const future = await read('list_bookings', {
      status: 'confirmed', from: new Date().toISOString(), to: new Date(Date.now() + 100 * 86400000).toISOString(),
    })
    assert.equal(future.bookings[0].uid, 'Future@calrs')
    await go('/dashboard/settings/apps')
    assert.deepEqual(await evaluate('Array.from(document.querySelectorAll(".app-scopes li"), li => li.innerText)'), permissions)
    await submit('#revoke-app-1', {})
    assert.equal((await rpc('whoami')).status, 401)
  } finally {
    callback.close()
  }
}, { localBaseUrl: true })
