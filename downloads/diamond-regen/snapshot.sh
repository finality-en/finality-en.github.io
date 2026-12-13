#!/bin/bash
# Diamond: make a WorldEdit snapshot ("clean") of the warzone from a Pterodactyl backup.
#   snapshot.sh            -> lists the Diamond backups (newest first)
#   snapshot.sh <number>   -> uses that backup: extracts world/region r.-1.-1 r.0.-1 r.-1.0 r.0.0 into FAWE snapshots/clean
D=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906; BK=/var/lib/pterodactyl/backups
mapfile -t ALL < <(ls -t $BK/*.tar.gz 2>/dev/null)
[ ${#ALL[@]} -eq 0 ] && { echo "❌ no backups in $BK"; exit 1; }
if [ -z "$1" ]; then
  echo "Diamond backups (checking which archive is Diamond - takes a moment):"; n=0
  for f in "${ALL[@]}"; do
    tar -tzf "$f" 2>/dev/null | grep -qm1 'finality-classes-diamond' || continue
    n=$((n+1)); echo "  [$n] $(date -r "$f" '+%a %d %b %H:%M') $(du -h "$f" | cut -f1)  $(basename $f)"
  done
  [ $n -eq 0 ] && echo "  none found"; echo "➡ Run again with the number of a backup from BEFORE the warzone got messed up."; exit 0
fi
n=0; PICK=
for f in "${ALL[@]}"; do tar -tzf "$f" 2>/dev/null | grep -qm1 'finality-classes-diamond' || continue; n=$((n+1)); [ $n = "$1" ] && PICK=$f && break; done
[ -z "$PICK" ] && { echo "❌ no backup number $1"; exit 1; }
S=$D/plugins/FastAsyncWorldEdit/snapshots/clean/world/region; rm -rf $D/plugins/FastAsyncWorldEdit/snapshots/clean; mkdir -p $S
PFX=$(tar -tzf "$PICK" | grep -m1 'world/region/r\.0\.0\.mca' | sed 's|world/region/r\.0\.0\.mca||')
tar -xzf "$PICK" -C $S --strip-components=$(echo "${PFX}world/region/" | tr -cd '/' | wc -c) "${PFX}world/region/r.-1.-1.mca" "${PFX}world/region/r.0.-1.mca" "${PFX}world/region/r.-1.0.mca" "${PFX}world/region/r.0.0.mca" 2>/dev/null
ls $S/*.mca >/dev/null 2>&1 || { echo "❌ couldn't find the warzone region files in that backup"; exit 1; }
C=$D/plugins/FastAsyncWorldEdit/worldedit-config.yml; cp -p $C $C.bak-snap
python3 - $C <<'PY'
import sys,re
f=sys.argv[1]; s=open(f).read()
s=re.sub(r'(?m)^(snapshots:\s*\n(?:\s+#.*\n)*\s+directory:).*$', r'\1 snapshots', s, count=1)
open(f,'w').write(s)
PY
chown -R --reference=$D/plugins $D/plugins/FastAsyncWorldEdit/snapshots
echo "✅ snapshot 'clean' from $(date -r "$PICK" '+%a %d %b %H:%M'): $(ls $S | tr '\n' ' ')"
echo "   worldedit snapshots dir: $(grep -A3 '^snapshots:' $C | grep -o 'directory:.*')"
echo "➡ Diamond console: we reload   then in game:  //pos1 -200,10,-201  //pos2 200,155,199  //snap use clean  //restore"
