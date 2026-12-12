#!/usr/bin/env bash
# Diamond SMP - Grave Lord (pit boss, every 4h) + Marrowfang (2% drop, 20% Wither II) + FinalityBosses 1.5.2.
# Run as root on the game machine with DIAMOND STOPPED. Backups go to /root/gravelord-backup-<time>.
set -u
ID=71ff3aec-d103-4466-a9cd-58c06500b906
P=/var/lib/pterodactyl/volumes/$ID/plugins
RAW=https://raw.githubusercontent.com/finality-en/finality-en.github.io/17a3e5d/downloads
BK=/root/gravelord-backup-$(date +%F-%H%M); mkdir -p $BK; T=$(mktemp -d)
ok(){ echo "✅ $*"; }; no(){ echo "❌ $*"; }
if docker ps --format '{{.Names}}' | grep -q $ID; then echo "Stop Diamond SMP in the panel first, then run this again."; exit 1; fi
OWN=$(stat -c %u:%g $P)
bak(){ [ -f "$1" ] && cp -p "$1" "$BK/$(echo ${1#$P/} | tr / _)"; }
ins_after(){ awk -v f="$3" -v a="$2" '{print} $0 ~ a && !d {while((getline l < f)>0) print l; d=1}' "$1" > $T/x && cat $T/x > "$1"; }

echo "===== 1. Download + verify"
cat > $T/sums <<'EOF'
522a20a294f9f0a1106ebce59e5051640ea4d339bd893e507ed5f80549253bd5  fb.jar
4aa3a27ca32fde35413163b8b9cce3fdfcdaa8293823eba3500afb7f65d276b9  grave_lord_block.yml
31310b17786ad87d4f62b9b0123eb45c1e92fba1eee1db2b1c4e837db7844f85  grave_lord_loot.yml
8dc51c45976d6e8e5eea099ac5f48adeae25c393a964ffc5b9e4a45cd8517036  marrowfang.png
0093dcd8f8aa44a8f6fa0d21bab33d0ab6b61fadb5ad1a4adbcdf1799f4df1f4  marrowfang_nexo.yml
d9a8b3f7d075e14665eac73e66d76905b5d9ae2661ddaae1982ac2a6355053cd  weapon_effects_marrowfang.yml
EOF
curl -fsSL $RAW/FinalityBosses-1.5.2.jar -o $T/fb.jar || { no "download jar"; exit 1; }
for f in grave_lord_block.yml grave_lord_loot.yml marrowfang.png marrowfang_nexo.yml weapon_effects_marrowfang.yml; do curl -fsSL "$RAW/grave-lord/$f" -o $T/$f || { no "download $f"; exit 1; }; done
(cd $T && sha256sum -c --quiet sums) && ok "all files verified" || { no "checksum mismatch - nothing changed"; exit 1; }

echo "===== 2. FinalityBosses 1.5.2"
for j in $P/FinalityBosses-*.jar; do [ -f "$j" ] && mv "$j" $BK/ && echo "  old $(basename $j) -> backup"; done
cp $T/fb.jar $P/FinalityBosses-1.5.2.jar && chown $OWN $P/FinalityBosses-1.5.2.jar && ok "FinalityBosses-1.5.2.jar installed"

echo "===== 3. Grave Lord config + loot + Marrowfang effects"
C=$P/FinalityBosses/config.yml; bak $C
if grep -q '^  grave_lord:' $C; then ok "grave_lord already in config.yml (left as is)"; else
ins_after $C '^bosses:[[:space:]]*$' $T/grave_lord_block.yml; grep -q '^  grave_lord:' $C && ok "grave_lord added (spawn -13.98 50 125.54, every 4h)" || no "couldn't add grave_lord"; fi
if grep -q '^  marrowfang:' $C; then ok "marrowfang effects already there"
elif grep -q '^weapon-effects:' $C; then ins_after $C '^weapon-effects:[[:space:]]*$' $T/weapon_effects_marrowfang.yml; grep -q '^  marrowfang:' $C && ok "Marrowfang swing + 20% Wither II added" || no "couldn't add marrowfang effects"
else { echo; echo "weapon-effects:"; cat $T/weapon_effects_marrowfang.yml; } >> $C && ok "weapon-effects + Marrowfang added"; fi
L=$P/FinalityBosses/loot.yml; bak $L
grep -q '^grave_lord:' $L && ok "loot already there" || { cat $T/grave_lord_loot.yml >> $L && ok "Grave Lord chest loot added"; }

echo "===== 4. Marrowfang Nexo item + texture"
NI=$(grep -rlE '^(frostfang|elf_candy_cane):' $P/Nexo/items 2>/dev/null | head -1); [ -z "$NI" ] && NI=$P/Nexo/items/finality_bosses.yml
mkdir -p "$(dirname $NI)"; bak $NI
grep -q '^marrowfang:' "$NI" 2>/dev/null && ok "Marrowfang already in $(basename $NI)" || { cat $T/marrowfang_nexo.yml >> $NI && ok "Marrowfang -> Nexo/items/$(basename $NI)"; }
TX=$(find $P/Nexo -path '*textures*' \( -name 'frostfang.png' -o -name 'elf_candy_cane.png' \) 2>/dev/null | head -1)
TD=${TX:+$(dirname $TX)}; TD=${TD:-$P/Nexo/pack/assets/minecraft/textures/finality_bosses}; mkdir -p $TD
cp $T/marrowfang.png $TD/marrowfang.png && ok "texture -> ${TD#$P/}/marrowfang.png"

chown -R $OWN $P/FinalityBosses $P/Nexo 2>/dev/null

echo "===== 5. Reward checks"
CR=$(grep -rlis '^ *finality *:' $P/AdvancedCrates 2>/dev/null | head -1; ls $P/AdvancedCrates/crates 2>/dev/null | grep -i '^finality')
[ -n "$CR" ] && ok "crate 'finality' found" || { no "no crate called 'finality' on Diamond - Diamond crates are:"; ls $P/AdvancedCrates/crates 2>/dev/null | sed 's/^/    /'; }
grep -rqsE "coins" $P/CoinsEngine/currencies 2>/dev/null && ok "CoinsEngine 'coins' currency found" || { no "no 'coins' currency - Diamond currencies:"; ls $P/CoinsEngine/currencies 2>/dev/null | sed 's/^/    /'; }

echo; echo "DONE. Backups: $BK"
echo "Start Diamond, then in console:  nexo reload all"
echo "Test it (no rewards):  fboss test grave_lord spawn   |   remove the test:  fboss kill grave_lord"
