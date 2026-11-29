#!/bin/bash
# FFA PvP responsiveness: straight pearls/wind charges (consistent pearl catches), wind charges can hit pearls in
# arenas, no lunge ghosting from Paper's equipment-swap check, no hunger loss, wind charge momentum reset.
F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9; P=$F/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
T=$(mktemp -d)
for x in "FinalityFFA-1.6.0.jar 08881dab45a3450fce03ba683490fbeb67a529431c51454d0e74e9dd5ee7505c" "FinalityDeflect-1.1.0.jar c1fa5a8c21695135fba193ea6a2259fda843d1dc51d5dc332cad7c3876b6816f" "FinalityProjectiles-1.0.0.jar c3bfb580e41313f7acd84cd15d2d7bb8692dce8eeba5b46e119a4a8d0cfcb1a6"; do set -- $x; curl -fsSL "$R/$1" -o "$T/$1" && echo "$2  $T/$1" | sha256sum -c --quiet - || { echo "❌ $1 download/checksum failed - nothing changed"; exit 1; }; done
mkdir -p $F/old-jars; for o in $P/FinalityFFA-*.jar $P/FinalityDeflect-*.jar $P/FinalityProjectiles-*.jar; do [ -f "$o" ] && mv "$o" $F/old-jars/; done
for j in FinalityFFA-1.6.0.jar FinalityDeflect-1.1.0.jar FinalityProjectiles-1.0.0.jar; do cp $T/$j $P/ && chown --reference=$P $P/$j && echo "✅ $j"; done
# Paper: don't re-check equipment on every player action (that's what makes lunges ghost when people swap items)
for c in $F/config/paper-global.yml $F/config/paper-world-defaults.yml; do
  [ -f "$c" ] || continue
  if grep -q "update-equipment-on-player-actions: true" $c; then cp $c $c.bak-lunge; sed -i "s/update-equipment-on-player-actions: true/update-equipment-on-player-actions: false/" $c; echo "✅ $(basename $c): update-equipment-on-player-actions -> false"; fi
done
grep -rn "update-equipment-on-player-actions" $F/config/ 2>/dev/null || echo "ℹ️  Paper has no update-equipment-on-player-actions setting here"
echo "Restart the FFA."
