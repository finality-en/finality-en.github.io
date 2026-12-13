#!/bin/bash
# Finality network tuning: BBR + fq, no slow-start after idle, bigger buffers/backlog (persistent),
# hub backend compression off, Velocity compression level 4 + TCP fast open. Backs up everything first.
set -e
P=/var/lib/pterodactyl/volumes; HUB=$P/273057c1-36c0-4367-9a19-cbb3c3d42bb3; VEL=$P/eab5802e-8119-4151-82d7-209c8df36f09
NIC=$(ip route show default | awk '{print $5; exit}')
B=/root/net-backup-$(date +%F-%H%M); mkdir -p $B
sysctl -a 2>/dev/null | grep -E '^net\.(ipv4\.tcp_|core\.)' > $B/sysctl-before.txt
tc qdisc show dev $NIC > $B/qdisc-before.txt
cp -p $HUB/server.properties $B/hub-server.properties; cp -p $VEL/velocity.toml $B/velocity.toml
# --- kernel (applies now, survives reboots) ---
modprobe tcp_bbr; echo tcp_bbr > /etc/modules-load.d/finality-bbr.conf
cat > /etc/sysctl.d/99-finality-net.conf <<'S'
# Finality: low-latency game traffic
net.core.default_qdisc = fq
net.ipv4.tcp_congestion_control = bbr
net.ipv4.tcp_slow_start_after_idle = 0
net.ipv4.tcp_notsent_lowat = 131072
net.ipv4.tcp_mtu_probing = 1
net.ipv4.tcp_fastopen = 3
net.core.rmem_max = 16777216
net.core.wmem_max = 16777216
net.ipv4.tcp_rmem = 4096 131072 16777216
net.ipv4.tcp_wmem = 4096 65536 16777216
net.core.netdev_max_backlog = 16384
net.ipv4.tcp_max_syn_backlog = 8192
S
sysctl -q -p /etc/sysctl.d/99-finality-net.conf
# rebuild the NIC's queues so they pick up fq (a sub-second blip, connections stay up)
tc qdisc replace dev $NIC root mq 2>/dev/null || true
# --- servers ---
sed -i 's/^network-compression-threshold=.*/network-compression-threshold=-1/' $HUB/server.properties
sed -i 's/^compression-level = .*/compression-level = 4/; s/^tcp-fast-open = .*/tcp-fast-open = true/' $VEL/velocity.toml
echo "✅ Backup: $B"
echo "   congestion: $(sysctl -n net.ipv4.tcp_congestion_control) | qdisc: $(tc qdisc show dev $NIC | awk 'NR==2{print $2}') | slow-start-after-idle: $(sysctl -n net.ipv4.tcp_slow_start_after_idle) | backlog: $(sysctl -n net.core.netdev_max_backlog)"
echo "   hub: $(grep ^network-compression-threshold $HUB/server.properties) | velocity: $(grep -E '^compression-level|^tcp-fast-open' $VEL/velocity.toml | tr '\n' ' ')"
echo "ℹ docker userland-proxy: $(grep -o '"userland-proxy"[^,}]*' /etc/docker/daemon.json 2>/dev/null || echo 'default (on)')"
echo "ℹ velocity servers:"; sed -n '/^\[servers\]/,/^try/p' $VEL/velocity.toml | grep '=' | grep -v '^try' | sed 's/[0-9]\{1,3\}\.[0-9]\{1,3\}\.[0-9]\{1,3\}\.[0-9]\{1,3\}/<ip>/'
echo "➡ Kernel tuning is live now. Restart the Hub + Velocity at a quiet moment (Velocity restart = everyone reconnects)."
echo "↩ Undo: rm /etc/sysctl.d/99-finality-net.conf /etc/modules-load.d/finality-bbr.conf && reboot, and copy the two configs back from $B"
