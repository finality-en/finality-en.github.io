#!/bin/bash
# FinalityFFA 1.5.0: hunger never drops in FFA (Lunge works) + everything from 1.4.0.
F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9; P=$F/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
curl -fsSL "$R/FinalityFFA-1.5.0.jar" -o /tmp/FinalityFFA-1.5.0.jar && echo "42a8900754a5473353b5d1d0d5e7e4dfd69205dfe4f6a7314e725a3f36fc3749  /tmp/FinalityFFA-1.5.0.jar" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
mkdir -p $F/old-jars; for o in $P/FinalityFFA-*.jar; do [ -f "$o" ] && mv "$o" $F/old-jars/; done
cp /tmp/FinalityFFA-1.5.0.jar $P/ && chown --reference=$P $P/FinalityFFA-1.5.0.jar && echo "✅ FinalityFFA 1.5.0 installed (old jar in old-jars/) - restart the FFA"
