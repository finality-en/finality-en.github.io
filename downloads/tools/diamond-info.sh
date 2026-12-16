#!/usr/bin/env bash
# Read-only info for Claude: Diamond scoreboard, KOTH setup, Nexo items, CMI schedule names. Prints no secrets.
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$P" <<'PY'
import os, re, sys, glob
p = sys.argv[1]
def section(f, key, maxl=90):
    if not os.path.isfile(f): print('  (missing)', f); return
    L = open(f, encoding='utf-8', errors='replace').read().split('\n'); on = False; n = 0
    for l in L:
        if re.match(r'^' + key + r':', l): on = True
        elif on and re.match(r'^\S', l): break
        if on:
            print('  ' + l[:160]); n += 1
            if n >= maxl: print('  ...'); break
print('===== TAB scoreboard'); 
tab = p + '/TAB/config.yml'
section(tab, 'scoreboard', 120)
print('===== AxKoth files')
for f in sorted(glob.glob(p + '/AxKoth/**/*.yml', recursive=True)): print('  ' + os.path.relpath(f, p))
print('===== AxKoth schedulers.yml'); section(p + '/AxKoth/schedulers.yml', r'\S+', 40) if False else print(open(p + '/AxKoth/schedulers.yml', encoding='utf-8', errors='replace').read()[:2500] if os.path.isfile(p + '/AxKoth/schedulers.yml') else '  missing')
for f in sorted(glob.glob(p + '/AxKoth/koths/*.yml')):
    print('===== ' + os.path.relpath(f, p))
    print(open(f, encoding='utf-8', errors='replace').read()[:3000])
print('===== Nexo items: fungal / demon')
for f in sorted(glob.glob(p + '/Nexo/items/**/*.yml', recursive=True)):
    s = open(f, encoding='utf-8', errors='replace').read()
    for m in re.finditer(r'(?m)^([A-Za-z0-9_\-]+):\s*$', s):
        key = m.group(1)
        end = re.search(r'(?m)^[A-Za-z0-9_\-]+:\s*$', s[m.end():])
        block = s[m.start(): m.end() + (end.start() if end else len(s))]
        if re.search(r'fungal|demon', key + block[:400], re.I):
            print('--- ' + os.path.relpath(f, p) + ' :: ' + key); print(block[:2500])
print('===== CMI schedules (names + Enabled only)')
f = p + '/CMI/Settings/Schedules.yml'
if os.path.isfile(f):
    for l in open(f, encoding='utf-8', errors='replace'):
        if re.match(r'^\s{0,6}[A-Za-z0-9_\-]+:\s*$', l) or 'Enabled' in l: print('  ' + l.rstrip()[:100])
print('===== Kits commands (CMI kits names)')
f = p + '/CMI/Settings/Kits.yml'
if os.path.isfile(f):
    print('  ' + ', '.join(re.findall(r'(?m)^  ([A-Za-z0-9_\-]+):\s*$', open(f, encoding='utf-8', errors='replace').read()))[:600])
PY
