#!/usr/bin/env bash
# Diamond: WebsiteReminder - design 1, soft hex colours, bold FINALITYMC.ORG. Then: cmi reload
set -e
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$P/CMI/Settings/Schedules.yml" <<'PY'
import re, sys, shutil, os
f = sys.argv[1]; s = open(f, encoding='utf-8').read()
msg = r'''broadcast! &r{#5A6270}&m                                                                 \n&r                  {#A8E6F0}&l✦ {#A8E6F0}&lFINALITY{#C8B6FF}&lMC.ORG {#A8E6F0}&l✦\n&r                {#9EE6B8}✔ {#E8ECF2}Full server guide\n&r                {#9EE6B8}✔ {#E8ECF2}Live stats & leaderboards\n&r                {#9EE6B8}✔ {#E8ECF2}Public ban list\n&r          {#AEB6C2}ᴠɪꜱɪᴛ {#A8E6F0}&lꜰɪɴᴀʟɪᴛʏᴍᴄ.ᴏʀɢ  {#5A6270}•  {#FFD3A5}&l/ᴠᴏᴛᴇ\n&r{#5A6270}&m                                                                 ;;cmi sound entityexperienceorbpickup -all'''
new = "WebsiteReminder:\n  Enabled: true\n  MinPlayers: 1\n  Delay: 2700\n  Repeat: true\n  Feedback: false\n  Commands:\n  - '" + msg + "'\n"
m = re.search(r'(?m)^WebsiteReminder:\n(?:[ \t].*\n|\n)*', s)
s = s[:m.start()] + new + s[m.end():] if m else s.rstrip('\n') + '\n' + new
shutil.copy2(f, f + '.bak-webfix5'); st = os.stat(f); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
print('  WebsiteReminder: design 1')
PY
echo "Done. In the Diamond console: cmi reload"
