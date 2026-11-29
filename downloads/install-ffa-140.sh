#!/bin/bash
# FinalityFFA 1.4.0: two-column top-20 hologram rows for kills / K/D / best streak (+ spawn on join, kit refill, no drops).
F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9; P=$F/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
curl -fsSL "$R/FinalityFFA-1.4.0.jar" -o /tmp/FinalityFFA-1.4.0.jar && echo "86eb969f6a4aedb00ec0a6752a82fe5785f94883b854074213ad4dff88746724  /tmp/FinalityFFA-1.4.0.jar" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
mkdir -p $F/old-jars; for o in $P/FinalityFFA-*.jar; do [ -f "$o" ] && mv "$o" $F/old-jars/; done
cp /tmp/FinalityFFA-1.4.0.jar $P/ && chown --reference=$P $P/FinalityFFA-1.4.0.jar && echo "✅ FinalityFFA 1.4.0 installed (old jar in old-jars/) - restart the FFA"
