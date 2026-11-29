#!/bin/bash
# FinalityItems 1.8.6: riptide weather-mod guard + MEDIA tag follows /nick colours.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
J=FinalityItems-1.8.6.jar; S=e982d1651c5f9d84c0eb7b98cb9c6cf444898f2121084cd499733c26164835bf
T=$(mktemp -d); curl -fsSL "$R/$J" -o "$T/$J" && echo "$S  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
mkdir -p $V/old-jars; for o in $P/FinalityItems-*.jar; do [ -f "$o" ] && mv "$o" $V/old-jars/; done
cp "$T/$J" $P/ && chown --reference=$P $P/$J && echo "✅ $J installed - restart the SMP"
