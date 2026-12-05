#!/bin/bash
# FinalityBans 1.3.0 on SMP (main) + FFA (relay) with the hacked client check, plus the host relay job. Restart both after.
S=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/6369790/downloads}; T=$(mktemp -d)
for x in "FinalityBans-1.3.0.jar 0badbdc4625fb30d08719d5008d6a525d36d9a4de400b42d8f22a968d487c4fb" "finality-bans-relay.sh 4157a3b21e5acfaf279413156daad460e02a0bbcdc02b502f9753d63ce6d668d"; do set -- $x; curl -fsSL "$R/$1" -o "$T/$1" && echo "$2  $T/$1" | sha256sum -c --quiet - || { echo "❌ $1 download/checksum failed - nothing changed"; exit 1; }; done
for V in $S $F; do
  mkdir -p $V/old-jars; mv $V/plugins/FinalityBans-*.jar $V/old-jars/ 2>/dev/null
  cp "$T/FinalityBans-1.3.0.jar" $V/plugins/ && chown --reference=$V/plugins $V/plugins/FinalityBans-1.3.0.jar
done
echo "✅ FinalityBans 1.3.0 on SMP + FFA"
mv $F/plugins/FinalityAC-*.jar $F/old-jars/ 2>/dev/null && echo "✅ separate FinalityAC removed from FFA (now built into FinalityBans)"
C=$F/plugins/FinalityBans/config.yml; mkdir -p $F/plugins/FinalityBans
if [ -f $C ]; then cp -p $C $C.bak-130; sed -i 's/^  role: main.*/  role: relay           # FFA/' $C; grep -q "^  role: relay" $C || printf '\nnetwork:\n  role: relay\n' >> $C
else python3 -c "import zipfile,sys;sys.stdout.write(zipfile.ZipFile(sys.argv[1]).read('config.yml').decode())" "$T/FinalityBans-1.3.0.jar" | sed 's/^  role: main.*/  role: relay           # FFA/' > $C; fi
sed -i '/^schedule:/,/^[a-z]/ s/^  enabled: true/  enabled: false/' $C
chown -R --reference=$F/plugins $F/plugins/FinalityBans; echo "✅ FFA set to relay: $(grep -m1 '^  role:' $C)"
mkdir -p /usr/local/lib/finality && install -m 755 "$T/finality-bans-relay.sh" /usr/local/lib/finality/finality-bans-relay.sh
echo '* * * * * root /usr/local/lib/finality/finality-bans-relay.sh >> /var/log/finality-bans-relay.log 2>&1' > /etc/cron.d/finality-bans-relay
echo "✅ host relay job: every 10s (cron)"; echo "➡ Restart Finality SMP and Finality FFA."
