#!/bin/bash
# Network-wide bans: FinalityBans 1.4.1 (SpearMace, Diamond, FFA) + FinalityHub 1.7.1 + sync to every server.
P=/var/lib/pterodactyl/volumes; HUB=$P/273057c1-36c0-4367-9a19-cbb3c3d42bb3
GAME="9b618852-57d9-4326-b2ae-506798142a97 71ff3aec-d103-4466-a9cd-58c06500b906 7bf900c2-aa97-4fcf-a0a3-78d93c283de9"
T=$(mktemp -d); U="https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads"
curl -fsSL $U/FinalityBans-1.4.1.jar -o $T/FinalityBans-1.4.1.jar && curl -fsSL $U/FinalityHub-1.7.1.jar -o $T/FinalityHub-1.7.1.jar && printf '%s  %s\n%s  %s\n' f2e90ebae6ff66bab8ebb2f70022dbbae9fcc2d6d0fa9519b2b0b5d286a23fc3 $T/FinalityBans-1.4.1.jar da9fa18de6af818f19286a206591a59580d995c2c2dc475c48b7c84fce0e6b06 $T/FinalityHub-1.7.1.jar | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
put() { mkdir -p $1/old-jars; mv $1/plugins/$2-*.jar $1/old-jars/ 2>/dev/null; cp $T/$2-$3.jar $1/plugins/ && chown --reference=$1/plugins $1/plugins/$2-$3.jar; }
for v in $GAME; do
  V=$P/$v; put $V FinalityBans 1.4.1
  C=$V/plugins/FinalityBans/config.yml
  grep -q '^global-bans:' $C 2>/dev/null || cat >> $C <<'YML'

# Banned on ANY server (SpearMace, Diamond, FFA) = can't join this one either. The hub stays open.
global-bans:
  enabled: true
  kick-message: "&c&lYou are banned from the Finality network\n\n&7Reason: &f{reason}\n&7Length: &f{length}\n\n&7Appeal in our Discord or buy an unban in the hub."
YML
done
put $HUB FinalityHub 1.7.1
C=$HUB/plugins/FinalityHub/config.yml
grep -q '^  global:' $C || sed -i '/^banned:/a\  global: true               # banned on any server = blocked from every server (hub stays open)' $C
cat > /usr/local/bin/finality-hub-bans <<'SH'
#!/bin/bash
# Copies each server's banned-players.json to the hub (plugins/FinalityHub/bans/) and to every game server
# (plugins/FinalityBans/global/) every 5s, so a ban on one server applies network-wide (hub stays open).
P=/var/lib/pterodactyl/volumes
SRC="smp:9b618852-57d9-4326-b2ae-506798142a97 diamond:71ff3aec-d103-4466-a9cd-58c06500b906 ffa:7bf900c2-aa97-4fcf-a0a3-78d93c283de9"
DST="$P/273057c1-36c0-4367-9a19-cbb3c3d42bb3/plugins/FinalityHub/bans"
for m in $SRC; do DST="$DST $P/${m#*:}/plugins/FinalityBans/global"; done
while true; do
  for D in $DST; do
    [ -d "$(dirname $D)" ] || continue
    mkdir -p $D && chown --reference=$(dirname $D) $D
    for m in $SRC; do
      S=$P/${m#*:}/banned-players.json; O=$D/${m%%:*}.json
      [ -f "$S" ] || continue
      cmp -s "$S" "$O" || { cp "$S" "$O.tmp" && chown --reference=$D "$O.tmp" && mv "$O.tmp" "$O"; }
    done
  done
  sleep 5
done
SH
chmod +x /usr/local/bin/finality-hub-bans && systemctl restart finality-hub-bans && sleep 7
echo "✅ sync: $(systemctl is-active finality-hub-bans)"
for v in $GAME 273057c1-36c0-4367-9a19-cbb3c3d42bb3; do V=$P/$v; echo "  ${v:0:8}: $(ls $V/plugins | grep -E '^Finality(Bans|Hub)-') | lists: $(ls $V/plugins/FinalityBans/global $V/plugins/FinalityHub/bans 2>/dev/null | grep json | tr '\n' ' ')"; done
echo "➡ Restart Hub, then SpearMace, Diamond, FFA."
