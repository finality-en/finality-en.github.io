#!/bin/bash
# FFA PvP fixes: FinalityFFA 1.6.0 (wind charge momentum reset, no hunger loss, + all of 1.4/1.5)
# and FinalityDeflect 1.1.0 (wind charges can hit pearls inside WorldGuard arenas). Restart the FFA after.
F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9; P=$F/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
T=$(mktemp -d)
for x in "FinalityFFA-1.6.0.jar 08881dab45a3450fce03ba683490fbeb67a529431c51454d0e74e9dd5ee7505c" "FinalityDeflect-1.1.0.jar c1fa5a8c21695135fba193ea6a2259fda843d1dc51d5dc332cad7c3876b6816f"; do set -- $x; curl -fsSL "$R/$1" -o "$T/$1" && echo "$2  $T/$1" | sha256sum -c --quiet - || { echo "❌ $1 download/checksum failed - nothing changed"; exit 1; }; done
mkdir -p $F/old-jars; for o in $P/FinalityFFA-*.jar $P/FinalityDeflect-*.jar; do [ -f "$o" ] && mv "$o" $F/old-jars/; done
for j in FinalityFFA-1.6.0.jar FinalityDeflect-1.1.0.jar; do cp $T/$j $P/ && chown --reference=$P $P/$j && echo "✅ $j"; done
echo "Restart the FFA."
