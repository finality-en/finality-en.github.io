#!/bin/bash
# FinalityItems 1.7.6: Demon Wings keep their stats on Nexo armour (Glacier set) after relog / dimension change.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
J=FinalityItems-1.7.6.jar; SUM=1cc0eb9bf1f8bc1570a45b081bf2b5a2642ee8cb41a0013cb569d17fb6677d95
T=$(mktemp -d); curl -fsSL "$R/$J" -o "$T/$J" && echo "$SUM  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
mkdir -p $V/old-jars; for o in $P/FinalityItems-*.jar; do [ -f "$o" ] && mv "$o" $V/old-jars/; done
cp "$T/$J" $P/ && chown --reference=$P $P/$J && echo "✅ $J installed - restart the SMP"
