#!/bin/bash
# FinalityFFA 1.3.0: everyone starts at /spawn when they log in (+ kit refill on kill, no death drops, top-stat placeholders).
F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9; P=$F/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
curl -fsSL "$R/FinalityFFA-1.3.0.jar" -o /tmp/FinalityFFA-1.3.0.jar && echo "9ed7c9f66c8b8a20f1b3fbe64f012617c37ae148e33ec331f179578e05adbace  /tmp/FinalityFFA-1.3.0.jar" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
mkdir -p $F/old-jars; for o in $P/FinalityFFA-*.jar; do [ -f "$o" ] && mv "$o" $F/old-jars/; done
cp /tmp/FinalityFFA-1.3.0.jar $P/ && chown --reference=$P $P/FinalityFFA-1.3.0.jar && echo "✅ FinalityFFA 1.3.0 installed (old jar in old-jars/) - restart the FFA"
