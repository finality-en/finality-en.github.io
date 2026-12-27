#!/usr/bin/env bash
# Switches off the old 19 December "LaunchOpen" schedules on Diamond (13:00: maintenance off + whitelist off) and the hub (12:55: maintenance off).
# Finality Unlocks opens Diamond on 1 January by itself. Works while the servers run: type "cmi reload" in both consoles afterwards.
set -uo pipefail
python3 - "${VOLS:-/var/lib/pterodactyl/volumes}" <<'PY'
import os, re, shutil, sys, time, yaml
V = sys.argv[1]; D = V + '/71ff3aec-d103-4466-a9cd-58c06500b906/plugins/'; ts = time.strftime('%Y%m%d-%H%M%S')
for name, sid in (('Diamond', '71ff3aec-d103-4466-a9cd-58c06500b906'), ('Hub', '273057c1-36c0-4367-9a19-cbb3c3d42bb3')):
    f = f'{V}/{sid}/plugins/CMI/Settings/Schedules.yml'
    try: s = open(f, encoding='utf-8').read()
    except FileNotFoundError: print(f'- {name}: no schedules file'); continue
    n, c = re.subn(r'(?m)^(\s*LaunchOpen:[ \t]*\n(?:[ \t]*#.*\n)*[ \t]+Enabled:[ \t]*)(?:true|True)\b', r'\1false', s)
    if not c: print(f'- {name}: LaunchOpen is ' + ('already off' if 'LaunchOpen:' in s else 'not there')); continue
    a, b = yaml.safe_load(s), yaml.safe_load(n)
    k = (a.get('Schedules') or a); q = (b.get('Schedules') or b)
    k['LaunchOpen']['Enabled'] = False
    if a != b: print(f'❌ {name}: did not come out right, not changed'); continue
    st = os.stat(f); shutil.copy2(f, f'{f}.bak-{ts}'); open(f + '.tmp', 'w', encoding='utf-8').write(n); os.chown(f + '.tmp', st.st_uid, st.st_gid); os.chmod(f + '.tmp', st.st_mode & 0o777); os.replace(f + '.tmp', f)
    print(f'✅ {name}: old launch schedule switched off (backup {os.path.basename(f)}.bak-{ts})')
print('\nJust looking:')
d = (yaml.safe_load(open(D + 'FinalityBosses/config.yml', encoding='utf-8')) or {}).get('discord') or {}; print('  Boss Discord posts:', 'ON' if d.get('enabled') else 'OFF', '| boss message:', 'ON' if d.get('board', True) else 'OFF', '| starts', d.get('board-start'))
u = (yaml.safe_load(open(D + 'FinalityUnlocks/config.yml', encoding='utf-8')) or {}).get('discord') or {}; print('  Unlocks Discord channel:', u.get('channel-id') or 'none', '| webhook:', 'set' if u.get('webhook') else 'none')
PY
