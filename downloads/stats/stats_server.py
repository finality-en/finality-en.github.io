#!/usr/bin/env python3
"""Finality site stats: a tiny private analytics service (Python stdlib only).

- POST /_t/e         collector (public, behind Caddy on store.finalitymc.org)
- GET  /stats/       dashboard (login required, behind Caddy on admin.finalitymc.org)
- GET  /stats/api/*  JSON for the dashboard (login required)

Privacy: no cookies or storage on visitors' devices, no IPs stored. A visitor is a
hash of (IP + browser + a random salt that is replaced every day), so the same
person can't be followed from one day to the next. Raw rows are kept 90 days.
"""
import hashlib, hmac, http.server, json, os, re, secrets, socketserver, sqlite3, sys, threading, time
from datetime import datetime, timedelta
from urllib.parse import urlparse, parse_qs
from zoneinfo import ZoneInfo

HOME = os.environ.get('STATS_HOME', '/opt/finality/stats')
DB = os.path.join(HOME, 'stats.db')
PASSFILE = os.path.join(HOME, 'password')
DASH = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'dashboard.html')
PORT = int(os.environ.get('STATS_PORT', '8790'))
TZ = ZoneInfo('Europe/London')
ALLOWED_ORIGINS = ('https://finalitymc.org', 'https://www.finalitymc.org')
KEEP_DAYS = 90
LIVE_SECS = 45
SESSION_GAP = 30 * 60
BOT = re.compile(r'bot|crawl|spider|slurp|headless|lighthouse|preview|facebookexternal|curl|wget|python|httpclient|monitor|uptime', re.I)

lock = threading.Lock()
salt = {'day': None, 'v': None}
sessions = {}      # visitor -> [session_id, last_ts]
logins = {}        # client key -> [fails, first_fail_ts]
tokens = {}        # session token -> expiry


def now():
    return time.time()


def today():
    return datetime.now(TZ).strftime('%Y-%m-%d')


def db():
    c = sqlite3.connect(DB, timeout=10)
    c.execute('pragma journal_mode=wal')
    return c


def init():
    os.makedirs(HOME, exist_ok=True)
    c = db()
    c.executescript('''
    create table if not exists pv(pid text primary key, day text, ts integer, last integer, visitor text, session text,
        path text, ref text, device text, browser text, country text, width integer, active integer default 0);
    create index if not exists pv_day on pv(day);
    create index if not exists pv_last on pv(last);
    create table if not exists clicks(ts integer, day text, path text, label text, href text);
    create index if not exists clicks_day on clicks(day);
    create table if not exists meta(k text primary key, v text);
    ''')
    c.commit(); c.close()


def visitor_id(ip, ua):
    d = today()
    with lock:
        if salt['day'] != d:
            salt['day'], salt['v'] = d, secrets.token_hex(16)   # old salt is forgotten
            sessions.clear()
        s = salt['v']
    return hashlib.sha256((s + '|' + ip + '|' + ua).encode()).hexdigest()[:16]


def session_for(v, t):
    with lock:
        cur = sessions.get(v)
        if cur and t - cur[1] < SESSION_GAP:
            cur[1] = t
            return cur[0]
        sid = secrets.token_hex(6)
        sessions[v] = [sid, t]
        return sid


def device_of(ua, w):
    u = ua.lower()
    if 'ipad' in u or 'tablet' in u or ('android' in u and 'mobile' not in u):
        return 'Tablet'
    if 'mobi' in u or 'iphone' in u or (w and w < 760):
        return 'Phone'
    return 'Desktop'


def browser_of(ua):
    for name, pat in (('Edge', 'Edg/'), ('Opera', 'OPR/'), ('Samsung', 'SamsungBrowser'), ('Firefox', 'Firefox/'),
                      ('Chrome', 'Chrome/'), ('Safari', 'Safari/')):
        if pat in ua:
            return name
    return 'Other'


def clean_path(p):
    p = (p or '/')[:200]
    p = urlparse(p).path or '/'
    p = re.sub(r'/index\.html$', '/', p)
    return p if p.startswith('/') else '/' + p


def clean_ref(r):
    try:
        h = urlparse(r).hostname or ''
    except Exception:
        return ''
    h = h.lower().removeprefix('www.')
    if not h or h.endswith('finalitymc.org'):
        return ''
    return h[:80]


def clip(s, n):
    s = re.sub(r'\s+', ' ', str(s or '')).strip()
    return s[:n]


