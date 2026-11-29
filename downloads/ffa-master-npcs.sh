#!/bin/bash
# FFA master: FinalityFFA 1.2.0 (top kills / K/D / streak placeholders) + spawn NPCs (/ffa, /ffakit) + hologram boards.
# Stop the FFA first. Start it again afterwards.
F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9; P=$F/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
docker ps -q -f name=$(basename $F) | grep -q . && { echo "✘ The FFA is running - stop it in the panel first. Nothing changed."; exit 1; }
T=$(mktemp -d)
for x in "FinalityFFA-1.2.0.jar fc5e2b6b1b45bc425d22940487ce84c687218a60481a55e3b06ce85c5313b16e" "ffa-npcs.py 88c77a513daf4af093df890c8c0a7a5ee6b79cbb9cd9354ab6b6cd600900fc00"; do set -- $x; curl -fsSL "$R/$1" -o "$T/$1" && echo "$2  $T/$1" | sha256sum -c --quiet - || { echo "❌ $1 download/checksum failed - nothing changed"; exit 1; }; done
mkdir -p $F/old-jars; for o in $P/FinalityFFA-*.jar; do [ -f "$o" ] && mv "$o" $F/old-jars/; done
cp $T/FinalityFFA-1.2.0.jar $P/ && chown --reference=$P $P/FinalityFFA-1.2.0.jar && echo "✅ FinalityFFA 1.2.0 (kit refill + no drops + new top-stat placeholders)"
python3 $T/ffa-npcs.py
