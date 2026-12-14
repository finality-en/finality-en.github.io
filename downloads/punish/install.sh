#!/bin/bash
# Punishments (FinalityBans 1.5.0 on SpearMace/Diamond/FFA + FinalityHub 1.7.2): /mute /ban /kick /unmute /unban /history,
# network-wide mutes (synced like bans), removes the old helper-mute Skript.
P=/var/lib/pterodactyl/volumes; HUB=$P/273057c1-36c0-4367-9a19-cbb3c3d42bb3
GAME="smp:9b618852-57d9-4326-b2ae-506798142a97 diamond:71ff3aec-d103-4466-a9cd-58c06500b906 ffa:7bf900c2-aa97-4fcf-a0a3-78d93c283de9"
T=$(mktemp -d); U="https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads"
curl -fsSL $U/FinalityBans-1.5.0.jar -o $T/b.jar && curl -fsSL $U/FinalityHub-1.7.2.jar -o $T/h.jar && printf '%s  %s\n%s  %s\n' 0ea601ae6538283533366f4ce4ca0a2560a06872810e86ab6751cd32344f1c7a $T/b.jar 9027551a7f9b42a929f18e7007fb443796b86b51b2bf1754a17cea09c4d83b18 $T/h.jar | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
put() { mkdir -p $1/old-jars; mv $1/plugins/$2-*.jar $1/old-jars/ 2>/dev/null; cp $3 $1/plugins/$2-$4.jar && chown --reference=$1/plugins $1/plugins/$2-$4.jar; }
for m in $GAME; do
  id=${m%%:*}; V=$P/${m#*:}
  put $V FinalityBans $T/b.jar 1.5.0
  C=$V/plugins/FinalityBans/config.yml
  if [ -f $C ]; then cp -p $C $C.bak-150; if grep -q '^server-name:' $C; then sed -i "s/^server-name:.*/server-name: $id/" $C; else printf '\n# This server in punishment history (sync file name)\nserver-name: %s\n' $id >> $C; fi; fi
  S=$V/plugins/Skript/scripts/helper-mute.sk; [ -f $S ] && rm -f $S && echo "  🗑 $id: helper-mute.sk removed"
  echo "✅ $id: FinalityBans 1.5.0 (server-name: $id)"
done
put $HUB FinalityHub $T/h.jar 1.7.2 && echo "✅ hub: FinalityHub 1.7.2"
cat > /usr/local/bin/finality-hub-bans <<'SH'
#!/bin/bash
# Every 5s: each game server's banned-players.json + FinalityBans/punish.yml go to the hub (plugins/FinalityHub/bans/)
# and to every game server (plugins/FinalityBans/global/), so bans AND mutes apply network-wide.
P=/var/lib/pterodactyl/volumes
SRC="smp:9b618852-57d9-4326-b2ae-506798142a97 diamond:71ff3aec-d103-4466-a9cd-58c06500b906 ffa:7bf900c2-aa97-4fcf-a0a3-78d93c283de9"
DST="$P/273057c1-36c0-4367-9a19-cbb3c3d42bb3/plugins/FinalityHub/bans"
for m in $SRC; do DST="$DST $P/${m#*:}/plugins/FinalityBans/global"; done
cp_if() { [ -f "$1" ] || return; cmp -s "$1" "$2" || { cp "$1" "$2.tmp" && chown --reference=$(dirname "$2") "$2.tmp" && mv "$2.tmp" "$2"; }; }
while true; do
  for D in $DST; do
    [ -d "$(dirname $D)" ] || continue
    mkdir -p $D && chown --reference=$(dirname $D) $D
    for m in $SRC; do
      id=${m%%:*}; V=$P/${m#*:}
      cp_if $V/banned-players.json $D/$id.json
      cp_if $V/plugins/FinalityBans/punish.yml $D/$id.punish.yml
    done
  done
  sleep 5
done
SH
chmod +x /usr/local/bin/finality-hub-bans && systemctl restart finality-hub-bans && echo "✅ sync: $(systemctl is-active finality-hub-bans) (bans + mutes)"
echo "➡ Restart SpearMace, Diamond, FFA and the Hub, then run the LuckPerms commands."
