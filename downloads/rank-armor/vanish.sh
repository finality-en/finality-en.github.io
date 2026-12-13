#!/bin/bash
# usage: vanish.sh <server volume id>   (server must be STOPPED)
# FinalityItems 1.9.9 + Curse of Vanishing on all Emerald/Obsidian armour (config + CMI kit items)
set -e
ID=${1:?volume id}; V=/var/lib/pterodactyl/volumes/$ID/plugins
[ "$(docker inspect -f '{{.State.Running}}' $ID 2>/dev/null)" = "true" ] && { echo "Stop the server first."; exit 1; }
R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/50bee34/downloads
curl -fsSL $R/FinalityItems-1.9.9.jar -o /tmp/FinalityItems-1.9.9.jar
curl -fsSL $R/rank-armor/vanish-patch.py -o /tmp/vanish-patch.py
printf '%s  %s\n' 59b4fdedc9b0f1cabe8b0858d418d7096c87690a8f5e965ef527fc2d5799bdfa /tmp/FinalityItems-1.9.9.jar 289e35fbdfaa6eb8bd0b7c6eec3f54347be1aa454bc6619447533498ff2c60bf /tmp/vanish-patch.py | sha256sum -c -
B=/root/vanish-backup-$(date +%Y%m%d-%H%M%S)-$ID; mkdir -p $B
C=$V/FinalityItems/config.yml; K=$(find $V/CMI -iname kits.yml | head -1)
cp $C "$K" $B/
for j in $V/FinalityItems-*.jar; do [ -e "$j" ] && mv "$j" $B/; done
cp /tmp/FinalityItems-1.9.9.jar $V/FinalityItems-1.9.9.jar
python3 /tmp/vanish-patch.py $C "$K"
chown pterodactyl:pterodactyl $V/FinalityItems-1.9.9.jar $C "$K"
ls $V | grep -i finalityitems
echo "DONE - backup in $B"
