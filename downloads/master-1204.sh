#!/bin/bash
# 4 Dec master update (SMP): FinalityBosses 1.5.0 (player Evil Elf spawn egg: warzone only, PvP untouched)
# + challenge reward buff (coins x2.5 daily/team/streaks, vanilla items on dailies, VIP voucher + Elf egg on weeklies)
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
T=$(mktemp -d); BK=$V/old-jars/master-1204-$(date +%H%M); mkdir -p $BK
ok(){ echo "✅ $*"; }; no(){ echo "❌ $*"; }
curl -fsSL $R/FinalityBosses-1.5.0.jar -o $T/fb.jar && echo "c20ff51b7f75e9b890d94f8e952761a97b4660703265b9f9d93f885db793dc42  $T/fb.jar" | sha256sum -c --quiet - || { no "boss jar download/checksum - nothing changed"; exit 1; }
curl -fsSL $R/challenge-buff.py -o $T/cb.py && echo "96a7d068258be3d9f34e16114d690bfe30e7da60cf739f2af971f3d4280b5104  $T/cb.py" | sha256sum -c --quiet - || { no "reward script download/checksum - nothing changed"; exit 1; }
C=$P/FinalityChallenges/config.yml; cp -p $C $BK/challenges-config.yml && ok "challenges config backed up"
python3 $T/cb.py $C > $BK/rewards-after.txt 2>&1 && ok "challenge rewards buffed" || { no "reward edit failed:"; cat $BK/rewards-after.txt; cp -p $BK/challenges-config.yml $C; echo "config restored"; }
grep -E "WARNING|NOTE|Already" $BK/rewards-after.txt
for j in $P/FinalityBosses-*.jar; do [ -f "$j" ] && mv "$j" $BK/; done
cp $T/fb.jar $P/FinalityBosses-1.5.0.jar && chown --reference=$P $P/FinalityBosses-1.5.0.jar $C && ok "FinalityBosses-1.5.0.jar installed"
mkdir -p ~/exports-to-claude && cp $BK/rewards-after.txt ~/exports-to-claude/rewards-after.txt
echo; echo "DONE. Backups: $BK  -  restart the SMP now. New rewards saved to ~/exports-to-claude/rewards-after.txt"
