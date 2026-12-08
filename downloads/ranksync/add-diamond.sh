#!/bin/bash
# Adds Diamond SMP to the SMP -> rank sync (same as FFA).
set -u
FFA=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9/plugins
DIA=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
J=$(ls $FFA/FinalityRankSync*.jar 2>/dev/null | head -1); [ -n "$J" ] || { echo "FinalityRankSync jar not found on FFA"; exit 1; }
cp "$J" $DIA/ && chown $(stat -c %u:%g $DIA) $DIA/$(basename "$J") && echo "installed $(basename "$J") on Diamond"
cd /tmp && curl -fsSLo rank-sync.py https://raw.githubusercontent.com/finality-en/finality-en.github.io/e22067b/downloads/ranksync/rank-sync.py && echo "ea344bcd0b5a04ef8b28bde93f93493b14536a1702816b9585c643378ea8b954  rank-sync.py" | sha256sum -c || exit 1
cp -p /usr/local/lib/finality/rank-sync.py /usr/local/lib/finality/rank-sync.py.bak-diamond && install -m 755 rank-sync.py /usr/local/lib/finality/rank-sync.py && echo "rank-sync.py updated (FFA + Diamond)"
echo "NEXT: restart Diamond, then run: python3 /usr/local/lib/finality/rank-sync.py"
