#!/bin/bash
# Turns off Docker's userland-proxy so Velocity <-> servers traffic goes straight through the kernel
# (no docker-proxy copy per packet). Restarts Docker: EVERY server on the box stops briefly; the ones
# that were running are started again automatically. Backs up daemon.json first.
set -e
D=/etc/docker/daemon.json; B=/root/docker-daemon.json.bak-$(date +%F-%H%M)
mapfile -t RUN < <(docker ps --format '{{.Names}}' | grep -E '^[0-9a-f]{8}-[0-9a-f]{4}-' || true)
echo "Running servers that will be restarted: ${#RUN[@]}"
echo "⚠ Starting in 10s - Ctrl+C to cancel"; sleep 10
[ -f $D ] && cp -p $D $B || echo '{}' > $B
python3 - $D <<'PY'
import json,sys,os
f=sys.argv[1]
d=json.load(open(f)) if os.path.exists(f) and open(f).read().strip() else {}
d["userland-proxy"]=False
json.dump(d,open(f,"w"),indent=2)
PY
python3 -m json.tool $D >/dev/null || { cp -p $B $D; echo "❌ bad daemon.json - restored, nothing changed"; exit 1; }
systemctl stop wings
systemctl restart docker
sleep 3
for c in "${RUN[@]}"; do docker start "$c" >/dev/null 2>&1 && echo "  ▶ started ${c:0:8}" || echo "  ❌ couldn't start ${c:0:8}"; done
systemctl start wings
systemctl is-active --quiet stars-voice-lock 2>/dev/null && systemctl restart stars-voice-lock || true
sleep 20
echo "== result"
echo "userland-proxy: $(python3 -c "import json;print(json.load(open('$D')).get('userland-proxy'))") | docker-proxy processes: $(pgrep -c docker-proxy || echo 0) | wings: $(systemctl is-active wings)"
for c in "${RUN[@]}"; do echo "  ${c:0:8}: $(docker inspect -f '{{.State.Status}}' $c 2>/dev/null)"; done
echo "➡ Check the panel: every server should be online again. If one isn't, press Start on it."
echo "↩ Undo: cp $B $D && systemctl stop wings && systemctl restart docker && systemctl start wings (then start servers)"
