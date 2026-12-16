#!/usr/bin/env bash
# FinalityUnlocks 1.0.3 for Diamond: Evil Elf + Grave Lord switched properly, and all test progress is wiped automatically at launch.
# Usage: sudo H=<commit> bash update-103.sh   then restart Diamond.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
JAR=FinalityUnlocks-1.0.3.jar
SHA=c092985d742a32118523ad1e21fb0b68ec66b969c261297185eba66ea5b81a27
B=/root/plugin-backup-diamond-$(date +%Y%m%d-%H%M)
mkdir -p "$B"
curl -fsSLo /tmp/$JAR "https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/unlocks/$JAR"
echo "$SHA  /tmp/$JAR" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityUnlocks-*.jar; do [ -e "$f" ] && mv "$f" "$B/" && echo "old $(basename "$f") -> $B"; done
install -m 644 -o "$U" -g "$G" /tmp/$JAR "$P/$JAR" && echo "installed $JAR"
C="$P/FinalityUnlocks/config.yml"
if [ -f "$C" ]; then
  cp -p "$C" "$B/config.yml"
  python3 - "$C" <<'PY'
import sys, re
p = sys.argv[1]; s = open(p, encoding='utf-8').read(); o = s
# Grave Lord: find its schedule wherever it lives
s = s.replace('path-ends-with: "grave_lord.schedule.enabled"', 'boss-schedule: grave_lord')
# Evil Elf fund goal: managed switch instead of a one-off command
m = re.search(r'(\n    evil_elf:\n(?:      .*\n)*?)      commands: \["fboss schedule on"\]\n', s)
if m:
    s = s[:m.start()] + m.group(1) + ('      config-set:\n'
        '        - {plugin: FinalityBosses, file: config.yml, boss-schedule: evil_elf, unlocked: true, locked: false}\n'
        '      after-config: ["fboss reload"]\n') + s[m.end():]
elif 'boss-schedule: evil_elf' not in s:
    print('WARNING: Evil Elf fund goal not found - send me the fund part of FinalityUnlocks/config.yml')
if s != o:
    open(p, 'w', encoding='utf-8').write(s); print('config: Evil Elf + Grave Lord now switched by Unlocks')
else:
    print('config: already up to date')
PY
  chown "$U:$G" "$C"
else
  echo "no config yet (first start creates it with the fix)"
fi
echo "Done. Restart Diamond SMP."
