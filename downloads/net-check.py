#!/usr/bin/env python3
"""Read-only: one player's network history today - proxy (Velocity) + SpearMace connect / disconnect lines,
   with reasons (timeouts, read timeouts, kicks) and session lengths. No raw IPs printed.
   python3 net-check.py <name> [HH:MM focus]"""
import glob, gzip, hashlib, os, re, sys, datetime
NAME = sys.argv[1] if len(sys.argv) > 1 else 'Prime_maty'; n = NAME.lower()
FOCUS = sys.argv[2] if len(sys.argv) > 2 else None
V = '/var/lib/pterodactyl/volumes'
SRV = {'proxy': V + '/eab5802e-8119-4151-82d7-209c8df36f09/logs', 'SpearMace': V + '/9b618852-57d9-4326-b2ae-506798142a97/logs',
       'hub': V + '/273057c1-36c0-4367-9a19-cbb3c3d42bb3/logs'}
IP = re.compile(r'\b\d{1,3}(?:\.\d{1,3}){3}(?::\d+)?\b')
mask = lambda l: IP.sub(lambda m: 'ip#' + hashlib.sha256(m.group().split(':')[0].encode()).hexdigest()[:6], l)
today = datetime.date.today().isoformat()
def lines(d):
    fs = sorted(glob.glob(d + f'/{today}-*.log.gz'), key=lambda f: int(re.search(r'-(\d+)\.log\.gz$', f).group(1))) + [d + '/latest.log']
    for f in fs:
        if not os.path.exists(f): continue
        try:
            for l in (gzip.open(f, 'rt', errors='ignore') if f.endswith('.gz') else open(f, errors='ignore')): yield l.rstrip()
        except Exception: pass
KEY = re.compile(r'(connect|disconnect|lost connection|timed out|timeout|readtimeout|kick|joined|left the game|logged in|has connected|has disconnected|unable to connect|exception|closed|switch|ping)', re.I)
for name, d in SRV.items():
    out = [l for l in lines(d) if n in l.lower() and KEY.search(l)]
    print(f'\n===== {name}: {len(out)} connection lines for {NAME} today')
    for l in out[-40:]:
        mark = '  <<' if FOCUS and l.startswith('[' + FOCUS) else ''
        print('  ' + mask(l)[:220] + mark)
# proxy-wide health: how many players timed out per minute around the focus time
if FOCUS:
    hh, mm = map(int, FOCUS.split(':'))
    print(f'\n===== proxy: ALL players timing out / read-timeout, {FOCUS} -5..+5 min (server-wide network blip = many at once)')
    for l in lines(SRV['proxy']):
        m = re.match(r'^\[(\d\d):(\d\d)', l)
        if not m: continue
        t = int(m.group(1)) * 60 + int(m.group(2))
        if abs(t - (hh * 60 + mm)) <= 5 and re.search(r'timed out|readtimeout|timeout', l, re.I): print('  ' + mask(l)[:200])
