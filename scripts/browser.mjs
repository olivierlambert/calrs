import assert from 'node:assert/strict'
import { spawn, spawnSync } from 'node:child_process'
import { mkdtemp, readFile, writeFile } from 'node:fs/promises'
import { tmpdir } from 'node:os'
import { resolve, join } from 'node:path'
import { createServer } from 'node:net'

// Each scenario gets a new server, SQLite database and browser profile.
export async function withBrowser(name, scenario, { localBaseUrl = false } = {}) {
  const dir = await mkdtemp(join(tmpdir(), `calrs-${name}-`))
  const binary = resolve(process.env.CALRS_BINARY || 'target/debug/calrs')
  const reserve = createServer()
  await new Promise(r => reserve.listen(0, '127.0.0.1', r))
  const port = reserve.address().port
  await new Promise(r => reserve.close(r))
  const base = `http://localhost:${port}`
  const server = spawn(binary, ['--data-dir', join(dir, 'data'), 'serve', '--port', String(port)], {
    env: localBaseUrl ? { ...process.env, CALRS_BASE_URL: base } : process.env,
  })
  let serverLog = ''
  server.stdout.on('data', d => { serverLog += d })
  server.stderr.on('data', d => { serverLog += d })
  let chrome, ws
  let browserLog = ''
  const pause = ms => new Promise(r => setTimeout(r, ms))
  async function until(fn, description, timeout = 15000) {
    const deadline = Date.now() + timeout
    while (Date.now() < deadline) {
      const result = await fn()
      if (result) return result
      await pause(100)
    }
    throw new Error(`Timed out: ${description}`)
  }

  try {
    await until(async () => {
      if (server.exitCode !== null) throw new Error(`Server stopped: ${serverLog}`)
      try { return (await fetch(`${base}/auth/login`)).ok } catch { return false }
    }, 'server startup')
    chrome = spawn(process.env.CHROME_BINARY || 'google-chrome', [
      '--headless', '--disable-gpu', '--no-first-run', '--no-default-browser-check',
      '--remote-debugging-port=0', `--user-data-dir=${join(dir, 'chrome')}`, 'about:blank',
    ])
    chrome.stderr.on('data', d => { browserLog += d })
    const debugPort = await until(async () => {
      if (chrome.exitCode !== null) throw new Error(`Chrome stopped: ${browserLog}`)
      try { return (await readFile(join(dir, 'chrome', 'DevToolsActivePort'), 'utf8')).split('\n')[0] } catch { return false }
    }, 'Chrome startup')
    const pages = await (await fetch(`http://127.0.0.1:${debugPort}/json/list`)).json()
    ws = new WebSocket(pages.find(p => p.type === 'page').webSocketDebuggerUrl)
    await new Promise((r, reject) => { ws.onopen = r; ws.onerror = reject })
    let nextId = 0
    const pending = new Map()
    const loads = new Set()
    ws.onmessage = event => {
      const message = JSON.parse(event.data)
      if (message.id) {
        const p = pending.get(message.id)
        if (!p) return
        pending.delete(message.id)
        message.error ? p.reject(new Error(JSON.stringify(message.error))) : p.resolve(message.result)
      }
      if (message.method === 'Page.loadEventFired') {
        for (const r of loads) r()
        loads.clear()
      }
    }
    const call = (method, params = {}) => new Promise((resolve, reject) => {
      const id = ++nextId
      pending.set(id, { resolve, reject })
      ws.send(JSON.stringify({ id, method, params }))
    })
    await call('Page.enable')
    await call('Runtime.enable')
    await call('Network.enable')
    await call('Network.setExtraHTTPHeaders', { headers: { 'Accept-Language': 'en' } })
    const evaluate = async expression => {
      const result = await call('Runtime.evaluate', { expression, returnByValue: true, awaitPromise: true, userGesture: true })
      if (result.exceptionDetails) throw new Error(JSON.stringify(result.exceptionDetails))
      return result.result.value
    }
    const navigation = async action => {
      let timer, done
      const loaded = new Promise((r, reject) => {
        done = r
        loads.add(r)
        timer = setTimeout(() => { loads.delete(r); reject(new Error('Navigation timed out')) }, 15000)
      })
      try { await action(); await loaded } finally { clearTimeout(timer); loads.delete(done) }
    }
    const go = path => navigation(() => call('Page.navigate', { url: base + path }))
    const text = () => evaluate('document.body.innerText')
    const submit = (selector, fields, button) => navigation(() => evaluate(`(() => {
      const form = document.querySelector(${JSON.stringify(selector)});
      if (!form) throw new Error('Missing form: ' + ${JSON.stringify(selector)});
      for (const [name, value] of Object.entries(${JSON.stringify(fields)})) {
        const input = form.elements.namedItem(name);
        if (!input) throw new Error('Missing field: ' + name);
        input.value = value;
      }
      const button = ${JSON.stringify(button || null)};
      if (!form.reportValidity()) throw new Error('Invalid form');
      form.requestSubmit(button ? form.querySelector(button) : undefined);
    })()`))
    const screenshot = async name => {
      const { data } = await call('Page.captureScreenshot', { format: 'png', captureBeyondViewport: true })
      await writeFile(join(dir, `${name}.png`), Buffer.from(data, 'base64'))
    }
    const jsErrors = []
    const originalMessage = ws.onmessage
    ws.onmessage = event => {
      const message = JSON.parse(event.data)
      if (message.method === 'Runtime.exceptionThrown') jsErrors.push(message.params.exceptionDetails)
      originalMessage(event)
    }

    const sql = statements => {
      const result = spawnSync('python3', ['-c', `import sqlite3,sys
with sqlite3.connect(sys.argv[1]) as db:
 db.executescript(sys.argv[2])`, join(dir, 'data', 'calrs.db'), statements], { encoding: 'utf8' })
      assert.equal(result.status, 0, result.stderr)
    }
    await call('Page.bringToFront')
    await call('Emulation.setDeviceMetricsOverride', { width: 1280, height: 960, deviceScaleFactor: 1, mobile: false })
    await scenario({ base, call, evaluate, go, navigation, screenshot, sql, submit, text, until })
    assert.deepEqual(jsErrors, [])
  } finally {
    ws?.close()
    chrome?.kill('SIGTERM')
    server.kill('SIGTERM')
    await writeFile(join(dir, 'server.log'), serverLog)
    await writeFile(join(dir, 'chrome.log'), browserLog)
    console.log(`Browser test artifacts: ${dir}`)
  }
}
