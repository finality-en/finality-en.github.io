#!/bin/bash
# Diamond warzone regen, set up like SpearMace: ArenaRegen (SpearMace's lag settings, regen-only-modified),
# FinalityLiquidClear sized to Diamond's warzone, saferegen.sk, FinalityBosses regen timer = 2h.
# The CMI schedule stays OFF until the arena has been created in-game (step 2).
P=/var/lib/pterodactyl/volumes; S=$P/9b618852-57d9-4326-b2ae-506798142a97/plugins; D=$P/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
B=/root/diamond-regen-$(date +%F-%H%M); mkdir -p $B; OWN=$(stat -c %u:%g $D)
R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads
# 1) ArenaRegen: jar + SpearMace's config + messages (no arenas - Diamond gets its own)
cp $S/ArenaRegen-*.jar $D/ && mkdir -p $D/ArenaRegen && { [ -f $D/ArenaRegen/config.yml ] && cp -p $D/ArenaRegen/config.yml $B/; cp $S/ArenaRegen/config.yml $S/ArenaRegen/messages.yml $D/ArenaRegen/; } && echo "✅ ArenaRegen $(ls $S | grep -oE 'ArenaRegen-[^ ]*\.jar') + SpearMace config (regen-only-modified, custom speed 2500)"
# 2) FinalityLiquidClear for Diamond's warzone (-200..200 / -201..199)
if ! ls $D/FinalityLiquidClear-*.jar >/dev/null 2>&1; then T=$(mktemp -d); curl -fsSL $R/FinalityLiquidClear-1.0.0.jar -o $T/l.jar && echo "b2f352f7826e3a727ebc72cd6e67d77f228ecb9b8c7171f8c1494a4e7e46d379  $T/l.jar" | sha256sum -c --quiet - && cp $T/l.jar $D/FinalityLiquidClear-1.0.0.jar || { echo "❌ liquid clear download failed"; exit 1; }; fi
mkdir -p $D/FinalityLiquidClear; [ -f $D/FinalityLiquidClear/config.yml ] && cp -p $D/FinalityLiquidClear/config.yml $B/liquidclear-config.yml
cat > $D/FinalityLiquidClear/config.yml <<'Y'
# Diamond warzone (matches the WorldGuard warzone region)
world: world
min: [-200, 40, -201]
max: [200, 200, 199]
blocks-per-tick: 2000
chunks-per-tick: 8
Y
echo "✅ FinalityLiquidClear: Diamond warzone x -200..200, z -201..199, y 40..200"
# 3) saferegen.sk (no regen during KOTH, no overlaps) - same file as SpearMace
SK=$D/Skript/scripts; [ -f $SK/saferegen.sk ] && cp -p $SK/saferegen.sk $B/
cp $S/Skript/scripts/saferegen.sk $SK/saferegen.sk && echo "✅ saferegen.sk copied from SpearMace"
[ -f $SK/clearliquids.sk ] && mv $SK/clearliquids.sk $SK/-clearliquids.sk && echo "✅ old clearliquids.sk disabled"
# 4) FinalityBosses regen countdown = the 2h CMI schedule
C=$D/FinalityBosses/config.yml; cp -p $C $B/; sed -i '/^warzone-regen:/,/^[^ ]/ { s/^  interval-seconds: .*/  interval-seconds: 7200          # match the CMI schedule'"'"'s Delay/; s/^  first-after-start-seconds: .*/  first-after-start-seconds: 7230/ }' $C
echo "✅ FinalityBosses warzone-regen timer: $(sed -n '/^warzone-regen:/,/^[^ ]/p' $C | grep -oE 'interval-seconds: [0-9]+')"
chown -R $OWN $D/ArenaRegen* $D/FinalityLiquidClear* $SK/saferegen.sk $SK/-clearliquids.sk 2>/dev/null
echo "Backups: $B"
echo "➡ Restart Diamond, then create the arena in game (next step). The CMI schedule is still OFF."
