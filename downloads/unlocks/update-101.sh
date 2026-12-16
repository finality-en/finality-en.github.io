#!/usr/bin/env bash
# FinalityUnlocks 1.0.1 for Diamond: also blocks kit preview / any kit menu while kits are locked.
# Usage: sudo H=<commit> bash update-101.sh   then restart Diamond.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
JAR=FinalityUnlocks-1.0.1.jar
SHA=1b810537941e515f15705a90afaaa07d828e14ce815b00fe9b59bcbb5f1ccc43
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
import sys,re
p=sys.argv[1]; s=open(p).read()
new_cmds='    commands: [kits, kit, kitpreview, ckit, ckits, ckitpreview, "cmi kit", "cmi kits", "cmi kitpreview"]\n    menu-titles: ["kit"]     # any menu with "kit" in its title is blocked too\n'
m=re.search(r'(  kits:\n    type: commands\n)    commands: \[[^\n]*\]\n(    menu-titles:[^\n]*\n)?', s)
if not m: print("WARNING: kits lock not found in config.yml - add menu-titles by hand"); sys.exit(0)
s=s[:m.start()]+m.group(1)+new_cmds+s[m.end():]
open(p,'w').write(s); print("config: kits lock now also blocks kit preview + kit menus")
PY
  chown "$U:$G" "$C"
else
  echo "no config yet (first start will create it with the fix included)"
fi
echo "Done. Restart Diamond SMP."
