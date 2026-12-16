#!/usr/bin/env bash
# Repairs CMI Schedules.yml on SpearMace, Diamond and the Hub. An earlier fix (master-fix-2) misread CMI's layout and
# cut out the wrong lines (WarzoneRegeneration went missing). This restores the copy saved just before that fix,
# then removes ONLY the StoreSale / CastleRaid / sale schedules properly. Diamond's warzone regen stays OFF until launch.
# Usage: sudo bash cmi-schedules-repair.sh        (dry run: shows what it would do)
#        sudo GO=1 bash cmi-schedules-repair.sh   (do it)  then restart the servers or type 'cmi reload'
GO="$GO" python3 - <<'PY'
import os, re, shutil, time
V = '/var/lib/pterodactyl/volumes/'
SERVERS = {'SpearMace':'9b618852-57d9-4326-b2ae-506798142a97','Diamond':'71ff3aec-d103-4466-a9cd-58c06500b906','Hub':'273057c1-36c0-4367-9a19-cbb3c3d42bb3'}
GO = os.environ.get('GO') == '1'
def blocks(L):
    out = []
    for i, l in enumerate(L):
        m = re.match(r'^(\s*)([A-Za-z0-9_\-]+):\s*$', l)
        if not m: continue
        ind = len(m.group(1)); j = i + 1
        while j < len(L) and (not L[j].strip() or L[j].lstrip().startswith('#')): j += 1
        if j >= len(L) or not re.match(r'^' + ' ' * (ind + 2) + r'Enabled:', L[j]): continue
        end = i + 1
        while end < len(L):
            s = L[end]
            if s.strip() and not s.lstrip().startswith('#') and len(s) - len(s.lstrip()) <= ind: break
            end += 1
        out.append((m.group(2), i, end, ind))
    return out
def enabled(L, b):
    n, a, e, ind = b
    for j in range(a, e):
        m = re.match(r'^' + ' ' * (ind + 2) + r'Enabled:\s*(\S+)', L[j])
        if m: return m.group(1)
bad = re.compile(r'\bsales?\b|discount|\d+\s?%\s?off|bundle|coupon|promo|last day|castle ?raid', re.I)
for name, vid in SERVERS.items():
    f = V + vid + '/plugins/CMI/Settings/Schedules.yml'
    src = f + '.bak-fix2'
    print(f'===== {name}')
    if not os.path.isfile(f): print('  no Schedules.yml'); continue
    cur = open(f, encoding='utf-8').read().split('\n')
    print('  now:      ' + ', '.join(f'{b[0]}={enabled(cur, b)}' for b in blocks(cur)))
    if not os.path.isfile(src): print('  no .bak-fix2 copy - fix-2 never changed this file, leaving it'); continue
    L = open(src, encoding='utf-8').read().split('\n')
    print('  original: ' + ', '.join(f'{b[0]}={enabled(L, b)}' for b in blocks(L)))
    gone = []
    for b in reversed(blocks(L)):
        if b[0] in ('StoreSale', 'CastleRaid') or bad.search('\n'.join(L[b[1]:b[2]])): del L[b[1]:b[2]]; gone.append(b[0])
    if name == 'Diamond':
        for b in blocks(L):
            if b[0] == 'WarzoneRegeneration':
                for j in range(b[1], b[2]):
                    if re.match(r'^' + ' ' * (b[3] + 2) + r'Enabled:', L[j]): L[j] = ' ' * (b[3] + 2) + 'Enabled: false'
    print('  repaired: ' + ', '.join(f'{b[0]}={enabled(L, b)}' for b in blocks(L)) + '   (removed: ' + (', '.join(reversed(gone)) or 'none') + ')')
    try:
        import yaml; yaml.safe_load('\n'.join(L)); print('  yaml check: OK')
    except ImportError: pass
    except Exception as e: print('  yaml check FAILED - not writing:', str(e)[:200]); continue
    if GO:
        shutil.copy2(f, f + '.bak-repair-' + time.strftime('%H%M')); st = os.stat(f)
        open(f, 'w', encoding='utf-8').write('\n'.join(L)); os.chown(f, st.st_uid, st.st_gid); print('  WRITTEN')
if not GO: print('\nDRY RUN - nothing changed. Run again with GO=1 to apply.')
else: print("\nDone. Type 'cmi reload' on SpearMace, Diamond and the Hub (or restart them).")
PY
