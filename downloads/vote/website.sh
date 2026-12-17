#!/usr/bin/env bash
# Diamond: website line in the TAB footer + a CMI chat reminder every 45 min. Then: tab reload, cmi reload.
set -e
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$P" <<'PY'
import os, re, sys, shutil
P = sys.argv[1]
def save(f, s, tag):
    shutil.copy2(f, f + '.bak-' + tag); st = os.stat(f); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
# ---- TAB: website line at the bottom of every footer
f = P + '/TAB/config.yml'; L = open(f, encoding='utf-8').read().split('\n'); out = []; i = 0; added = 0
while i < len(L):
    l = L[i]; out.append(l)
    m = re.match(r'^(\s*)footer:\s*$', l)
    if m:
        ind = len(m.group(1)); j = i + 1; items = []
        while j < len(L) and re.match(r'^\s*- ', L[j]) and len(L[j]) - len(L[j].lstrip()) >= ind: items.append(L[j]); j += 1
        out += items
        if items and not any('finalitymc.org' in x for x in items):
            pre = items[-1][:len(items[-1]) - len(items[-1].lstrip())]
            out += [pre + "- ''", pre + "- '&7Website: &b&lfinalitymc.org &8| &7Vote: &f/vote'"]; added += 1
        i = j; continue
    i += 1
if added: save(f, '\n'.join(out), 'web')
print(f'  TAB: website added to {added} footer(s)' if added else '  TAB: website already in the footers')
# ---- CMI: website chat reminder every 45 min (VoteReminder is every 30, so they don't clash)
f = P + '/CMI/Settings/Schedules.yml'; s = open(f, encoding='utf-8').read()
if not re.search(r'(?m)^WebsiteReminder:', s):
    s = s.rstrip('\n') + '''
WebsiteReminder:
  Enabled: true
  MinPlayers: 1
  Delay: 2700
  Repeat: true
  Feedback: false
  Commands:
  - "cmi broadcast &8&m                                        "
  - cmi broadcast &b&lFINALITYMC.ORG &8» &7Guide, live stats, leaderboards and the ban list.
  - cmi broadcast &7Visit &bfinalitymc.org &7- and &f/vote &7for free rewards!
  - "cmi broadcast &8&m                                        "
'''
    save(f, s, 'web'); print('  CMI: WebsiteReminder chat message every 45 min')
else: print('  CMI: WebsiteReminder already there')
PY
echo
echo "Done. In the Diamond console: tab reload  then  cmi reload"
