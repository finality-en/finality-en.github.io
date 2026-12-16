#!/usr/bin/env bash
# FinalityFFA 1.7.0: arena regen every 5 min, /ffa join <mode>, /ffa leave, DIAMOND world ready for its map.
# Usage: sudo H=<commit> bash ffa-170.sh   then restart FFA.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9/plugins
JAR=FinalityFFA-1.7.0.jar
SHA=ef951dfe0c787ccec9dc4a1d96a650ef36da8b8173f124a1f449a584190eb36f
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
REGEN = """    regen:                   # warzone reset: /ffa regen pos1, /ffa regen pos2, then /ffa regen save
      enabled: true
      interval-minutes: 5
      warn-seconds: 10
      warn-message: '&eThe arena resets in &f{seconds}s&e.'
      done-message: '&aThe arena has been reset.'
      full-check-every: 6
"""
def block(s, name):
    m = re.search(r'(?m)^  ' + name + r':\n((?:    .*\n|\n)*)', s)
    return m
# drop the unused SWORD world
m = block(s, 'SWORD')
if m: s = s[:m.start()] + s[m.end():]; print('  removed the unused SWORD world')
m = block(s, 'FFA')
if m:
    b = m.group(1)
    if 'aliases:' not in b: b = "    aliases: [spearmace, mace]   # /ffa join spearmace\n" + b
    if 'regen:' not in b: b = b.rstrip('\n') + '\n' + REGEN
    s = s[:m.start(1)] + b + s[m.end(1):]; print('  FFA: /ffa join spearmace + 5 min regen')
if not block(s, 'DIAMOND'):
    m = block(s, 'FFA')
    d = """  DIAMOND:
    display-name: '&#4FD8EB&lDIAMOND'
    aliases: [diamond]
    give-kit: true
    clear-drops: true
    block-item-drop: true
    instant-respawn: true
    spawns: []
""" + REGEN
    s = s[:m.end()] + d + s[m.end():]; print('  added the DIAMOND world (waits for the map)')
if s != o:
    shutil.copy2(f, f + '.bak-170'); st = os.stat(f)
    open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
PY
echo
echo "Done. Restart FFA."
