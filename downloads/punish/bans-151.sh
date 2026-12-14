#!/bin/bash
# FinalityBans 1.5.1 (diagnostic message for "can't mute") on Diamond + FFA + SpearMace
T=$(mktemp -d); curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/FinalityBans-1.5.1.jar" -o $T/b.jar && echo "51ac4cd732b11b70ce5cbbd6ea29353d3f9e810ffbf18e58c8703f67b3ce1f7a  $T/b.jar" | sha256sum -c --quiet - || { echo "❌ download failed"; exit 1; }
for v in 9b618852-57d9-4326-b2ae-506798142a97 71ff3aec-d103-4466-a9cd-58c06500b906 7bf900c2-aa97-4fcf-a0a3-78d93c283de9; do V=/var/lib/pterodactyl/volumes/$v; mkdir -p $V/old-jars; mv $V/plugins/FinalityBans-*.jar $V/old-jars/ 2>/dev/null; cp $T/b.jar $V/plugins/FinalityBans-1.5.1.jar && chown --reference=$V/plugins $V/plugins/FinalityBans-1.5.1.jar && echo "✅ ${v:0:8}"; done
echo "➡ Restart the server you test on, then try /mute again as Mod"
