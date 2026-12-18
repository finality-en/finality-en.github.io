#!/usr/bin/env bash
# CMI: the maintenance kick screen = the Diamond SMP launch box (hub, SpearMace, FFA).
# Then in each console: cmi reload
set -e
python3 - <<'PY'
import os, re, shutil
V = '/var/lib/pterodactyl/volumes/'
servers = {'hub': '273057c1-36c0-4367-9a19-cbb3c3d42bb3', 'SpearMace': '9b618852-57d9-4326-b2ae-506798142a97', 'FFA': '7bf900c2-aa97-4fcf-a0a3-78d93c283de9'}
new = ("    info:\n"
       "      feedback: '{#5A6270}&m                                        &r\\n\\n{#7FE1FF}&l✦  DIAMOND SMP  ✦\\n{#E3E7EE}A brand new season is about to begin!\\n\\n{#FFC23D}&lSATURDAY 19 DECEMBER\\n{#E3E7EE}UK {#FFC23D}&l13:00   {#E3E7EE}EU {#FFC23D}&l14:00   {#E3E7EE}Eastern EU {#FFC23D}&l15:00\\n{#E3E7EE}US East {#FFC23D}&l08:00   {#E3E7EE}US West {#FFC23D}&l05:00\\n\\n{#9EE6B8}✔ {#E3E7EE}Fresh map  {#9EE6B8}✔ {#E3E7EE}Everyone starts equal  {#9EE6B8}✔ {#E3E7EE}No netherite or maces\\n{#9EE6B8}✔ {#E3E7EE}Season unlocks  {#9EE6B8}✔ {#E3E7EE}Bosses  {#9EE6B8}✔ {#E3E7EE}Daily KOTH  {#9EE6B8}✔ {#E3E7EE}Classes\\n\\n{#F5B8D0}Free coins for everyone online at launch!\\n{#F5B8D0}First into the Nether & End win Finality Keys\\n\\n{#5A6270}&m                                        &r\\n{#FFC23D}⌂ Website: {#7FE1FF}finalitymc.org   {#5A6270}|   {#B6C0FF}✉ Discord: {#B6C0FF}discord.gg/tmEXFTuJkz'\n"
       "      set: '{#5A6270}&m                                        &r\\n\\n{#7FE1FF}&l✦  DIAMOND SMP  ✦\\n{#E3E7EE}A brand new season is about to begin!\\n\\n{#FFC23D}&lSATURDAY 19 DECEMBER\\n{#E3E7EE}UK {#FFC23D}&l13:00   {#E3E7EE}EU {#FFC23D}&l14:00   {#E3E7EE}Eastern EU {#FFC23D}&l15:00\\n{#E3E7EE}US East {#FFC23D}&l08:00   {#E3E7EE}US West {#FFC23D}&l05:00\\n\\n{#9EE6B8}✔ {#E3E7EE}Fresh map  {#9EE6B8}✔ {#E3E7EE}Everyone starts equal  {#9EE6B8}✔ {#E3E7EE}No netherite or maces\\n{#9EE6B8}✔ {#E3E7EE}Season unlocks  {#9EE6B8}✔ {#E3E7EE}Bosses  {#9EE6B8}✔ {#E3E7EE}Daily KOTH  {#9EE6B8}✔ {#E3E7EE}Classes\\n\\n{#F5B8D0}Free coins for everyone online at launch!\\n{#F5B8D0}First into the Nether & End win Finality Keys\\n\\n{#5A6270}&m                                        &r\\n{#FFC23D}⌂ Website: {#7FE1FF}finalitymc.org   {#5A6270}|   {#B6C0FF}✉ Discord: {#B6C0FF}discord.gg/tmEXFTuJkz'\n")
for name, sid in servers.items():
    f = V + sid + '/plugins/CMI/Translations/Locale_EN.yml'
    if not os.path.exists(f): print(f'  {name}: no CMI Locale_EN.yml - skipped'); continue
    s = open(f, encoding='utf-8').read()
    m = re.search(r'(?m)^  maintenance:\n(?:    .*\n|      .*\n|        .*\n)*?    info:\n((?:      .*\n|        .*\n)*)', s)
    if not m: print(f'  {name}: maintenance messages not found'); continue
    a, b = m.start(1) - len('    info:\n'), m.end(1)
    if s[a:b] == new: print(f'  {name}: already clean'); continue
    shutil.copy2(f, f + '.bak-maint4'); st = os.stat(f)
    s = s[:a] + new + s[b:]
    open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
    print(f'  {name}: launch box set as the maintenance message')
PY
echo "Done. In the hub, SpearMace and FFA consoles: cmi reload"
