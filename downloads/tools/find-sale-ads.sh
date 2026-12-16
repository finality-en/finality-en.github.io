#!/usr/bin/env bash
# Read-only: find every plugin file on every Finality server that mentions a sale / discount. Changes nothing.
python3 - <<'PY'
import os, re
servers = {'SpearMace':'9b618852-57d9-4326-b2ae-506798142a97','Diamond':'71ff3aec-d103-4466-a9cd-58c06500b906',
           'FFA':'7bf900c2-aa97-4fcf-a0a3-78d93c283de9','Hub':'273057c1-36c0-4367-9a19-cbb3c3d42bb3','Velocity':'eab5802e-8119-4151-82d7-209c8df36f09'}
pat = re.compile(r'\bsales?\b|discount|\d+\s?%\s?off|coupon|promo|black friday|cyber monday', re.I)
exts = ('.yml', '.yaml', '.sk', '.json', '.txt', '.conf', '.toml', '.properties')
for name, vid in servers.items():
    root = f'/var/lib/pterodactyl/volumes/{vid}/plugins'
    print(f'===== {name}')
    hits = 0
    for d, dirs, files in os.walk(root):
        dirs[:] = [x for x in dirs if x.lower() not in ('logs', 'cache', 'libs', 'libraries', 'backups')]
        for fn in files:
            if '.bak' in fn or not fn.lower().endswith(exts): continue
            p = os.path.join(d, fn)
            try:
                if os.path.getsize(p) > 3_000_000: continue
                ls = open(p, encoding='utf-8', errors='replace').read().split('\n')
            except Exception: continue
            shown = 0
            for i, l in enumerate(ls, 1):
                if pat.search(l):
                    if shown == 0: print('  ' + os.path.relpath(p, root))
                    if shown < 6: print(f'    {i}: {l.strip()[:150]}')
                    shown += 1; hits += 1
            if shown > 6: print(f'    ... +{shown-6} more')
    if not hits: print('  nothing')
PY
