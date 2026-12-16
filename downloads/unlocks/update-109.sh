#!/usr/bin/env bash
# FinalityUnlocks 1.0.9 (Diamond): launch countdown boss bar shows the whole time until launch, players joining
# within 10 min of an unlock still get its reward, warzone regen is switched on at launch by editing CMI's file directly.
# Usage: sudo H=<commit> bash update-109.sh   then restart Diamond. Warzone regen stays OFF until 13:00 Saturday.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
JAR=FinalityUnlocks-1.0.9.jar
SHA=7159da903e81669b80c7741ab488ebfa1d6d4416c87dc2ad9dd1fe62c193033a
B=/root/plugin-backup-diamond-$(date +%Y%m%d-%H%M); mkdir -p "$B"
curl -fsSLo /tmp/$JAR "https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/unlocks/$JAR"
echo "$SHA  /tmp/$JAR" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityUnlocks-*.jar; do [ -e "$f" ] && mv "$f" "$B/"; done
install -m 644 -o "$U" -g "$G" /tmp/$JAR "$P/$JAR" && echo "installed $JAR"
C="$P/FinalityUnlocks/config.yml"
cp -p "$C" "$B/config.yml"
python3 - "$C" <<'PY'
import sys, re
p = sys.argv[1]; s = open(p, encoding='utf-8').read(); o = s
s = s.replace('path-ends-with: "WarzoneRegeneration.Enabled"', 'cmi-schedule: WarzoneRegeneration')
if 'cmi-schedule: WarzoneRegeneration' not in s:
    m = re.search(r'(\n  launch:\n(?:    .*\n)*?    commands: \[[^\n]*\][^\n]*\n)', s)
    if m: s = s[:m.end()] + '    config-set:\n      - {plugin: CMI, file: Settings/Schedules.yml, cmi-schedule: WarzoneRegeneration, unlocked: true, locked: false}\n    after-config: ["cmi reload"]\n' + s[m.end():]
if s != o: open(p, 'w', encoding='utf-8').write(s); print('config: warzone regen switches ON at launch (13:00 Sat), OFF until then')
else: print('config: already set')
print('launch commands:', re.search(r'\n  launch:\n(?:    .*\n)*?    commands: (\[[^\n]*\])', s).group(1))
PY
chown "$U:$G" "$C"
echo "Done. Restart Diamond."
