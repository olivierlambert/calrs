#!/usr/bin/env python3
"""Check collective bookings and moves across a disconnect during CalDAV PUT (#480, #479).
Run after cargo build: python3 scripts/test-booking-disconnect.py
Only the Python standard library is required. All services run on loopback.
"""
from contextlib import closing, contextmanager
import datetime as dt
import http.client
import http.server
import os
from pathlib import Path
import socket
import socketserver
import sqlite3
import subprocess
import tempfile
import threading
import time
from urllib.parse import urlencode

binary = str(Path(os.environ.get('CALRS_BINARY', 'target/debug/calrs')).resolve())
host = '127.0.0.1'
env = dict(PATH=os.environ['PATH'], TZ='UTC', CALRS_ALLOW_PRIVATE_HOSTS=host, RUST_LOG='warn')
day = dt.date.today() + dt.timedelta(days=10)
while day.weekday() != 0:
    day += dt.timedelta(days=1)


class SMTP(socketserver.StreamRequestHandler):
    def handle(self):
        self.wfile.write(b'220 localhost fixture\r\n')
        recipients = []
        for line in self.rfile:
            if line.startswith(b'QUIT'):
                self.wfile.write(b'221 Bye\r\n')
                return
            if line.startswith(b'RCPT TO:'):
                recipients.append(line.split(b'<')[1].split(b'>')[0].decode())
            if line.startswith(b'DATA'):
                self.wfile.write(b'354 Go\r\n')
                for data in self.rfile:
                    if data == b'.\r\n':
                        self.server.messages.append(recipients)
                        recipients = []
                        break
            self.wfile.write(b'250 OK\r\n')


