#!/usr/bin/env bash
# Diamond SMP rebalance: custom swords 11 dmg (Marrowfang 12) + Sharp V / Unb III / Mending, Moon Sword float, Moon Bow splash freeze,
# bows Power <= VI, custom armour -> diamond, netherite armour out of crates, TNT minecart / bed / anchor cap 6 hearts.
# Run as root on the game box with DIAMOND STOPPED. Everything it touches is backed up to /root/diamond-weapons-<time>.
set -u
ID=71ff3aec-d103-4466-a9cd-58c06500b906; P=/var/lib/pterodactyl/volumes/$ID/plugins
RAW=https://raw.githubusercontent.com/finality-en/finality-en.github.io/4f0926f/downloads
ok(){ echo "✅ $*"; }; no(){ echo "❌ $*"; }
if docker ps --format '{{.Names}}' | grep -q $ID; then echo "Stop Diamond SMP in the panel first, then run this again."; exit 1; fi
T=$(mktemp -d); OWN=$(stat -c %u:%g $P); BK=/root/diamond-weapons-$(date +%F-%H%M); mkdir -p $BK
echo "===== 1. download + verify"
curl -fsSL $RAW/FinalityBosses-1.6.7.jar -o $T/fb.jar && curl -fsSL $RAW/FinalityItems-1.9.4.jar -o $T/fi.jar && curl -fsSL $RAW/diamond-weapons/edit.py -o $T/edit.py || { no "download failed - nothing changed"; exit 1; }
printf '%s\n' "742c14f2f889798992deda6da143dbb64db7e25279e7bb5e5fa7dd29abc1a59c  $T/fb.jar" "72a51322ac2ac1a27a7e0ae75fcbdd18047ec853d36235439d6111ecf9127d27  $T/fi.jar" "34e4f9d00d8b730e29c20061f7e5aea6791a648881c7f04b8cf1e8c4c13c488d  $T/edit.py" | sha256sum -c --quiet - && ok "all files verified" || { no "checksum mismatch - nothing changed"; exit 1; }
echo "===== 2. backup -> $BK"
cp -rp $P/Nexo/items $BK/Nexo-items && cp -p $P/FinalityItems/config.yml $BK/FinalityItems-config.yml && cp -p $P/FinalityBosses/config.yml $BK/FinalityBosses-config.yml && cp -rp $P/AdvancedCrates/Crates $BK/Crates && { cp -p $P/FinalityChallenges/config.yml $BK/FinalityChallenges-config.yml 2>/dev/null; cp -p $P/FinalityBosses/loot.yml $BK/ 2>/dev/null; true; } && ok "backed up" || { no "backup failed - nothing changed"; exit 1; }
echo "===== 3. plugins"
mv $P/FinalityBosses-*.jar $P/FinalityItems-*.jar $BK/ 2>/dev/null
cp $T/fb.jar $P/FinalityBosses-1.6.7.jar && cp $T/fi.jar $P/FinalityItems-1.9.4.jar && chown $OWN $P/FinalityBosses-1.6.7.jar $P/FinalityItems-1.9.4.jar && ok "FinalityBosses 1.6.7 + FinalityItems 1.9.4 installed"
echo "===== 4. items, armour, crates, explosion cap"
python3 -I $T/edit.py $P || { no "edit script failed - restore with: cp -rp $BK/Nexo-items/. $P/Nexo/items/ (and the configs in $BK)"; exit 1; }
chown -R $OWN $P/Nexo/items $P/FinalityItems $P/FinalityBosses $P/AdvancedCrates $P/FinalityChallenges 2>/dev/null
echo; echo "DONE. Start Diamond, then in console:  nexo reload all"
echo "Backups: $BK"
