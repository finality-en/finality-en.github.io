#!/usr/bin/env bash
# CMI: replace the old "Diamond SMP ... 25 July" text in the maintenance feedback/set messages (hub, SpearMace, FFA).
# Then in each console: cmi reload
set -e
python3 - <<'PY'
import os, re, shutil
V = '/var/lib/pterodactyl/volumes/'
servers = {'hub': '273057c1-36c0-4367-9a19-cbb3c3d42bb3', 'SpearMace': '9b618852-57d9-4326-b2ae-506798142a97', 'FFA': '7bf900c2-aa97-4fcf-a0a3-78d93c283de9'}
new = ("    info:\n"
       "      feedback: '&aMaintenance mode updated.'\n"
       "      set: '&aMaintenance mode updated.'\n")
for name, sid in servers.items():
    f = V + sid + '/plugins/CMI/Translations/Locale_EN.yml'
    if not os.path.exists(f): print(f'  {name}: no CMI Locale_EN.yml - skipped'); continue
    s = open(f, encoding='utf-8').read()
    m = re.search(r'(?m)^  maintenance:\n(?:    .*\n|      .*\n|        .*\n)*?    info:\n((?:      .*\n|        .*\n)*)', s)
    if not m: print(f'  {name}: maintenance messages not found'); continue
    a, b = m.start(1) - len('    info:\n'), m.end(1)
    if s[a:b] == new: print(f'  {name}: already clean'); continue
    shutil.copy2(f, f + '.bak-maint'); st = os.stat(f)
    s = s[:a] + new + s[b:]
    open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
    print(f'  {name}: old maintenance text removed')
PY
echo "Done. In the hub, SpearMace and FFA consoles: cmi reload"
