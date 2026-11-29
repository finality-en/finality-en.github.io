#!/bin/bash
# READ-ONLY: finds every file on all Finality servers that mentions two players (name or UUID).
# Usage: bash player-scan.sh <oldName> <newName>   -> writes /tmp/player-scan.txt
OLD=$1; NEW=$2; OUT=/tmp/player-scan.txt
VOLS="/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97 /var/lib/pterodactyl/volumes/eab5802e-8119-4151-82d7-209c8df36f09 $(ls -d /var/lib/pterodactyl/volumes/7bf900c2-* 2>/dev/null)"
exec > >(tee $OUT) 2>&1
echo "# scan $(date)  old=$OLD new=$NEW"
uuid_of() { for v in $VOLS; do [ -f $v/usercache.json ] && python3 -c "
import json,sys
for e in json.load(open('$v/usercache.json')):
    if e['name'].lower()=='$1'.lower(): print(e['uuid'],e['name'],e.get('expiresOn','')); break
" ; done | sort -u | head -3; }
echo "== usercache"; echo "old:"; uuid_of $OLD; echo "new:"; uuid_of $NEW
OU=$(uuid_of $OLD | head -1 | cut -d' ' -f1); NU=$(uuid_of $NEW | head -1 | cut -d' ' -f1)
echo "OLD_UUID=$OU"; echo "NEW_UUID=$NU"
pat() { local n=$1 u=$2; local p="$n"; [ -n "$u" ] && p="$p|$u|${u//-/}"; echo "$p"; }
for who in OLD NEW; do
  if [ $who = OLD ]; then N=$OLD; U=$OU; else N=$NEW; U=$NU; fi
  P=$(pat "$N" "$U")
  echo; echo "########## $who: $N $U"
  for v in $VOLS; do
    echo "== volume $v"
    echo "-- text files mentioning them (file : matching lines)"
    grep -rIciE "$P" $v --exclude-dir=logs --exclude-dir=FileBackups --exclude-dir=libs --exclude-dir=libraries --exclude-dir=cache \
      --exclude-dir=region --exclude-dir=entities --exclude-dir=poi --exclude-dir=backups --exclude-dir=old-jars \
      --exclude=*.log --exclude=*.gz --exclude=*.jar --exclude=*.bak* 2>/dev/null | grep -v ':0$' | sed "s|$v/||"
    if [ -n "$U" ]; then
      echo "-- files named after the UUID"
      find $v \( -iname "*$U*" -o -iname "*${U//-/}*" \) -not -path "*/logs/*" 2>/dev/null | sed "s|$v/||" | while read f; do echo "$f ($(stat -c%s "$v/$f") bytes)"; done
      echo "-- databases containing the UUID"
      find $v \( -name "*.db" -o -name "*.sqlite" -o -name "*.mv.db" -o -name "*.h2.db" \) -not -path "*/libs/*" 2>/dev/null | while read d; do
        c=$(grep -aciE "$U|${U//-/}" "$d" 2>/dev/null); [ "${c:-0}" -gt 0 ] && echo "$(echo $d | sed "s|$v/||") ($c hits)"; done
    fi
  done
done
echo; echo "== external databases (mysql) in configs"
for v in $VOLS; do grep -rIlE "^\s*(type|storage-method|storage|database-type|method):\s*['\"]?(mysql|mariadb)" $v/plugins --include=*.yml 2>/dev/null | sed "s|$v/||"; done
echo; echo "Done -> $OUT"
