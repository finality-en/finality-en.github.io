#!/usr/bin/env bash
# One-off CMI schedule "LaunchOpen" per server (server clock = UTC = UK in winter), no announcements:
#   hub 12:55 maintenance off | Diamond 13:00 maintenance off + whitelist off | FFA 13:15 | SpearMace 17:00
# Usage: sudo bash launch-maintenance.sh   then in the hub, Diamond, FFA and SpearMace consoles: cmi reload
set -e
python3 - <<'PY'
import os, re, shutil
V = '/var/lib/pterodactyl/volumes/'
plan = [  # name, volume, hour, minute, commands
    ('hub',       '273057c1-36c0-4367-9a19-cbb3c3d42bb3', 12, 55, ['cmi maintenance false']),
    ('Diamond',   '71ff3aec-d103-4466-a9cd-58c06500b906', 13, 0,  ['cmi maintenance false', 'whitelist off']),
    ('FFA',       '7bf900c2-aa97-4fcf-a0a3-78d93c283de9', 13, 15, ['cmi maintenance false']),
    ('SpearMace', '9b618852-57d9-4326-b2ae-506798142a97', 17, 0,  ['cmi maintenance false']),
]
for name, sid, h, mi, cmds in plan:
    cmi = V + sid + '/plugins/CMI'
    if not os.path.isdir(cmi): print(f'  {name}: no CMI - skipped'); continue
    os.makedirs(cmi + '/Settings', exist_ok=True)
    f = cmi + '/Settings/Schedules.yml'
    s = open(f, encoding='utf-8').read() if os.path.exists(f) else ''
    block = ('LaunchOpen:\n  Enabled: true\n  Repeat: false\n  PerformOn:\n    Daily:\n'
             f'      Hour: {h}\n      Minute: {mi}\n  Feedback: false\n  Commands:\n' + ''.join(f'  - {c}\n' for c in cmds))
    if s: shutil.copy2(f, f + '.bak-launchopen2')
    m = re.search(r'(?m)^LaunchOpen:\n(?:[ \t].*\n|\n)*', s)
    s = s[:m.start()] + block + s[m.end():] if m else (s.rstrip('\n') + '\n' if s.strip() else '') + block
    open(f, 'w', encoding='utf-8').write(s); st = os.stat(cmi); os.chown(f, st.st_uid, st.st_gid)
    print(f'  {name}: {h:02d}:{mi:02d} -> ' + ', '.join(cmds))
PY
echo "Done. cmi reload in the hub, Diamond, FFA and SpearMace consoles."
