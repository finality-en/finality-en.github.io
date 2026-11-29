#!/bin/bash
# Coin drops from ores + mobs (FinalityItems 1.8.0) and the spawn "BLOCKS MINED" hologram counted like the
# Blocks Mined challenge (FinalityChallenges 1.4.0). Run with the SMP STOPPED (CMI rewrites holograms on shutdown).
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
if docker ps --format '{{.Names}}' | grep -q "$(basename $V)"; then echo "❌ SMP is running - stop it first. Nothing changed."; exit 1; fi
T=$(mktemp -d); TS=$(date +%Y%m%d-%H%M%S)
for x in "FinalityItems-1.8.0.jar ef201a0a78dc95fd36a5d0db01141b87758832c1b5e24d44e9df2c0b7ae3d784" "FinalityChallenges-1.4.0.jar 88b571154b4ed418b0a80c5ca8c97928d5aab903284d257c039a55cb72ea5723"; do set -- $x; curl -fsSL "$R/$1" -o "$T/$1" && echo "$2  $T/$1" | sha256sum -c --quiet - || { echo "❌ $1 download/checksum failed - nothing changed"; exit 1; }; done
mkdir -p $V/old-jars; for o in $P/FinalityItems-*.jar $P/FinalityChallenges-*.jar; do [ -f "$o" ] && mv "$o" $V/old-jars/; done
for j in FinalityItems-1.8.0.jar FinalityChallenges-1.4.0.jar; do cp "$T/$j" $P/ && chown --reference=$P $P/$j && echo "✅ $j installed"; done
C=$P/FinalityItems/config.yml
if grep -q "^coin-drops:" $C; then echo "ℹ️  coin-drops already in config"; else cp $C $C.bak-$TS; cat >> $C <<'YML'

# ═════════════════════════════════════════════════════════════
#  Coin drops - coins from mining ores and killing mobs.
#  chance = % per block/mob, min-max coins. No coins for player-placed ores, silk touch,
#  spawner/spawn-egg mobs or creative. daily-cap = most coins one player can get from drops a day (0 = no cap).
#  Mobs: a mob listed by name uses its own line, any other hostile mob uses "hostile".
# ═════════════════════════════════════════════════════════════
coin-drops:
  enabled: true
  command: "coins give {player} {amount}"
  daily-cap: 200
  no-silk-touch: true
  no-spawner-mobs: true
  message: "&6+{amount} ⛂ &7from {source}"
  cap-message: "&7You've hit today's coin drop limit (&6{cap} ⛂&7). More tomorrow!"
  blocks:
    DIAMOND_ORE: {chance: 8, min: 3, max: 6}
    DEEPSLATE_DIAMOND_ORE: {chance: 8, min: 3, max: 6}
    EMERALD_ORE: {chance: 10, min: 3, max: 6}
    DEEPSLATE_EMERALD_ORE: {chance: 10, min: 3, max: 6}
    ANCIENT_DEBRIS: {chance: 15, min: 4, max: 8}
    GOLD_ORE: {chance: 2, min: 1, max: 2}
    DEEPSLATE_GOLD_ORE: {chance: 2, min: 1, max: 2}
    NETHER_GOLD_ORE: {chance: 1, min: 1, max: 2}
  mobs:
    hostile: {chance: 2, min: 1, max: 3}
    ENDERMAN: {chance: 4, min: 1, max: 3}
    BLAZE: {chance: 4, min: 1, max: 3}
    WITHER_SKELETON: {chance: 5, min: 2, max: 4}
    PIGLIN_BRUTE: {chance: 25, min: 3, max: 6}
    ELDER_GUARDIAN: {chance: 100, min: 15, max: 25}
    WARDEN: {chance: 100, min: 30, max: 50}
YML
echo "✅ coin-drops added to FinalityItems config"; fi
H=$P/CMI/Saves/holograms/Holograms.yml
if grep -q "ajlb_lb_statistic_mine_block_" $H; then cp $H $H.bak-$TS
  sed -i -E 's/%ajlb_lb_statistic_mine_block_([0-9]+)_alltime_name%/%finalitychallenges_mined_top_\1_name%/g; s/%ajlb_lb_statistic_mine_block_([0-9]+)_alltime_value%/%finalitychallenges_mined_top_\1_value%/g' $H
  echo "✅ BLOCKS MINED hologram now uses challenge-style counting ($(grep -c finalitychallenges_mined_top $H) lines)"
else echo "ℹ️  hologram already switched"; fi
echo "Start the SMP. Coin drops are live; tune amounts in FinalityItems config.yml -> coin-drops, then /fitems reload."
