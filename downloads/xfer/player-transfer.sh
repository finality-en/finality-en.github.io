#!/bin/bash
# Moves ALL of one player's Finality data to a new account. SERVERS MUST BE STOPPED.
# Usage: bash player-transfer.sh <oldUUID> <oldName> <newUUID> <newName> [move|copy]
#   move (default): old account ends up empty (no items, coins, homes) so nothing is duplicated
#   copy: old account keeps a copy of everything

OU=$1; ON=$2; NU=$3; NN=$4; MODE=${5:-move}
S=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97
F=${FFA:-none}   # FFA left alone (set FFA=<volume path> to include it)
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads/xfer}
for id in $(basename $S) $([ "$F" != none ] && basename $F); do
  if docker ps --format '{{.Names}}' | grep -q "$id"; then echo "❌ server $id is still running - stop the SMP and FFA first. Nothing changed."; exit 1; fi
done
T=$(mktemp -d)
curl -fsSL "$R/nbt.py" -o $T/nbt.py && curl -fsSL "$R/transfer.py" -o $T/transfer.py
echo "4858b37b09346048f2e952e6214d517425d608f94f2d1f7e93477e69e3f24498  $T/nbt.py" | sha256sum -c --quiet - && echo "fa82ade4d7e91bdeb0d44795e67c28ddf7bb46135f0d775e2f422c438813c1db  $T/transfer.py" | sha256sum -c --quiet - || { echo "❌ checksum failed - nothing changed"; exit 1; }
B=/root/player-transfer-$ON-to-$NN-$(date +%Y%m%d-%H%M%S).tar.gz
FILES=""
for v in $S $([ "$F" != none ] && echo $F); do for u in $OU $NU; do for d in world/playerdata world/stats world/advancements; do FILES="$FILES $(ls $v/$d/$u.* 2>/dev/null)"; done
  FILES="$FILES $(ls $v/plugins/Multiverse-Inventories/players/$u.json 2>/dev/null)"; done
  for n in $ON $NN; do FILES="$FILES $(ls $v/plugins/Multiverse-Inventories/*/*/$n.json 2>/dev/null)"; done
  FILES="$FILES $(ls $v/plugins/pvpstats/pvpstats.yml $v/plugins/FinalityFFA/stats/FFA.yml 2>/dev/null)"; done
FILES="$FILES $(ls $S/plugins/finality-classes/players.yml $S/plugins/FinalityChallenges/data.yml $S/plugins/FinalityBans/mining.yml $S/plugins/FinalityBans/data.yml $S/plugins/FinalityPvP/playtime.yml $S/plugins/CMI/cmi.sqlite.db $S/plugins/CoinsEngine/data.db 2>/dev/null)"
tar czPf $B $FILES && echo "✅ backup of every file this touches: $B ($(du -h $B | cut -f1))"
python3 $T/transfer.py $S $F $OU $ON $NU $NN $MODE || exit 1
for v in $S $([ "$F" != none ] && echo $F); do find $v/world/playerdata $v/world/stats $v/world/advancements $v/plugins/Multiverse-Inventories -user root -exec chown --reference=$v {} + 2>/dev/null; done
echo; echo "Done ($MODE). Undo: tar xzPf $B   (with servers stopped). Log: /tmp/transfer-log.txt"
echo "Start the servers. Teams: he isn't in a BetterTeams team, nothing to move. Rank: old account was default, nothing to move."
