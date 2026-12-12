#!/usr/bin/env python3
"""Connection / fake-lag check for one player on SpearMace, compared with everyone else. Read-only.
   python3 conn-check.py <name>"""
import collections, glob, gzip, os, re, sys

NAME = (sys.argv[1] if len(sys.argv) > 1 else 'Prime_maty').lower()
S = '/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97'

def all_lines():
    for f in sorted(glob.glob(S + '/logs/*.log.gz')) + [S + '/logs/latest.log']:
        if not os.path.exists(f): continue
        day = os.path.basename(f)[:10]
        op = gzip.open if f.endswith('.gz') else open
        try:
            for l in op(f, 'rt', errors='ignore'): yield day, l.rstrip()
        except Exception: pass

LOST = re.compile(r'\]: (\w{3,16}) lost connection: (.+)$')
JOIN = re.compile(r'\]: (\w{3,16}) joined the game')
KICK = re.compile(r'Kicked (\w{3,16})|(\w{3,16}) was kicked|kicked (\w{3,16}) for', re.I)
MOVED = re.compile(r'\]: (\w{3,16}) moved (too quickly|wrongly)')
AC = re.compile(r'(grim|vulcan|spartan|matrix|negativity|polar|karhu|themis)', re.I)

joins = collections.Counter(); reasons = collections.defaultdict(collections.Counter)
moved = collections.Counter(); kicks = collections.Counter(); ac_lines = []; ac_checks = collections.Counter()
for day, l in all_lines():
    m = JOIN.search(l)
    if m: joins[m.group(1).lower()] += 1
    m = LOST.search(l)
    if m:
        r = m.group(2).strip()
        r = 'Timed out' if 'timed out' in r.lower() else ('Disconnected (normal quit)' if r.lower() in ('disconnected', 'disconnect') else r[:60])
        reasons[m.group(1).lower()][r] += 1
    m = MOVED.search(l)
    if m: moved[m.group(1).lower()] += 1
    m = KICK.search(l)
    if m:
        who = next(g for g in m.groups() if g)
        kicks[who.lower()] += 1
    if NAME in l.lower() and AC.search(l):
        ac_lines.append(day + ' ' + l[-170:])
        c = re.search(r'(?:failed|flagged|check)\s*:?\s*([A-Za-z]+(?:\s?[A-Za-z]+)?)', l, re.I)
        ac_checks[(c.group(1) if c else 'other')[:30]] += 1

def rate(n, d): return f'{(100 * n / d):.0f}%' if d else '-'
me_j = joins[NAME]; me_to = reasons[NAME]['Timed out']
others = [p for p in joins if p != NAME and joins[p] >= 5]
o_j = sum(joins[p] for p in others); o_to = sum(reasons[p]['Timed out'] for p in others)

print(f'== {NAME} on SpearMace (all logs)')
print(f'   joins: {me_j} | kicks: {kicks[NAME]} | "moved too quickly": {moved[NAME]}')
print('   how sessions ended:', dict(reasons[NAME].most_common()))
print(f'   timed out: {me_to} of {me_j} joins = {rate(me_to, me_j)}')
print(f'== everyone else (players with 5+ joins: {len(others)})')
print(f'   timed out: {o_to} of {o_j} joins = {rate(o_to, o_j)}')
worst = sorted(others, key=lambda p: reasons[p]["Timed out"] / joins[p], reverse=True)[:5]
print('   highest time-out rates:', ', '.join(f'{p} {rate(reasons[p]["Timed out"], joins[p])}' for p in worst))
print(f'   most "moved too quickly":', ', '.join(f'{p} {n}' for p, n in moved.most_common(5)))
print(f'== anticheat lines mentioning {NAME}: {len(ac_lines)}')
print('   by check:', dict(ac_checks.most_common(10)))
for x in ac_lines[-15:]: print('  ', x)
print('== anticheat plugins installed:', [x for x in os.listdir(S + '/plugins') if AC.search(x)] or 'none')
