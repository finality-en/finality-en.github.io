#!/bin/bash
# Stops the CMI StoreSale schedule in N hours (default 32): bash storesale-stop-at.sh [hours]
H=${1:-32}
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
mkdir -p /usr/local/lib/finality && curl -fsSL "$R/storesale-stop.py" -o /usr/local/lib/finality/storesale-stop.py && echo "164eb2958742ecd1cfdb09cb33338fec9ba18d6cb55d647aa63b2ab853f1dbac  /usr/local/lib/finality/storesale-stop.py" | sha256sum -c --quiet - || { echo "❌ download/checksum failed"; exit 1; }
systemctl stop finality-storesale-stop.timer 2>/dev/null; systemctl reset-failed finality-storesale-stop.service 2>/dev/null
systemd-run --quiet --unit=finality-storesale-stop --on-active=${H}h /usr/bin/python3 /usr/local/lib/finality/storesale-stop.py && \
echo "✅ StoreSale stops at $(date -d "+${H} hours" '+%a %d %b %H:%M') ($(systemctl list-timers finality-storesale-stop.timer --no-legend | awk '{print $1, $2, $3}'))"
echo "Cancel: systemctl stop finality-storesale-stop.timer   ·   Result later: journalctl -u finality-storesale-stop"
