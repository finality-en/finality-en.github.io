#!/usr/bin/env bash
# Diamond: WebsiteReminder - design 1 (clean classic: small caps title, checkmark list). Then: cmi reload
set -e
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$P/CMI/Settings/Schedules.yml" <<'PY'
import re, sys, shutil, os
f = sys.argv[1]; s = open(f, encoding='utf-8').read()
msg = r'''broadcast! &8&m                                                                 \n                  &b&l✦ &f&lꜰɪɴᴀʟɪᴛʏᴍᴄ.ᴏʀɢ &b&l✦\n                &a✔ &fFull server guide\n                &a✔ &fLive stats & leaderboards\n                &a✔ &fPublic ban list\n           &7ᴠɪꜱɪᴛ ꜰɪɴᴀʟɪᴛʏᴍᴄ.ᴏʀɢ  &8•  &b&l/ᴠᴏᴛᴇ\n&8&m                                                                 ;;cmi sound entityexperienceorbpickup -all'''
new = "WebsiteReminder:\n  Enabled: true\n  MinPlayers: 1\n  Delay: 2700\n  Repeat: true\n  Feedback: false\n  Commands:\n  - '" + msg + "'\n"
m = re.search(r'(?m)^WebsiteReminder:\n(?:[ \t].*\n|\n)*', s)
s = s[:m.start()] + new + s[m.end():] if m else s.rstrip('\n') + '\n' + new
shutil.copy2(f, f + '.bak-webfix4'); st = os.stat(f); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
print('  WebsiteReminder: design 1')
PY
echo "Done. In the Diamond console: cmi reload"
