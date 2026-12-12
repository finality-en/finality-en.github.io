#!/usr/bin/env python3
"""Read-only: did a player lag out, or did the server lag? Finds the player's last death in today's SpearMace log,
   then shows the server + player timeline around it. No raw IPs are printed.
   python3 lagout-check.py <name> [minutes-window]"""
import glob, gzip, hashlib, os, re, sys, datetime
NAME = sys.argv[1] if len(sys.argv) > 1 else 'Prime_maty'
WIN = int(sys.argv[2]) if len(sys.argv) > 2 else 3
S = '/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/logs/latest.log'
VEL = '/var/lib/pterodactyl/volumes/eab5802e-8119-4151-82d7-209c8df36f09/logs/latest.log'
IP = re.compile(r'\b\d{1,3}(?:\.\d{1,3}){3}(?::\d+)?\b')
mask = lambda l: IP.sub(lambda m: 'ip#' + hashlib.sha256(m.group().split(':')[0].encode()).hexdigest()[:6], l)
T = re.compile(r'^\[(\d\d):(\d\d):(\d\d)')
def secs(l):
    m = T.match(l); return int(m.group(1)) * 3600 + int(m.group(2)) * 60 + int(m.group(3)) if m else None
import datetime as _dt
today = _dt.date.today().isoformat()
files = sorted(glob.glob(os.path.dirname(S) + f'/{today}-*.log.gz'), key=lambda f: int(re.search(r'-(\d+)\.log\.gz$', f).group(1))) + [S]
L = []
for f in files:   # today's earlier logs too (a restart starts a new latest.log)
    try: L += (gzip.open(f, 'rt', errors='ignore') if f.endswith('.gz') else open(f, errors='ignore')).read().split('\n')
    except Exception: pass
print('== searched', len(files), 'log file(s) from today')
n = NAME.lower()
deaths = [i for i, l in enumerate(L) if n in l.lower() and re.search(r'(was (slain|killed|shot|blown|burnt|struck)|died|killed by|killstreak of \d+ was broken)', l, re.I)]
if not deaths: print('no death of', NAME, 'in today\'s log'); sys.exit()
d = deaths[-1]; t0 = secs(L[d])
print('== last death:', mask(L[d])[:200])
lo, hi = t0 - WIN * 60, t0 + WIN * 60
lag, keys = [], re.compile(r"Can't keep up|running \d+ms or|Server Watchdog|tps|ticks behind", re.I)
print(f'\n== {NAME} + server events, {WIN} min either side')
others_out = []
for l in L:
    s = secs(l)
    if s is None or s < lo or s > hi: continue
    low = l.lower()
    if keys.search(l): lag.append(l); print('  SERVER', mask(l)[:200]); continue
    if n in low and any(k in low for k in ('lost connection', 'joined', 'left', 'timed out', 'moved too', 'vulcan', 'kick', 'killed', 'slain', 'logged', 'combat', 'disconnect')):
        print('  PLAYER', mask(l)[:200])
    elif 'lost connection' in low:
        others_out.append(l)
print('\n== other players disconnecting in the same window:', len(others_out))
for l in others_out[:15]: print('   ', mask(l)[:160])
print('\n== server lag warnings in window:', len(lag), '(0 = the server did not report falling behind)')
if os.path.exists(VEL):
    print('\n== Velocity (proxy) lines for', NAME, 'in window')
    for l in open(VEL, errors='ignore'):
        s = secs(l)
        if s is not None and lo <= s <= hi and n in l.lower(): print('   ', mask(l.rstrip())[:200])
