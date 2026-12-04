#!/bin/bash
# Reset one player's data on Finality FFA only (SMP untouched). Player must be offline.
# Usage: bash ffa-reset-player.sh <uuid> <name>
# - backs up + removes vanilla playerdata / stats / advancements for that UUID in every FFA world folder
# - lists which FinalityFFA modes have stats for them -> prints the console commands to wipe those live
# - reports where else the UUID appears (PvPStats etc.) so nothing is missed
U="$1"; N="$2"; [ -z "$U" ] || [ -z "$N" ] && { echo "usage: $0 <uuid> <name>"; exit 1; }
V=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9
B=$V/old-jars/reset-$N-$(date +%Y%m%d-%H%M); mkdir -p "$B"
echo "== Vanilla player files (moved to $B)"
n=0
for f in $(find $V -maxdepth 3 \( -path "*/playerdata/$U.dat*" -o -path "*/playerdata/$U.cosarray" -o -path "*/stats/$U.json" -o -path "*/advancements/$U.json" \) 2>/dev/null); do
  d="$B/${f#$V/}"; mkdir -p "$(dirname "$d")"; mv "$f" "$d" && echo "removed ${f#$V/}" && n=$((n+1))
done
[ $n = 0 ] && echo "(none found)"
echo; echo "== FinalityFFA modes with stats for $N -> run these in the FFA CONSOLE:"
m=0
for f in $V/plugins/FinalityFFA/stats/*.yml; do
  grep -q "$U" "$f" && echo "ffa resetstats $(basename "$f" .yml) $N" && m=$((m+1))
done
[ $m = 0 ] && echo "(no FFA stats found)"
echo; echo "== Other plugin files mentioning this player (not changed, just listed)"
grep -rlis --exclude-dir=logs --exclude-dir=old-jars -e "$U" -e "$(echo $U | tr -d -)" $V/plugins 2>/dev/null | grep -v "FinalityFFA/stats/" | sed "s|$V/||" | head -40
echo; echo "== Database files in plugins (stats may be inside these)"
find $V/plugins -maxdepth 3 \( -name "*.db" -o -name "*.sqlite" -o -name "*.mv.db" \) 2>/dev/null | sed "s|$V/||"
