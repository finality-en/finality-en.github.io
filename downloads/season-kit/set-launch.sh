#!/usr/bin/env bash
# Set the next Diamond season's launch time (UK time). Every unlock (kits, Nether, Glacier, Astral, End, Mega KOTH...)
# is an offset from launch, so they all move with it. Run with Diamond STOPPED.
#   sudo bash set-launch.sh "2027-03-20 13:00"
set -e
[ -n "$1" ] || { echo 'Usage: sudo bash set-launch.sh "YYYY-MM-DD HH:MM"'; exit 1; }
SID=71ff3aec-d103-4466-a9cd-58c06500b906
if docker ps --format '{{.Names}}' 2>/dev/null | grep -q "$SID"; then echo "Diamond is RUNNING - stop it in the panel first."; exit 1; fi
python3 - "/var/lib/pterodactyl/volumes/$SID/plugins/FinalityUnlocks/config.yml" "$1" <<'PY'
import re, sys, shutil, os, datetime
from zoneinfo import ZoneInfo
f, when = sys.argv[1], sys.argv[2]
L = datetime.datetime.strptime(when, '%Y-%m-%d %H:%M').replace(tzinfo=ZoneInfo('Europe/London'))
s = open(f, encoding='utf-8').read()
s = re.sub(r'(?m)^launch:.*$', f'launch: "{when}"', s, count=1)
s = re.sub(r'(?m)^launch-reset:.*$', 'launch-reset: true', s, count=1)
shutil.copy2(f, f + '.bak-setlaunch'); st = os.stat(f); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
print(f'  launch set to {L:%a %d %b %Y %H:%M} (UK)\n  timeline:')
for name, off in re.findall(r'(?m)^  ([a-z_]+):\n    at:\s*"(\+[^"]+)"', s):
    m = re.fullmatch(r'\+(?:(\d+)d)?(?:(\d+)h)?(?:(\d+)m)?', off)
    d = L + datetime.timedelta(days=int(m.group(1) or 0), hours=int(m.group(2) or 0), minutes=int(m.group(3) or 0))
    print(f'    {name:16} {d:%a %d %b %H:%M}')
PY
echo "Done. Start Diamond, then run the audit."
