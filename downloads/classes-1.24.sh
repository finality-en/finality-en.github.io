#!/usr/bin/env bash
# finality-classes 1.24.0: SpearMace gets the normal build, Diamond gets the no-mace Diamond build.
# A server that's still running is skipped (stop it in the panel and run again). Old jars go to /root/classes-old.
set -u
V=/var/lib/pterodactyl/volumes; RAW=https://raw.githubusercontent.com/finality-en/finality-en.github.io/7da505a/downloads
mkdir -p /root/classes-old
curl -fsSL $RAW/finality-classes-1.24.0.jar -o /tmp/fc.jar && curl -fsSL $RAW/finality-classes-diamond-1.24.0.jar -o /tmp/fcd.jar || { echo "❌ download failed"; exit 1; }
printf '%s\n' "98164566a214cc987724855477890e6ea2608012c6c9484dda538b430ada8097  /tmp/fc.jar" "3b0f371c6c8f3b547a642d98c02a4f67afe4a0e50e987426e2f87f59c03d4914  /tmp/fcd.jar" | sha256sum -c --quiet - && echo "✅ jars verified" || { echo "❌ checksum mismatch - nothing changed"; exit 1; }
for s in 9b618852-57d9-4326-b2ae-506798142a97:SpearMace:/tmp/fc.jar:finality-classes-1.24.0.jar 71ff3aec-d103-4466-a9cd-58c06500b906:Diamond:/tmp/fcd.jar:finality-classes-diamond-1.24.0.jar; do
  IFS=: read -r ID NAME SRC JAR <<< "$s"; P=$V/$ID/plugins
  if docker ps --format '{{.Names}}' | grep -q $ID; then echo "⏭  $NAME is running - stop it in the panel and run this again"; continue; fi
  cp -p $P/finality-classes/config.yml /root/classes-old/$NAME-config-$(date +%H%M).yml 2>/dev/null
  for j in $P/finality-classes*.jar; do [ -f "$j" ] && mv "$j" /root/classes-old/$NAME-$(basename $j); done
  cp $SRC $P/$JAR && chown $(stat -c %u:%g $P) $P/$JAR && echo "✅ $NAME: $JAR installed"
done
echo "Start the servers. Their console will say: Bloodlust + Assassin are now the only Legendary classes (Diamond also: removed mace effects / lore)"
