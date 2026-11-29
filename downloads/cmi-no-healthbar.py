#!/usr/bin/env python3
"""Turns off CMI's hit health display (target name + HP bar) and floating damage numbers (-10 etc).
python3 cmi-no-healthbar.py [ffa|smp]   (default ffa). Backs up config.yml. Then: cmi reload"""
import glob, re, shutil, sys, time
V = {'ffa': '7bf900c2-aa97-4fcf-a0a3-78d93c283de9', 'smp': '9b618852-57d9-4326-b2ae-506798142a97'}[(sys.argv[1:] or ['ffa'])[0]]
files = [f for f in glob.glob(f'/var/lib/pterodactyl/volumes/{V}/plugins/CMI/**/*.yml', recursive=True) if '/Saves/' not in f and '/Translations/' not in f]
WANT = re.compile(r'(health.?bar|hp.?bar|target.?health|damage.?indicator|damage.?hologram|indicator|healthdisplay|showhealth|damagedisplay)', re.I)
changed = []
for f in files:
    lines = open(f, encoding='utf-8').read().split('\n'); orig = list(lines); path = []
    for i, l in enumerate(lines):
        m = re.match(r'^(\s*)([A-Za-z0-9_.-]+):\s*(.*)$', l)
        if not m or l.lstrip().startswith('#'): continue
        ind, key, val = len(m.group(1)), m.group(2), m.group(3).strip()
        while path and path[-1][0] >= ind: path.pop()
        path.append((ind, key))
        full = '.'.join(k for _, k in path)
        if val.lower() == 'true' and WANT.search(full) and re.search(r'(enabled?|use|show|display)$', key, re.I) or \
           (val.lower() == 'true' and WANT.search(key)):
            lines[i] = l[:l.rindex('true')] + 'false'; changed.append(f'{f.split("/plugins/")[1]}: {full}: true -> false')
    if lines != orig:
        shutil.copy2(f, f + '.bak-' + time.strftime('%Y%m%d-%H%M%S')); open(f, 'w', encoding='utf-8').write('\n'.join(lines))
print('\n'.join('✅ ' + c for c in changed) if changed else 'Nothing matched. Candidates in CMI configs:')
if not changed:
    for f in files:
        for n, l in enumerate(open(f, encoding='utf-8'), 1):
            if WANT.search(l) or re.search(r'health|damage', l, re.I) and ':' in l and not l.lstrip().startswith('#'): print(f'  {f.split("/plugins/")[1]}:{n}: {l.rstrip()[:120]}')
print("Then type: cmi reload")
