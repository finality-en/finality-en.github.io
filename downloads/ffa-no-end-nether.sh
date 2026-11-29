#!/bin/bash
# FFA: copy the SMP's DisableEnd plugin over + turn the End and Nether off for good. Restart the FFA after.
S=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9
OWN=$(stat -c %U:%G $F/plugins); TS=$(date +%Y%m%d-%H%M%S)
J=$(ls $S/plugins/*.jar | grep -i -E "disable.?end|no.?end|end.?disable" | head -1)
if [ -n "$J" ]; then
  cp "$J" $F/plugins/ && chown $OWN "$F/plugins/$(basename "$J")" && echo "✅ copied $(basename "$J") to the FFA"
  D=$S/plugins/$(unzip -p "$J" plugin.yml 2>/dev/null | sed -n 's/^name: *//p' | tr -d "\"'\r")
  if [ -d "$D" ] && [ ! -d "$F/plugins/$(basename "$D")" ]; then cp -a "$D" $F/plugins/ && chown -R $OWN "$F/plugins/$(basename "$D")" && echo "✅ copied its config folder ($(basename "$D"))"; fi
else echo "⚠️  no DisableEnd-style plugin found on the SMP:"; ls $S/plugins/*.jar | xargs -n1 basename | grep -i end; fi
P=$F/server.properties; cp $P $P.bak-$TS
grep -q '^allow-nether=' $P && sed -i 's/^allow-nether=.*/allow-nether=false/' $P || echo 'allow-nether=false' >> $P
echo "✅ server.properties: $(grep '^allow-nether=' $P)"
B=$F/bukkit.yml; cp $B $B.bak-$TS
grep -q '^  allow-end:' $B && sed -i 's/^  allow-end:.*/  allow-end: false/' $B || sed -i 's/^settings:/settings:\n  allow-end: false/' $B
echo "✅ bukkit.yml: $(grep '^  allow-end:' $B | xargs)"
chown $OWN $P $B
echo "Restart the FFA. The Nether and End won't load or generate, and portals won't work."