def collect(ev, ip, ua, country):
    if not ua or BOT.search(ua):
        return
    t = int(now())
    pid = clip(ev.get('pid'), 24)
    if not re.fullmatch(r'[A-Za-z0-9]{8,24}', pid or ''):
        return
    kind = ev.get('t')
    c = db()
    try:
        if kind == 'pv':
            v = visitor_id(ip, ua)
            w = ev.get('w') if isinstance(ev.get('w'), int) else 0
            c.execute('insert or ignore into pv(pid,day,ts,last,visitor,session,path,ref,device,browser,country,width) values(?,?,?,?,?,?,?,?,?,?,?,?)',
                      (pid, today(), t, t, v, session_for(v, t), clean_path(ev.get('p')), clean_ref(ev.get('r')),
                       device_of(ua, w), browser_of(ua), clip(country, 2).upper() or '', w))
        elif kind in ('hb', 'leave'):
            a = ev.get('a') if isinstance(ev.get('a'), int) else 0
            a = max(0, min(a, 120000))                     # at most 2 min per beat
            c.execute('update pv set active=active+?, last=? where pid=?', (a, t if kind == 'hb' else t - LIVE_SECS - 1, pid))
            if kind == 'hb':
                r = c.execute('select visitor from pv where pid=?', (pid,)).fetchone()
                if r:
                    session_for(r[0], t)
        elif kind == 'click':
            r = c.execute('select path from pv where pid=?', (pid,)).fetchone()
            if r:
                c.execute('insert into clicks values(?,?,?,?,?)', (t, today(), r[0], clip(ev.get('x'), 60), clip(ev.get('h'), 120)))
                c.execute('update pv set last=? where pid=?', (t, pid))
        c.commit()
    finally:
        c.close()


def cleanup():
    while True:
        try:
            cut = (datetime.now(TZ) - timedelta(days=KEEP_DAYS)).strftime('%Y-%m-%d')
            c = db(); c.execute('delete from pv where day<?', (cut,)); c.execute('delete from clicks where day<?', (cut,)); c.commit(); c.close()
            t = now()
            with lock:
                for k in [k for k, e in tokens.items() if e < t]:
                    tokens.pop(k, None)
                for k in [k for k, v in sessions.items() if t - v[1] > SESSION_GAP]:
                    sessions.pop(k, None)
        except Exception as e:
            print('cleanup error', e, file=sys.stderr)
        time.sleep(3600)


# ---------- dashboard data ----------
def fmt_rows(rows, keys):
    return [dict(zip(keys, r)) for r in rows]


def summary(days):
    days = max(1, min(days, KEEP_DAYS))
    end = datetime.now(TZ)
    start = (end - timedelta(days=days - 1)).strftime('%Y-%m-%d')
    c = db()
    q = lambda s, *a: c.execute(s, a).fetchall()
    out = {}
    out['range'] = {'start': start, 'end': end.strftime('%Y-%m-%d'), 'days': days}
    per = {r[0]: r for r in q('''select day, count(distinct visitor), count(*), count(distinct session), coalesce(sum(active),0)
                                  from pv where day>=? group by day''', start)}
    daily = []
    for i in range(days):
        d = (end - timedelta(days=days - 1 - i)).strftime('%Y-%m-%d')
        r = per.get(d, (d, 0, 0, 0, 0))
        daily.append({'day': d, 'visitors': r[1], 'views': r[2], 'sessions': r[3], 'avgTime': round(r[4] / 1000 / r[1]) if r[1] else 0})
    out['daily'] = daily
    tv, tvw, ts, ta = q('''select count(distinct day||visitor), count(*), count(distinct session), coalesce(sum(active),0) from pv where day>=?''', start)[0]
    sess = q('''select count(*), sum(case when n=1 and a<10000 then 1 else 0 end), avg(a) from
                (select session, count(*) n, sum(active) a from pv where day>=? group by session)''', start)[0]
    out['totals'] = {'visitors': tv, 'views': tvw, 'sessions': ts,
                     'avgTimePerVisitor': round(ta / 1000 / tv) if tv else 0,
                     'avgSession': round((sess[2] or 0) / 1000),
                     'bounce': round(100 * (sess[1] or 0) / sess[0]) if sess[0] else 0,
                     'pagesPerSession': round(tvw / ts, 1) if ts else 0}
    out['pages'] = fmt_rows(q('''select path, count(*) v, count(distinct visitor) u, round(avg(active)/1000) t from pv
                                  where day>=? group by path order by v desc limit 25''', start), ['path', 'views', 'visitors', 'avgTime'])
    out['clicks'] = fmt_rows(q('''select label, href, path, count(*) n from clicks where day>=?
                                   group by label, href, path order by n desc limit 30''', start), ['label', 'href', 'path', 'count'])
    out['refs'] = fmt_rows(q('''select case when ref='' then 'Direct / none' else ref end r, count(distinct day||visitor) n from pv
                                 where day>=? and ts=(select min(ts) from pv p2 where p2.session=pv.session) group by r order by n desc limit 15''', start), ['ref', 'visitors'])
    for key, col in (('devices', 'device'), ('browsers', 'browser'), ('countries', 'country')):
        out[key] = fmt_rows(q(f'''select case when {col}='' then '?' else {col} end x, count(distinct day||visitor) n from pv
                                   where day>=? group by x order by n desc limit 12''', start), ['name', 'visitors'])
    hours = [0] * 24
    for (ts_,) in q('select ts from pv where day=?', end.strftime('%Y-%m-%d')):
        hours[datetime.fromtimestamp(ts_, TZ).hour] += 1
    out['hoursToday'] = hours
    c.close()
    return out