class Calendar(http.server.BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass

    def reply(self, status):
        self.send_response(status)
        self.send_header('Content-Length', '0')
        self.end_headers()

    def do_PUT(self):
        body = self.rfile.read(int(self.headers['Content-Length']))
        uid = next(line[4:] for line in body.decode().splitlines() if line.startswith('UID:'))
        self.server.puts.append((self.path.split('/')[1], uid))
        if len(self.server.puts) == 2:
            self.server.waiting.set()
            if not self.server.resume.wait(timeout=10):
                return
            try:
                self.reply(self.server.second_status)
            except OSError:
                pass  # The regression drops this connection with the guest's.
        else:
            self.reply(201)

    def do_HEAD(self):
        self.server.verified.append(self.path.split('/')[1])
        self.reply(200)

    def do_DELETE(self):
        self.reply(204)

    def do_PROPFIND(self):
        self.reply(404)


@contextmanager
def running(server):
    threading.Thread(target=server.serve_forever, args=(.05,), daemon=True).start()
    try:
        yield server
    finally:
        server.shutdown()
        server.server_close()


def seed(command, db, cal, smtp):
    def cli(*args):
        subprocess.run([*command, *args], env=env, input='dummy\n', text=True,
                       stdout=subprocess.DEVNULL, check=True, timeout=10)

    cli('user', 'list')  # Run the binary's migrations on a fresh database.
    db.execute("INSERT INTO teams(id,name,slug,visibility) VALUES ('t','Team','team','public')")
    for user in ('alice', 'bob'):
        email = user + '@test.example'
        db.execute("INSERT INTO users(id,name,email,username,role,timezone) VALUES (?,?,?,?,'user','UTC')",
                   (user, user, email, user))
        db.execute("INSERT INTO accounts(id,user_id,name,email,timezone) VALUES (?,?,?,?,'UTC')",
                   (user, user, user, email))
        db.execute("INSERT INTO team_members(team_id,user_id,role,source) VALUES ('t',?,'member','direct')", (user,))
        db.commit()
        cli('source', 'add', '--name', user, '--username', user, '--url', f'http://{host}:{cal.server_port}/{user}/',
            '--password-stdin', '--no-test')
        db.execute("UPDATE caldav_sources SET account_id=?,last_synced=datetime('now') WHERE name=?", (user, user))
    # Explicit destinations make successful copies observable in booking_write_copies.
    db.executescript("""
        INSERT INTO event_types(id,account_id,team_id,slug,title,duration_min,min_notice_min,timezone,scheduling_mode)
        VALUES ('e','alice','t','meeting','Test',30,0,'UTC','collective');
        INSERT INTO availability_rules(id,event_type_id,day_of_week,start_time,end_time) VALUES ('r','e',1,'09:00','17:00');
        INSERT INTO calendars(id,source_id,href) SELECT name,id,'/'||name||'/cal/' FROM caldav_sources;
        INSERT INTO event_type_write_targets(event_type_id,user_id,calendar_id) SELECT 'e',id,id FROM calendars;
    """)
    cli('config', 'smtp', '--username', '', '--host', host, '--port', str(smtp.server_address[1]),
        '--from-email', 'noreply@test.example', '--from-name', 'Local', '--tls-mode', 'none')


def check(disconnect, status, shutdown=False, cancel=False, move=None):
    with tempfile.TemporaryDirectory(prefix='calrs-disconnect-') as tmp, \
            running(http.server.ThreadingHTTPServer((host, 0), Calendar)) as cal, \
            running(socketserver.ThreadingTCPServer((host, 0), SMTP)) as smtp, \
            closing(sqlite3.connect(Path(tmp) / 'calrs.db')) as db:
        cal.puts, cal.verified, smtp.messages = [], [], []
        cal.waiting, cal.resume = threading.Event(), threading.Event()
        cal.second_status = status
        command = [binary, '--data-dir', tmp]
        seed(command, db, cal, smtp)
        if move:
            db.execute("INSERT INTO sessions(id,user_id,expires_at) VALUES ('fixture','alice',datetime('now','+1 day'))")
            db.execute("""
                INSERT INTO bookings(id,event_type_id,uid,status,guest_name,guest_email,guest_timezone,
                                     start_at,end_at,time_version,cancel_token,reschedule_token)
                VALUES ('existing','e','move@test.example','confirmed','Guest','guest@test.example',
                        'UTC',?,?,1,'cancel-test','move-test')
            """, (f'{day}T11:00:00Z', f'{day}T11:30:00Z'))
            db.commit()
        with socket.socket() as sock:
            sock.bind((host, 0))
            port = sock.getsockname()[1]
        process = subprocess.Popen([*command, 'serve', '--port', str(port)], env=env, stdout=subprocess.DEVNULL)
        conn = http.client.HTTPConnection(host, port, timeout=10)
        try:
            for _ in range(100):
                try:
                    conn.connect()
                    break
                except ConnectionRefusedError:
                    assert process.poll() is None, 'Server exited during startup'
                    time.sleep(.1)
            else:
                raise RuntimeError('Server did not start')
            fields = dict(_csrf='demo', date=str(day), time='10:00', tz='UTC')
            cookies = '__Host-calrs_csrf=demo'
            if move == 'host':
                path = '/dashboard/bookings/existing/move'
                fields['host_revision'] = 'confirmed-0'
                cookies += '; __Host-calrs_session=fixture'
            elif move == 'guest':
                path = '/booking/reschedule/move-test'
            else:
                path = '/team/team/meeting/book'
                fields.update(name='Guest', email='guest@test.example')
            conn.request('POST', path, urlencode(fields),
                         {'Cookie': cookies, 'Content-Type': 'application/x-www-form-urlencoded'})
            assert cal.waiting.wait(5), ('Second calendar was not reached', cal.puts)
            if disconnect:
                conn.close()
                time.sleep(.5)  # Let the server observe EOF while the second PUT is still blocked.
            if cancel:
                # The original POST must not send confirmations after cancellation.
                token, = db.execute("SELECT cancel_token FROM bookings").fetchone()
                with closing(http.client.HTTPConnection(host, port, timeout=10)) as client:
                    client.request('POST', '/booking/cancel/' + token, urlencode({'_csrf': 'demo'}),
                                   {'Cookie': '__Host-calrs_csrf=demo', 'Content-Type': 'application/x-www-form-urlencoded'})
                    response = client.getresponse()
                    assert response.status < 400, (response.status, response.read(150))
                    response.read()
                assert db.execute('SELECT status FROM bookings').fetchone() == ('cancelled',)
                deadline = time.monotonic() + 5
                while len(smtp.messages) < 3 and time.monotonic() < deadline:
                    time.sleep(.05)
                assert len(smtp.messages) == 3, ('Missing cancellation emails', smtp.messages)
            if shutdown:
                # The server must drain the detached write and its email tasks.
                process.terminate()
                time.sleep(.2)
                assert process.poll() is None, 'Shutdown dropped the booking'
            cal.resume.set()
            if cancel:
                # Wait until the detached request and any late emails have drained.
                process.terminate()
            if shutdown or cancel:
                assert process.wait(timeout=12) == 0
            if not disconnect:
                response = conn.getresponse()
                assert response.status < 400, (response.status, response.read(150))
                response.read()

            deadline = time.monotonic() + 5
            while len(smtp.messages) < 3 and time.monotonic() < deadline:
                time.sleep(.05)
            # Give a duplicate dispatch time to arrive before counting deliveries.
            if len(smtp.messages) == 3:
                time.sleep(.25)
            rows = db.execute("SELECT uid,status,writeback_error,writeback_attempts,"
                              "writeback_next_attempt_at FROM bookings").fetchall()
            assert len(rows) == 1, rows
            uid, state, error, attempts, retry = rows[0]
            copies = db.execute("SELECT user_id,calendar_href FROM booking_write_copies "
                                "WHERE booking_uid=? ORDER BY user_id", (uid,)).fetchall()
            expected = ['alice'] if status == 503 else ['alice', 'bob']
            if status == 503:
                recorded = '503 Service Unavailable' in (error or '') and attempts == 1 and retry is not None
            else:
                recorded = error is None and attempts == 0 and retry is None
            expected_copies = [] if cancel else [(user, f'/{user}/cal/') for user in expected]
            ok = (state == ('cancelled' if cancel else 'confirmed') and recorded and cal.puts == [('alice', uid), ('bob', uid)]
                  and cal.verified == expected and copies == expected_copies
                  and sorted(smtp.messages) == [[user + '@test.example'] for user in ('alice', 'bob', 'guest')])
            case = 'cancel' if cancel else 'shutdown' if shutdown else 'disconnected' if disconnect else 'connected'
            if move:
                case = move + ' move after disconnect'
                assert db.execute('SELECT id, start_at, ics_sequence FROM bookings').fetchone() == (
                    'existing', f'{day}T10:00:00Z', 1)
            print('PASS' if ok else 'FAIL', case, status,
                  'copies', copies, 'messages', smtp.messages, flush=True)
            if not ok:
                print('Booking', rows, 'PUTs', cal.puts, 'verified', cal.verified, flush=True)
            return ok
        finally:
            cal.resume.set()
            conn.close()
            process.terminate()
            try:
                process.wait(timeout=10)
            except subprocess.TimeoutExpired:
                process.kill()
                process.wait()


results = [check(disconnect, status) for disconnect in (False, True) for status in (503, 201)]
results.append(check(True, 201, shutdown=True))
results.append(check(True, 201, cancel=True))
results.extend(check(True, 201, move=actor) for actor in ('host', 'guest'))
assert all(results), 'Collective booking side effects incomplete or duplicated'
