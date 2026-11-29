#!/bin/bash
# FFA part only: moves dtAqxr7AW's FFA data (player file, stats, ELO) to LordApplez. FFA must be STOPPED.
OU=b66473a5-f927-4ad1-9831-149e8d7d0a6c; ON=dtAqxr7AW; NU=e308ab82-5cf8-458b-8ad7-feaf09dfe989; NN=LordApplez
F=$(ls -d /var/lib/pterodactyl/volumes/7bf900c2-* | head -1)
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads/xfer}
if docker ps --format '{{.Names}}' | grep -q "$(basename $F)"; then echo "❌ FFA is still running - stop it first. Nothing changed."; exit 1; fi
T=$(mktemp -d); curl -fsSL "$R/nbt.py" -o $T/nbt.py && curl -fsSL "$R/transfer.py" -o $T/transfer.py
echo "4858b37b09346048f2e952e6214d517425d608f94f2d1f7e93477e69e3f24498  $T/nbt.py" | sha256sum -c --quiet - && echo "20ca54085f6cd8fe0e53e27f5f6adbf375fca32feadea88eeb95a422aed09956  $T/transfer.py" | sha256sum -c --quiet - || { echo "❌ checksum failed - nothing changed"; exit 1; }
BK=/root/ffa-transfer-$ON-to-$NN-$(date +%Y%m%d-%H%M%S).tar.gz
FILES="$(ls $F/world/playerdata/$OU.* $F/world/playerdata/$NU.* $F/world/stats/$OU.json $F/world/stats/$NU.json $F/world/advancements/$OU.json $F/world/advancements/$NU.json $F/plugins/Multiverse-Inventories/players/$OU.json $F/plugins/Multiverse-Inventories/players/$NU.json $F/plugins/pvpstats/pvpstats.yml $F/plugins/FinalityFFA/stats/FFA.yml 2>/dev/null)"
tar czPf $BK $FILES && echo "✅ backup: $BK"
python3 $T/transfer.py none $F $OU $ON $NU $NN move || exit 1
find $F/world/playerdata $F/world/stats $F/world/advancements $F/plugins/Multiverse-Inventories -user root -exec chown --reference=$F {} + 2>/dev/null
echo; echo "Done. Start FFA. Undo (FFA stopped): tar xzPf $BK"