def live():
    t = int(now())
    c = db()
    rows = c.execute('''select path, device, country, ref, ? - ts, active, visitor from pv where last>=? order by ts desc''',
                     (t, t - LIVE_SECS)).fetchall()
    c.close()
    seen, people = set(), []
    for r in rows:                     # one row per person (their latest page)
        if r[6] in seen:
            continue
        seen.add(r[6])
        people.append({'path': r[0], 'device': r[1], 'country': r[2] or '?', 'ref': r[3], 'onPage': r[4], 'active': round(r[5] / 1000)})
    return {'count': len(people), 'people': people[:50], 'at': t}


# ---------- auth ----------
def check_password(pw):
    try:
        salt_hex, h = open(PASSFILE).read().strip().split(':')
    except Exception:
        return False
    got = hashlib.scrypt(pw.encode(), salt=bytes.fromhex(salt_hex), n=2 ** 14, r=8, p=1).hex()
    return hmac.compare_digest(got, h)


def set_password():
    import getpass
    a = getpass.getpass('New dashboard password (12+ characters): ')
    if len(a) < 12:
        sys.exit('Too short - use at least 12 characters.')
    if getpass.getpass('Again: ') != a:
        sys.exit('They did not match.')
    s = secrets.token_bytes(16)
    os.makedirs(HOME, exist_ok=True)
    with open(PASSFILE, 'w') as f:
        f.write(s.hex() + ':' + hashlib.scrypt(a.encode(), salt=s, n=2 ** 14, r=8, p=1).hex())
    os.chmod(PASSFILE, 0o600)
    print('Password saved (only a scrypt hash is stored).')


LOGIN_PAGE = '''<!doctype html><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1"><meta name=robots content=noindex>
<title>Finality stats</title><style>body{margin:0;min-height:100vh;display:grid;place-items:center;background:#0c0e12;color:#e8eaf0;font:15px system-ui,sans-serif}
form{background:#151922;border:1px solid #262c38;padding:28px;width:300px}h1{font-size:18px;margin:0 0 16px}input,button{width:100%;box-sizing:border-box;padding:11px;margin:6px 0;border:1px solid #2c3342;background:#0f1218;color:inherit;font:inherit}
button{background:#d94040;border:0;font-weight:700;cursor:pointer}p{color:#ff8080;font-size:13px;min-height:1em}</style>
<form method=post action="/stats/login"><h1>Finality stats</h1><input type=password name=pw placeholder=Password autofocus autocomplete=current-password><button>Sign in</button><p>{MSG}</p></form>'''


