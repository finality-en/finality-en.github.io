#!/usr/bin/env bash
# Diamond: WebsiteReminder without the [Broadcast] prefix - a clean boxed message (cmi rawmsg). Then: cmi reload
set -e
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$P/CMI/Settings/Schedules.yml" <<'PY'
import re, sys, shutil, os
f = sys.argv[1]; s = open(f, encoding='utf-8').read()
L = '&8&m-----------------------------------------------------'
new = f'''WebsiteReminder:
  Enabled: true
  MinPlayers: 1
  Delay: 2700
  Repeat: true
  Feedback: false
  Commands:
  - "cmi rawmsg all {L}"
  - "cmi rawmsg all &b&lFINALITYMC.ORG"
  - "cmi rawmsg all &7Guide, live stats, leaderboards and the ban list."
  - "cmi rawmsg all &7Free rewards every day with &f/vote&7."
  - "cmi rawmsg all {L}"
'''
m = re.search(r'(?m)^WebsiteReminder:\n(?:[ \t].*\n|\n)*', s)
s = s[:m.start()] + new + s[m.end():] if m else s.rstrip('\n') + '\n' + new
shutil.copy2(f, f + '.bak-webfix'); st = os.stat(f); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
print('  WebsiteReminder: clean boxed message, no prefix')
PY
echo "Done. In the Diamond console: cmi reload   (test it now: cmi schedule WebsiteReminder)"
