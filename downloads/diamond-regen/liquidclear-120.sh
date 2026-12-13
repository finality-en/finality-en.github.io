#!/bin/bash
# FinalityLiquidClear 1.2.0 on Diamond in "track" mode: remembers what liquids change in the warzone and
# clearblocks undoes exactly that. Map rivers/lakes are never scanned or touched.
D=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins; T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/FinalityLiquidClear-1.2.0.jar" -o $T/l.jar && echo "c2707edbcbdb4e5858ed2714ffe3309273d2fb7902b060aaf216b4d61cdda3a9  $T/l.jar" | sha256sum -c --quiet - || { echo "❌ download/checksum failed"; exit 1; }
mkdir -p $D/../old-jars; mv $D/FinalityLiquidClear-*.jar $D/../old-jars/ 2>/dev/null
cp $T/l.jar $D/FinalityLiquidClear-1.2.0.jar && chown --reference=$D $D/FinalityLiquidClear-1.2.0.jar
C=$D/FinalityLiquidClear/config.yml; mkdir -p $D/FinalityLiquidClear; touch $C
sed -i '/^protect-map-liquids:/d; /^# This map has its own rivers/d; /^mode:/d; /^# mode:/d' $C
printf '\n# mode: track = only undo what liquids changed (this map has its own rivers) | scan = clear every liquid in the box\nmode: track\n' >> $C
rm -f $D/FinalityLiquidClear/natural-liquids.bin
chown -R --reference=$D $D/FinalityLiquidClear
echo "✅ FinalityLiquidClear 1.2.0 on Diamond, mode: track | box: $(grep -E '^(min|max)' $C | tr '\n' ' ')"
echo "➡ Restart Diamond. (Nothing is tracked yet, so it starts from your repaired warzone.)"
