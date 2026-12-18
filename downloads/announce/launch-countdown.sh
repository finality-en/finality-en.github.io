#!/usr/bin/env bash
# Web box: launch-day posts. 12:45 "15 minutes" (no ping), 12:55 "5 minutes" (@everyone), 13:00 "Diamond SMP is open" (@everyone),
# 13:01 the full launch info post (no ping now - the 13:00 one already pinged). Uses the existing webhook + post.py.
set -e
H=${H:?set H}; D=/opt/finality/announce; R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/announce
[ -f $D/post.py ] && [ -f $D/webhook ] || { echo "announce system not installed on this box"; exit 1; }
add() {
  curl -fsSL "$R/$1.md" -o $D/$1.md.new && echo "$3  $D/$1.md.new" | sha256sum -c --quiet && mv $D/$1.md.new $D/$1.md
  cat > /etc/systemd/system/finality-announce-$1.timer <<UNIT
[Unit]
Description=Post the $1 announcement
[Timer]
OnCalendar=$2 Europe/London
Persistent=true
Unit=finality-announce@$1.service
[Install]
WantedBy=timers.target
UNIT
  systemctl daemon-reload; systemctl enable --now finality-announce-$1.timer >/dev/null; systemctl restart finality-announce-$1.timer
  echo "scheduled: $1 at $2 UK"
}
add countdown15 "2026-12-19 12:45:00" b0784aab74fbe9c5c2f3c5978a6aaa2fc37f91bc36bc8c670b9432043bb177a1
add countdown5 "2026-12-19 12:55:00" c9a2d04935918312581c8d58f646440a619db1e3d51c958190cf31c02830a26c
add released "2026-12-19 13:00:00" 83e8c9ef650d1654a475d05a397e727cc939cc5aa45c7e256b37c73cbdcf8ca4
add launch "2026-12-19 13:01:00" 5b1e26c79fcf2e2206f6952f6a0cc6d263d13f855ba96981f64c35e68ede508b
systemctl list-timers --all --no-pager | grep -i announce
