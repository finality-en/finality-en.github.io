#!/bin/bash
# FinalityHub 1.7.0 (banned players stay in the hub) + finality-hub-bans sync service.
P=/var/lib/pterodactyl/volumes; HUB=$P/273057c1-36c0-4367-9a19-cbb3c3d42bb3
J=FinalityHub-1.7.0.jar; T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/$J" -o $T/$J && echo "fe738fcf56f00cb3bb75be7174f5a1e5c02d41c45863798d11b738a228835f2d  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
mkdir -p $HUB/old-jars; mv $HUB/plugins/FinalityHub-*.jar $HUB/old-jars/ 2>/dev/null
cp $T/$J $HUB/plugins/ && chown --reference=$HUB/plugins $HUB/plugins/$J
C=$HUB/plugins/FinalityHub/config.yml
if [ -f $C ] && ! grep -q '^banned:' $C; then cp -p $C $C.bak-170; cat >> $C <<'YML'

# Banned players stay in the hub (bans synced from each server into plugins/FinalityHub/bans/<server id>.json).
banned:
  enabled: true
  appeal-url: "https://discord.gg/tmEXFTuJkz"
  unban-url: "https://store.finalitymc.org/"
  chat-tag: true             # BANNED in front of their chat messages
  tag: "&c&lBANNED &r"
YML
fi
cat > /usr/local/bin/finality-hub-bans <<'SH'
#!/bin/bash
# Copies each server's banned-players.json into the hub (plugins/FinalityHub/bans/<selector id>.json) every 5s.
P=/var/lib/pterodactyl/volumes; D=$P/273057c1-36c0-4367-9a19-cbb3c3d42bb3/plugins/FinalityHub/bans
while true; do
  mkdir -p $D && chown --reference=$D/.. $D
  for m in smp:9b618852-57d9-4326-b2ae-506798142a97 diamond:71ff3aec-d103-4466-a9cd-58c06500b906 ffa:7bf900c2-aa97-4fcf-a0a3-78d93c283de9; do
    S=$P/${m#*:}/banned-players.json; O=$D/${m%%:*}.json
    [ -f "$S" ] || continue
    cmp -s "$S" "$O" || { cp "$S" "$O.tmp" && chown --reference=$D "$O.tmp" && mv "$O.tmp" "$O"; }
  done
  sleep 5
done
SH
chmod +x /usr/local/bin/finality-hub-bans
cat > /etc/systemd/system/finality-hub-bans.service <<'UNIT'
[Unit]
Description=Sync server bans into the Finality hub
After=network.target
[Service]
ExecStart=/usr/local/bin/finality-hub-bans
Restart=always
[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload && systemctl enable --now finality-hub-bans >/dev/null 2>&1 && systemctl restart finality-hub-bans
sleep 2
echo "✅ Hub: $J | sync: $(systemctl is-active finality-hub-bans) | synced: $(ls $HUB/plugins/FinalityHub/bans 2>/dev/null | tr '\n' ' ')"
echo "➡ Restart the Hub."
