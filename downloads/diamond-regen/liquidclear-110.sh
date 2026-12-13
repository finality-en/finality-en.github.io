#!/bin/bash
# FinalityLiquidClear 1.1.0 on Diamond: never clears the map's own rivers/lakes (saved with "clearblocks save").
# Refuses to clear at all until that save exists. Also: ArenaRegen full regen (not only-modified) so the drained water comes back.
D=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins; T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/FinalityLiquidClear-1.1.0.jar" -o $T/l.jar && echo "55b2a2d6eff93fe93f546eb2ad55db81ad60233e9ca432388e8033ca07e39db2  $T/l.jar" | sha256sum -c --quiet - || { echo "❌ download/checksum failed"; exit 1; }
mkdir -p $D/../old-jars; mv $D/FinalityLiquidClear-*.jar $D/../old-jars/ 2>/dev/null
cp $T/l.jar $D/FinalityLiquidClear-1.1.0.jar && chown --reference=$D $D/FinalityLiquidClear-1.1.0.jar
C=$D/FinalityLiquidClear/config.yml; grep -q '^protect-map-liquids:' $C || printf '\n# This map has its own rivers/lakes: only liquids that are NOT in natural-liquids.bin get cleared\nprotect-map-liquids: true\n' >> $C
A=$D/ArenaRegen/config.yml; cp -p $A $A.bak-full && sed -i 's/^\(\s*\)regen-only-modified: true/\1regen-only-modified: false/' $A
echo "✅ FinalityLiquidClear 1.1.0 (protect-map-liquids: true) | ArenaRegen regen-only-modified: $(grep -oP 'regen-only-modified: \K\w+' $A) (temporary, for the repair)"
echo "➡ Restart Diamond, then follow the repair steps."