class H(http.server.BaseHTTPRequestHandler):
    server_version = 'fstats'
    sys_version = ''

    def log_message(self, *a):
        pass

    def client_ip(self):
        ip = self.client_address[0]
        if ip in ('127.0.0.1', '::1'):              # only trust Caddy's header
            ip = (self.headers.get('X-Forwarded-For') or ip).split(',')[0].strip()
        return ip

    def send(self, code, body=b'', ctype='application/json', extra=None):
        if isinstance(body, (dict, list)):
            body = json.dumps(body, separators=(',', ':')).encode()
        elif isinstance(body, str):
            body = body.encode()
        self.send_response(code)
        self.send_header('Content-Type', ctype + ('; charset=utf-8' if ctype.startswith(('text', 'application/json')) else ''))
        self.send_header('Content-Length', str(len(body)))
        self.send_header('Cache-Control', 'no-store')
        self.send_header('X-Content-Type-Options', 'nosniff')
        self.send_header('Referrer-Policy', 'no-referrer')
        for k, v in (extra or {}).items():
            self.send_header(k, v)
        self.end_headers()
        if self.command != 'HEAD':
            self.wfile.write(body)

    def authed(self):
        m = re.search(r'(?:^|;\s*)fst=([A-Za-z0-9_-]{20,})', self.headers.get('Cookie') or '')
        if not m:
            return False
        with lock:
            e = tokens.get(m.group(1))
        return bool(e and e > now())

    def body(self, limit=4096):
        n = int(self.headers.get('Content-Length') or 0)
        if n <= 0 or n > limit:
            return None
        return self.rfile.read(n)

    def do_OPTIONS(self):
        o = self.headers.get('Origin', '')
        self.send(204, b'', 'text/plain', {'Access-Control-Allow-Origin': o if o in ALLOWED_ORIGINS else ALLOWED_ORIGINS[0],
                                           'Access-Control-Allow-Methods': 'POST', 'Access-Control-Allow-Headers': 'Content-Type', 'Vary': 'Origin'})

    def do_POST(self):
        p = urlparse(self.path).path
        if p == '/_t/e':
            o = self.headers.get('Origin', '')
            if o and o not in ALLOWED_ORIGINS:
                return self.send(403, b'', 'text/plain')
            raw = self.body()
            try:
                ev = json.loads(raw or b'')
                if isinstance(ev, dict):
                    collect(ev, self.client_ip(), clip(self.headers.get('User-Agent'), 300), self.headers.get('CF-IPCountry') or '')
            except Exception:
                pass
            return self.send(204, b'', 'text/plain', {'Access-Control-Allow-Origin': o or ALLOWED_ORIGINS[0], 'Vary': 'Origin'})
        if p == '/stats/login':
            key = self.client_ip()
            t = now()
            with lock:
                f = logins.get(key, [0, t])
                if t - f[1] > 900:
                    f = [0, t]
                logins[key] = f
                locked = f[0] >= 5
            if locked:
                return self.send(429, LOGIN_PAGE.replace('{MSG}', 'Too many tries. Wait 15 minutes.'), 'text/html')
            pw = parse_qs((self.body(1024) or b'').decode(errors='ignore')).get('pw', [''])[0]
            if pw and check_password(pw):
                tok = secrets.token_urlsafe(32)
                with lock:
                    tokens[tok] = t + 7 * 86400
                    logins.pop(key, None)
                return self.send(303, b'', 'text/plain', {'Location': '/stats/',
                                 'Set-Cookie': f'fst={tok}; Path=/stats; Max-Age=604800; HttpOnly; Secure; SameSite=Strict'})
            with lock:
                logins[key][0] += 1
            time.sleep(1)
            return self.send(401, LOGIN_PAGE.replace('{MSG}', 'Wrong password.'), 'text/html')
        self.send(404, b'', 'text/plain')

    def do_GET(self):
        u = urlparse(self.path)
        p = u.path
        if p == '/_t/ok':
            return self.send(200, {'ok': True})
        if p in ('/stats', '/stats/'):
            if not self.authed():
                return self.send(200, LOGIN_PAGE.replace('{MSG}', ''), 'text/html')
            return self.send(200, open(DASH, 'rb').read(), 'text/html',
                             {'Content-Security-Policy': "default-src 'self'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; img-src 'self' data:; connect-src 'self'; frame-ancestors 'none'"})
        if p == '/stats/logout':
            m = re.search(r'fst=([A-Za-z0-9_-]+)', self.headers.get('Cookie') or '')
            if m:
                with lock:
                    tokens.pop(m.group(1), None)
            return self.send(303, b'', 'text/plain', {'Location': '/stats/', 'Set-Cookie': 'fst=; Path=/stats; Max-Age=0; HttpOnly; Secure; SameSite=Strict'})
        if p.startswith('/stats/api/'):
            if not self.authed():
                return self.send(401, {'error': 'login'})
            if p == '/stats/api/summary':
                try:
                    d = int(parse_qs(u.query).get('days', ['7'])[0])
                except ValueError:
                    d = 7
                return self.send(200, summary(d))
            if p == '/stats/api/live':
                return self.send(200, live())
        self.send(404, b'', 'text/plain')

    do_HEAD = do_GET


class Server(socketserver.ThreadingMixIn, http.server.HTTPServer):
    daemon_threads = True
    allow_reuse_address = True


if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == 'set-password':
        set_password(); sys.exit()
    init()
    threading.Thread(target=cleanup, daemon=True).start()
    print(f'finality-stats on 127.0.0.1:{PORT}', flush=True)
    Server(('127.0.0.1', PORT), H).serve_forever()
