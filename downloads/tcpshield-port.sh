#!/usr/bin/env bash
# Opens a game port ONLY to TCPShield (everyone else is dropped), survives reboots, refreshes the list every 6h.
#   bash tcpshield-port.sh 25590        (add more ports later: bash tcpshield-port.sh 25590 25591)
# Works with Docker/Pterodactyl (rules go in DOCKER-USER, which Docker never flushes). Only touches the ports you name.
set -u
[ $# -ge 1 ] || { echo "usage: $0 <port> [port...]"; exit 1; }
for p in "$@"; do [[ "$p" =~ ^[0-9]{2,5}$ ]] || { echo "bad port $p"; exit 1; }; done
D=/usr/local/lib/finality; mkdir -p $D
LIST=$D/tcpshield-v4.txt; TMP=$(mktemp)
curl -fsSL --max-time 20 https://tcpshield.com/v4 -o $TMP || { echo "❌ couldn't download the TCPShield IP list - nothing changed"; exit 1; }
grep -E '^[0-9]{1,3}(\.[0-9]{1,3}){3}/[0-9]{1,2}$' $TMP > $TMP.ok
N=$(wc -l < $TMP.ok)
[ "$N" -ge 5 ] || { echo "❌ TCPShield list looks wrong ($N ranges) - nothing changed"; exit 1; }
cp $TMP.ok $LIST; echo "✅ TCPShield list: $N ranges"
# remember the ports for the reboot/refresh job
touch $D/tcpshield-ports; for p in "$@"; do grep -qx "$p" $D/tcpshield-ports || echo "$p" >> $D/tcpshield-ports; done
cat > $D/tcpshield-apply.sh <<'APPLY'
#!/usr/bin/env bash
# (re)builds the TCPShield-only rules for every port in tcpshield-ports
D=/usr/local/lib/finality; LIST=$D/tcpshield-v4.txt
curl -fsSL --max-time 20 https://tcpshield.com/v4 -o $LIST.new && [ "$(grep -cE '^[0-9.]+/[0-9]+$' $LIST.new)" -ge 5 ] && mv $LIST.new $LIST; rm -f $LIST.new
iptables -N DOCKER-USER 2>/dev/null
iptables -N TCPSHIELD 2>/dev/null; iptables -F TCPSHIELD
while read -r c; do [ -n "$c" ] && iptables -A TCPSHIELD -s "$c" -j RETURN; done < $LIST
iptables -A TCPSHIELD -j DROP
while read -r p; do
  [ -n "$p" ] || continue
  for chain in DOCKER-USER INPUT; do
    iptables -C $chain -p tcp -m conntrack --ctorigdstport $p -j TCPSHIELD 2>/dev/null || iptables -I $chain 1 -p tcp -m conntrack --ctorigdstport $p -j TCPSHIELD
  done
  command -v ufw >/dev/null && ufw status | grep -q "Status: active" && { ufw status | grep -qE "^$p/tcp" || ufw allow $p/tcp >/dev/null; }
done < $D/tcpshield-ports
APPLY
chmod +x $D/tcpshield-apply.sh
bash $D/tcpshield-apply.sh && echo "✅ rules applied for: $(paste -sd, $D/tcpshield-ports)"
cat > /etc/systemd/system/tcpshield-ports.service <<UNIT
[Unit]
Description=Finality - game ports only reachable through TCPShield
After=docker.service network-online.target
Wants=network-online.target
[Service]
Type=oneshot
ExecStart=$D/tcpshield-apply.sh
[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload && systemctl enable tcpshield-ports.service >/dev/null 2>&1 && echo "✅ re-applied automatically after every reboot"
( crontab -l 2>/dev/null | grep -v tcpshield-apply.sh; echo "17 */6 * * * $D/tcpshield-apply.sh >/dev/null 2>&1" ) | crontab - && echo "✅ TCPShield list refreshed every 6 hours"
echo; echo "== check:"; iptables -S DOCKER-USER | grep TCPSHIELD; echo "  TCPSHIELD chain: $(iptables -S TCPSHIELD | grep -c RETURN) allowed ranges, then DROP"
