#!/usr/bin/env bash
# Diamond: WebsiteReminder in the same boxed style as the old StoreSale schedule (broadcast! ... \n ... ;;sound). Then: cmi reload
set -e
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$P/CMI/Settings/Schedules.yml" <<'PY'
import re, sys, shutil, os
f = sys.argv[1]; s = open(f, encoding='utf-8').read()
L = '&8&m                                                  '
msg = (f"broadcast! {L}\\n &b&l✦ &f&lFINALITYMC.ORG &b&l✦\\n\\n &a✔ &fFull server guide\\n &a✔ &fLive stats & leaderboards"
       f"\\n &a✔ &fPublic ban list\\n\\n &7finalitymc.org &8| &b&l/vote &7for free rewards\\n{L};;cmi sound entityexperienceorbpickup -all")
new = f'''WebsiteReminder:
  Enabled: true
  MinPlayers: 1
  Delay: 2700
  Repeat: true
  Feedback: false
  Commands:
  - '{msg}'
'''
m = re.search(r'(?m)^WebsiteReminder:\n(?:[ \t].*\n|\n)*', s)
s = s[:m.start()] + new + s[m.end():] if m else s.rstrip('\n') + '\n' + new
shutil.copy2(f, f + '.bak-webfix2'); st = os.stat(f); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
print('  WebsiteReminder: boxed like the old store sale message')
PY
echo "Done. In the Diamond console: cmi reload"
