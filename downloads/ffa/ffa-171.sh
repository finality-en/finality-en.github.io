#!/usr/bin/env bash
# FinalityFFA 1.7.1: modes SpearMace (FFA world, never resets), Diamond + Sword (share the DIAMOND arena, resets every 5 min), /ffa join, /ffa leave, /ffa presetkit.
# Usage: sudo H=<commit> bash ffa-171.sh   then restart FFA.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9/plugins
JAR=FinalityFFA-1.7.1.jar
SHA=28ead5f2c3c9aea43fb7ce2766d53a48beb4658eb88d7f6b432314013e48bbad
B=/root/plugin-backup-ffa-$(date +%Y%m%d-%H%M); mkdir -p "$B"
curl -fsSLo /tmp/$JAR "https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/ffa/$JAR"
echo "$SHA  /tmp/$JAR" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityFFA-*.jar; do [ -e "$f" ] && mv "$f" "$B/"; done
cp "$P/FinalityFFA/config.yml" "$B/config.yml"
install -m 644 -o "$U" -g "$G" /tmp/$JAR "$P/$JAR" && echo "installed $JAR (old jar + config in $B)"
python3 - "$P/FinalityFFA/config.yml" <<'PY'
import re, sys, shutil, os
f = sys.argv[1]; s = open(f, encoding='utf-8').read(); o = s
def block(s, name): return re.search(r'(?m)^  ' + name + r':\n((?:    .*\n|\n)*)', s)
def wend(s):  # end of the worlds: section
    m = re.search(r'(?m)^worlds:\n((?:  .*\n|    .*\n|\n)*)', s); return m.end() if m else None
s = re.sub(r"(?m)^    regen:[^\n]*\n(?:      [^\n]*\n)+", "", s)
BASE = "    give-kit: true\n    clear-drops: true\n    block-item-drop: true\n    instant-respawn: true\n    spawns: []\n"
m = block(s, 'FFA')
if m and 'aliases:' not in m.group(1):
    s = s[:m.start(1)] + "    aliases: [spearmace, mace]   # /ffa join spearmace\n" + s[m.start(1):]
for name, disp, alias in (('DIAMOND', "'&#4FD8EB&lDIAMOND'", 'diamond'), ('SWORD', "'&#5FE2C5&lSWORD'", 'sword')):
    m = block(s, name)
    if not m:
        e = wend(s).__index__()
        blk = f"  {name}:\n    display-name: {disp}\n    world: DIAMOND\n    aliases: [{alias}]\n" + BASE
        s = s[:e].rstrip('\n') + '\n' + blk + '\n' + s[e:].lstrip('\n') if False else s[:e] + blk + s[e:]
        print(f'  added {name} (plays in the DIAMOND arena)')
    else:
        b = m.group(1)
        b = re.sub(r'(?m)^    world:.*\n', '', b)
        b = re.sub(r'(?m)^    aliases:.*\n', '', b)
        b = re.sub(r'(?m)^    spawns:.*\n(?:    - .*\n)*', '    spawns: []\n', b) if name == 'SWORD' else b
        b = f"    world: DIAMOND\n    aliases: [{alias}]\n" + b
        s = s[:m.start(1)] + b + s[m.end(1):]
        print(f'  {name} now plays in the DIAMOND arena')
if not re.search(r'(?m)^arenas:', s):
    s = s.rstrip('\n') + """

# Arena reset per arena world: /ffa regen pos1, /ffa regen pos2, then /ffa regen save in that world.
arenas:
  DIAMOND:
    enabled: true
    interval-minutes: 5
    warn-seconds: 10
    warn-message: '&eThe arena resets in &f{seconds}s&e.'
    done-message: '&aThe arena has been reset.'
    full-check-every: 6
"""
    print('  DIAMOND arena resets every 5 min (SpearMace never resets)')
if s != o:
    shutil.copy2(f, f + '.bak-171'); st = os.stat(f)
    open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
PY
echo
echo "Done. Restart FFA."
