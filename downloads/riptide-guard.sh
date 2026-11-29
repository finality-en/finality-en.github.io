#!/bin/bash
# FinalityItems 1.8.1: blocks Riptide from client-side weather mods (pulls the player back if they launch while dry).
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
J=FinalityItems-1.8.1.jar; S=34d7ed2256f5aa6a2b596c0c850b0fe7893d5cb4bad07a807e12c2fa018ebf66
T=$(mktemp -d); curl -fsSL "$R/$J" -o "$T/$J" && echo "$S  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
mkdir -p $V/old-jars; for o in $P/FinalityItems-*.jar; do [ -f "$o" ] && mv "$o" $V/old-jars/; done
cp "$T/$J" $P/ && chown --reference=$P $P/$J && echo "✅ $J installed - restart the SMP"
