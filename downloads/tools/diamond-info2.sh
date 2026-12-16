#!/usr/bin/env bash
# Read-only info for Claude (chat line, castle raid, kit guide, KOTH styling, staff ranks). Prints no secrets.
V=/var/lib/pterodactyl/volumes
D=$V/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$D" "$V" <<'PY'
import os, re, sys, glob
d, V = sys.argv[1], sys.argv[2]
def show(f, n=6000):
    if os.path.isfile(f):
        s = open(f, encoding='utf-8', errors='replace').read()
        s = re.sub(r'(?im)^(\s*[\w\-]*(password|token|secret|webhook|key)[\w\-]*\s*:).*$', r'\1 <hidden>', s)
        print(s[:n])
    else: print('(missing)')
print('===== CMI Schedules.yml (enabled ones)')
f = d + '/CMI/Settings/Schedules.yml'
if os.path.isfile(f):
    L = open(f, encoding='utf-8', errors='replace').read().split('\n')
    heads = [i for i, l in enumerate(L) if re.match(r'^  [A-Za-z0-9_\-]+:\s*$', l)]
    for n_, i in enumerate(heads):
        end = heads[n_ + 1] if n_ + 1 < len(heads) else len(L)
        blk = '\n'.join(L[i:end])
        if re.search(r'Enabled:\s*true', blk): print(blk[:1500])
print('===== Castle raid: where is it?')
for p in sorted(os.listdir(d)):
    if 'castle' in p.lower() or 'raid' in p.lower(): print('  plugin folder:', p)
for p in sorted(glob.glob(d + '/*.jar')):
    if re.search('castle|raid', os.path.basename(p), re.I): print('  jar:', os.path.basename(p))
for f in glob.glob(d + '/Skript/scripts/**/*.sk', recursive=True):
    if re.search('castle', open(f, encoding='utf-8', errors='replace').read(), re.I): print('  skript:', os.path.relpath(f, d))
for f in glob.glob(d + '/*/config.yml'):
    try:
        if re.search(r'castle ?raid', open(f, encoding='utf-8', errors='replace').read(), re.I): print('  mentioned in:', os.path.relpath(f, d))
    except Exception: pass
print('===== Kit Guide: which file?')
for f in glob.glob(d + '/**/*.yml', recursive=True) + glob.glob(d + '/**/*.sk', recursive=True):
    if '.bak' in f or '/backups/' in f: continue
    try: s = open(f, encoding='utf-8', errors='replace').read()
    except Exception: continue
    if 'Kit Guide' in s or 'CMI Kits.yml' in s:
        print('--- ' + os.path.relpath(f, d))
        i = s.find('Kit Guide'); print(s[max(0, i - 600): i + 1200])
print('===== AxKoth messages.yml'); show(d + '/AxKoth/messages.yml', 7000)
print('===== AxKoth koths/koth.yml (from hologram down)')
s = open(d + '/AxKoth/koths/koth.yml', encoding='utf-8', errors='replace').read(); i = s.find('hologram:'); print(s[i:i + 5000])
print('===== AxKoth config.yml'); show(d + '/AxKoth/config.yml', 4000)
print('===== Staff ranks: LuckPerms storage per server')
for name, vid in {'SpearMace':'9b618852-57d9-4326-b2ae-506798142a97','Diamond':'71ff3aec-d103-4466-a9cd-58c06500b906','FFA':'7bf900c2-aa97-4fcf-a0a3-78d93c283de9','Hub':'273057c1-36c0-4367-9a19-cbb3c3d42bb3'}.items():
    f = f'{V}/{vid}/plugins/LuckPerms/config.yml'
    m = re.search(r'(?m)^storage-method:\s*(\S+)', open(f, encoding='utf-8', errors='replace').read()) if os.path.isfile(f) else None
    fs = f'{V}/{vid}/plugins/FinalityStore/config.yml'
    print(f'  {name}: storage={m.group(1) if m else "?"}  FinalityStore plugin={"yes" if os.path.isfile(fs) else "no"}  RankSync={"yes" if os.path.isdir(f"{V}/{vid}/plugins/FinalityRankSync") else "no"}')
PY
