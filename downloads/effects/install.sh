#!/usr/bin/env bash
# Diamond: /effects menu (Kill Effects + Cosmetics) - FinalityUnlocks 1.0.14 (real /effects command, so NPCs can use it). Then restart Diamond.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/effects
B=/root/plugin-backup-diamond-$(date +%Y%m%d-%H%M); mkdir -p "$B"
curl -fsSLo /tmp/FinalityUnlocks-1.0.14.jar $R/FinalityUnlocks-1.0.14.jar && echo "192800ae804f829c00099fd80ad6f187a67bd3e7a1c023716020cb4bbd41da9a  /tmp/FinalityUnlocks-1.0.14.jar" | sha256sum -c
curl -fsSLo /tmp/finality_effects.yml $R/finality_effects.yml && echo "d6cdaeda4403e911a9e4c64a4c3603bd21e89c287cb4c3fde540f0f3958c38f5  /tmp/finality_effects.yml" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityUnlocks-*.jar; do [ -e "$f" ] && mv "$f" "$B/"; done
install -m 644 -o "$U" -g "$G" /tmp/FinalityUnlocks-1.0.14.jar "$P/FinalityUnlocks-1.0.14.jar" && echo "  installed FinalityUnlocks 1.0.14"
python3 - "$P" /tmp/finality_effects.yml <<'PY'
import os, re, sys, shutil
P = sys.argv[1]; MENU = sys.argv[2]
def save(f, s, tag):
    shutil.copy2(f, f + '.bak-' + tag); st = os.stat(P); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
gm = P + '/DeluxeMenus/gui_menus/finality_effects.yml'
shutil.copy2(MENU, gm); os.chown(gm, os.stat(P).st_uid, os.stat(P).st_gid)
dc = P + '/DeluxeMenus/config.yml'; s = open(dc, encoding='utf-8').read()
if 'finality_effects:' not in s:
    m = re.search(r'(?m)^gui_menus:\n((?:[ \t]+.*\n|\n)*)', s)
    s = s[:m.end()] + '  finality_effects:\n    file: finality_effects.yml\n' + s[m.end():]; save(dc, s, 'effects')
print('  DeluxeMenus: finality_effects menu installed')
uc = P + '/FinalityUnlocks/config.yml'; s = open(uc, encoding='utf-8').read()
if not re.search(r'(?m)^  effects:\s*"dm open', s):
    if re.search(r'(?m)^menu-commands:', s): s = re.sub(r'(?m)^menu-commands:\n', 'menu-commands:\n  effects: "dm open finality_effects {player}"\n', s, count=1)
    else: s = s.rstrip('\n') + '\n\nmenu-commands:\n  effects: "dm open finality_effects {player}"\n'
    save(uc, s, 'effects')
print('  Unlocks: /effects opens the menu (/ke still works on its own)')
PY
echo
echo "Done. Restart Diamond."
