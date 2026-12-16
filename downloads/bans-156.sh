#!/usr/bin/env bash
# FinalityBans 1.5.6 on every Finality server: /mute <player> opens a menu (reason cards show the time for that player's
# record, head shows their history). Helpers + mods mute with the menu only, same limits (up to 7d).
# Usage: sudo H=<commit> bash bans-156.sh
set -e
H=${H:?set H to the commit}
JAR=FinalityBans-1.5.6.jar
SHA=a13bf7d722ec95e486b15213a8149afa9408e54314b1d2ad6eb2175a6ae591fc
curl -fsSLo /tmp/$JAR "https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/$JAR"
echo "$SHA  /tmp/$JAR" | sha256sum -c
for s in SpearMace:9b618852-57d9-4326-b2ae-506798142a97 Diamond:71ff3aec-d103-4466-a9cd-58c06500b906 FFA:7bf900c2-aa97-4fcf-a0a3-78d93c283de9 Hub:273057c1-36c0-4367-9a19-cbb3c3d42bb3; do
  N=${s%%:*}; P=/var/lib/pterodactyl/volumes/${s#*:}/plugins
  OLD=$(ls "$P"/FinalityBans*.jar 2>/dev/null | head -1 || true)
  if [ -z "$OLD" ]; then echo "$N: FinalityBans not installed - skipped"; continue; fi
  B=/root/plugin-backup-$(echo $N | tr A-Z a-z)-$(date +%Y%m%d-%H%M); mkdir -p "$B"
  U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
  for f in "$P"/FinalityBans*.jar; do mv "$f" "$B/"; done
  install -m 644 -o "$U" -g "$G" /tmp/$JAR "$P/$JAR"
  C="$P/FinalityBans/config.yml"
  if [ -f "$C" ]; then
    cp -p "$C" "$B/config.yml"
    python3 - "$C" <<'PY'
import sys, re
p = sys.argv[1]; s = open(p, encoding='utf-8').read(); o = s
s = re.sub(r'(helper:\s*\{[^}]*mute-max:\s*)[^,}]+', r'\g<1>7d', s)
if 'custom-mute-level' not in s:
    s = re.sub(r'(?m)^(\s*)(unmute-others-level:.*)$', r'\1# below this level (helper, mod) staff mute with the /mute <player> menu only\n\1custom-mute-level: 3\n\1\2', s, count=1)
if s != o: open(p, 'w', encoding='utf-8').write(s)
PY
  fi
  echo "$N: FinalityBans 1.5.6 installed (old jar in $B)"
done
echo
echo "Done. Restart SpearMace, Diamond, FFA and the Hub."
