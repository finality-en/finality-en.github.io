#!/usr/bin/env bash
# Read-only: shows where Diamond SMP keeps player data (files, databases, MySQL use). Changes nothing. Never prints passwords/hosts.
V=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906
python3 - "$V" <<'PY'
import os, re, sys
v = sys.argv[1]; pl = v + '/plugins'
def size(p):
    t = 0
    for d, _, fs in os.walk(p):
        for f in fs:
            try: t += os.path.getsize(os.path.join(d, f))
            except OSError: pass
    return t
def h(n):
    for u in ['B','K','M','G']:
        if n < 1024: return f'{n:.0f}{u}'
        n /= 1024
    return f'{n:.1f}T'
print('===== WORLDS')
for w in sorted(os.listdir(v)):
    p = os.path.join(v, w)
    if os.path.isfile(os.path.join(p, 'level.dat')):
        c = lambda s: len(os.listdir(os.path.join(p, s))) if os.path.isdir(os.path.join(p, s)) else 0
        print(f'  {w:28} {h(size(p)):>6}  playerdata:{c("playerdata")} stats:{c("stats")} advancements:{c("advancements")}')
print('===== PLUGINS (data files / folders / storage settings)')
dbx = ('.db', '.sqlite', '.sqlite3', '.mv.db', '.h2.db', '.json', '.dat')
userdirs = re.compile(r'^(data|userdata|users|players|playerdata|player-data|player_data|profiles|stats|storage|database|saves|balances|accounts)$', re.I)
store = re.compile(r'^\s*(storage[-_ ]?(type|method)?|database[-_ ]?(type)?|type|driver|method|use[-_]?mysql|mysql[-_]?enabled|sync)\s*:\s*[\'"]?(mysql|mariadb|sqlite|h2|yaml|yml|json|postgres\w*|mongo\w*|redis|true|false|file|local|flatfile)\b', re.I)
for name in sorted(os.listdir(pl), key=str.lower):
    p = os.path.join(pl, name)
    if not os.path.isdir(p): continue
    found = []
    for f in sorted(os.listdir(p)):
        fp = os.path.join(p, f)
        if os.path.isfile(fp) and f.lower().endswith(dbx) and os.path.getsize(fp) > 0:
            found.append(f'{f}({h(os.path.getsize(fp))})')
        elif os.path.isdir(fp) and userdirs.match(f):
            try: n = sum(len(fs) for _, _, fs in os.walk(fp))
            except OSError: n = 0
            found.append(f'{f}/[{n} files,{h(size(fp))}]')
    st = set()
    for cf in ('config.yml', 'config.yaml', 'database.yml', 'storage.yml', 'Settings/DataBaseInfo.yml', 'mysql.yml', 'settings.yml'):
        fp = os.path.join(p, cf)
        if os.path.isfile(fp):
            for l in open(fp, encoding='utf-8', errors='replace'):
                m = store.match(l)
                if m: st.add(l.strip()[:60])
    if found or st:
        print(f'  {name}: ' + ', '.join(found[:8]) + (f'  || {"; ".join(sorted(st)[:4])}' if st else ''))
PY
