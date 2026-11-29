#!/bin/bash
# READ-ONLY: lists every file on the SMP/FFA that holds per-player data, so the season reset can be built
# exactly for this server. Output: /tmp/season-inventory.txt
S=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97
F=$(ls -d /var/lib/pterodactyl/volumes/7bf900c2-* 2>/dev/null | head -1)
OUT=/tmp/season-inventory.txt; exec > >(tee $OUT) 2>&1
U='[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}'
for v in $S $F; do
  echo "################ $v"; du -sh $v 2>/dev/null; echo "-- worlds"; for l in $v/*/level.dat; do w=$(dirname $l); echo "  $(basename $w) $(du -sh $w | cut -f1) players=$(ls $w/playerdata 2>/dev/null | wc -l)"; done
  echo "-- plugin files containing player UUIDs (file | uuids | size | modified)"
  find $v/plugins -type f \( -name '*.yml' -o -name '*.yaml' -o -name '*.json' -o -name '*.txt' -o -name '*.csv' -o -name '*.db' -o -name '*.sqlite' -o -name '*.mv.db' -o -name '*.dat' -o -name '*.properties' \) \
    -not -path '*/libs/*' -not -path '*/FileBackups/*' -not -path '*/backups/*' -not -path '*/logs/*' -not -name '*.bak*' -size -400M 2>/dev/null | while read f; do
    n=$(grep -aoE "$U" "$f" 2>/dev/null | sort -u | wc -l)
    [ "$n" -gt 2 ] && printf '  %-90s %6s %8s %s\n' "${f#$v/}" "$n" "$(du -h "$f" | cut -f1)" "$(date -r "$f" +%F)"
  done | sort
  echo "-- folders named by UUID"
  find $v/plugins -type f 2>/dev/null | grep -E "/$U\.[a-z]+$" | sed -E "s|/$U\.[a-z]+$||" | sort | uniq -c | sed "s|$v/||"
  echo "-- root json"; ls -la $v/*.json 2>/dev/null | awk '{print "  "$5" "$9}'
done
echo "################ LuckPerms"; grep -n -E "^storage-method" $S/plugins/LuckPerms/config.yml; ls $S/plugins/LuckPerms/libs | grep -i h2
echo "################ Java"; which java || echo "no java on host"; docker inspect -f '{{.Config.Image}}' $(basename $S) 2>/dev/null
echo "################ Skript vars"; wc -l $S/plugins/Skript/variables.csv 2>/dev/null; grep -oE '^[^,:]+' $S/plugins/Skript/variables.csv 2>/dev/null | sort | uniq -c | sort -rn | head -25
echo "Done -> $OUT"
