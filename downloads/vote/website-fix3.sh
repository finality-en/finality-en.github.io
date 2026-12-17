#!/usr/bin/env bash
# Diamond: WebsiteReminder as a clean centred box (broadcast!, same style as the old StoreSale). Then: cmi reload
set -e
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$P/CMI/Settings/Schedules.yml" <<'PY'
import re, sys, shutil, os
f = sys.argv[1]; s = open(f, encoding='utf-8').read()
msg = r'''broadcast! &8&m                                                                 \n                  &b&l✦ &f&lFINALITYMC.ORG &b&l✦\n\n      &7Guide &8• &7Live Stats &8• &7Leaderboards &8• &7Bans\n\n           &7Free rewards every day: &b&l/vote\n&8&m                                                                 ;;cmi sound entityexperienceorbpickup -all'''
new = "WebsiteReminder:\n  Enabled: true\n  MinPlayers: 1\n  Delay: 2700\n  Repeat: true\n  Feedback: false\n  Commands:\n  - '" + msg + "'\n"
m = re.search(r'(?m)^WebsiteReminder:\n(?:[ \t].*\n|\n)*', s)
s = s[:m.start()] + new + s[m.end():] if m else s.rstrip('\n') + '\n' + new
shutil.copy2(f, f + '.bak-webfix3'); st = os.stat(f); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
print('  WebsiteReminder: centred box')
PY
echo "Done. In the Diamond console: cmi reload"
