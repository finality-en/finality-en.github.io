#!/usr/bin/env bash
# Adds a one-off CMI schedule "LaunchOpen" to the hub, SpearMace and FFA: at 13:00 (server clock, UTC = UK in winter)
# it runs "cmi maintenance false", so the network opens by itself when Diamond SMP launches.
# Usage: sudo bash launch-maintenance.sh   then in each of those consoles: cmi reload
set -e
python3 - <<'PY'
import os, re, shutil
V = '/var/lib/pterodactyl/volumes/'
servers = {'hub': '273057c1-36c0-4367-9a19-cbb3c3d42bb3', 'SpearMace': '9b618852-57d9-4326-b2ae-506798142a97', 'FFA': '7bf900c2-aa97-4fcf-a0a3-78d93c283de9'}
block = '''LaunchOpen:
  Enabled: true
  Repeat: false
  PerformOn:
    Daily:
      Hour: 13
      Minute: 0
  Feedback: false
  Commands:
  - cmi maintenance false
'''
for name, sid in servers.items():
    cmi = V + sid + '/plugins/CMI'
    if not os.path.isdir(cmi): print(f'  {name}: no CMI - skipped'); continue
    os.makedirs(cmi + '/Settings', exist_ok=True)
    f = cmi + '/Settings/Schedules.yml'
    s = open(f, encoding='utf-8').read() if os.path.exists(f) else ''
    if re.search(r'(?m)^LaunchOpen:', s): print(f'  {name}: LaunchOpen already there'); continue
    if s: shutil.copy2(f, f + '.bak-launchopen')
    s = (s.rstrip('\n') + '\n' if s.strip() else '') + block
    open(f, 'w', encoding='utf-8').write(s)
    st = os.stat(cmi); os.chown(f, st.st_uid, st.st_gid)
    print(f'  {name}: maintenance switches off at 13:00')
PY
echo "Done. In the hub, SpearMace and FFA consoles: cmi reload"
