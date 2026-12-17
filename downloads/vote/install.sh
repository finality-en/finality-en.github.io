#!/usr/bin/env bash
# Diamond vote menu: /vote opens a menu (3 sites with next-vote timers, your stats, rewards, website). FinalityUnlocks 1.0.12.
# Run AFTER the RTP installer. Then restart Diamond.
set -e
H=${H:?set H to the commit}
V=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906; P=$V/plugins
R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/vote
B=/root/plugin-backup-diamond-$(date +%Y%m%d-%H%M); mkdir -p "$B"
curl -fsSLo /tmp/FinalityUnlocks-1.0.12.jar $R/FinalityUnlocks-1.0.12.jar && echo "01cc58718d43207b6385a0b2dc23c1457e68518f938b7279660467000983067d  /tmp/FinalityUnlocks-1.0.12.jar" | sha256sum -c
curl -fsSLo /tmp/finality_vote.yml $R/finality_vote.yml && echo "4503f06d003ff9d5f1f5efbcebb6acc4c96d3638beefbb0c4dd89844036f0b9b  /tmp/finality_vote.yml" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityUnlocks-*.jar; do [ -e "$f" ] && mv "$f" "$B/"; done
install -m 644 -o "$U" -g "$G" /tmp/FinalityUnlocks-1.0.12.jar "$P/FinalityUnlocks-1.0.12.jar" && echo "  installed FinalityUnlocks 1.0.12"
python3 - "$V" /tmp/finality_vote.yml <<'PY'
import os, re, sys, shutil
V = sys.argv[1]; MENU = sys.argv[2]; P = V + '/plugins'
def save(f, s, tag):
    if os.path.exists(f): shutil.copy2(f, f + '.bak-' + tag)
    st = os.stat(P); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
gm = P + '/DeluxeMenus/gui_menus/finality_vote.yml'
shutil.copy2(MENU, gm); os.chown(gm, os.stat(P).st_uid, os.stat(P).st_gid)
dc = P + '/DeluxeMenus/config.yml'; s = open(dc, encoding='utf-8').read()
if 'finality_vote:' not in s:
    m = re.search(r'(?m)^gui_menus:\n((?:[ \t]+.*\n|\n)*)', s)
    ins = '  finality_vote:\n    file: finality_vote.yml\n'
    s = s[:m.end()] + ins + s[m.end():] if m else s.rstrip('\n') + '\ngui_menus:\n' + ins
    save(dc, s, 'vote')
print('  DeluxeMenus: finality_vote menu installed')
uc = P + '/FinalityUnlocks/config.yml'; s = open(uc, encoding='utf-8').read()
if 'menu-commands:' not in s:
    s = s.rstrip('\n') + '''

# A bare command (nothing after it) opens a menu instead. /votemenu opens the vote one (for NPCs).
menu-commands:
  vote: "dm open finality_vote {player}"
'''
    save(uc, s, 'vote')
print('  Unlocks: /vote opens the menu (/vote top etc. still go to VotingPlugin)')
# ---- read-only: show what the next step (website in TAB + CMI chat schedule) needs
print('\n== for the next step (read only) ==')
for f in ('TAB/config.yml', 'TAB/header-footer.yml'):
    p = P + '/' + f
    if not os.path.exists(p): continue
    t = open(p, encoding='utf-8').read().split('\n')
    for i, l in enumerate(t):
        if re.match(r'^\s*(header-footer|footer|header):', l):
            print(f'  {f}:{i+1}: ' + ' | '.join(x.rstrip() for x in t[i:i+8]))
            break
sch = P + '/CMI/Settings/Schedules.yml'
t = open(sch, encoding='utf-8').read().split('\n')
for i, l in enumerate(t):
    if l.startswith('VoteReminder:'):
        print('  Schedules.yml VoteReminder:'); print('\n'.join('    ' + x for x in t[i:i+22])); break
PY
echo
echo "Done. Restart Diamond."
