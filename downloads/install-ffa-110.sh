#!/bin/bash
# FinalityFFA 1.1.0: killer gets their whole kit back (own layout) on every kill; nothing drops when someone dies.
F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9; P=$F/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
curl -fsSL "$R/FinalityFFA-1.1.0.jar" -o /tmp/FinalityFFA-1.1.0.jar && echo "70cb3cdfb2012da4d1a3ac33bf0be1cf96e72bcb563683f52ef4dbb46b8d6126  /tmp/FinalityFFA-1.1.0.jar" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
mkdir -p $F/old-jars; for o in $P/FinalityFFA-*.jar; do [ -f "$o" ] && mv "$o" $F/old-jars/; done
cp /tmp/FinalityFFA-1.1.0.jar $P/ && chown --reference=$P $P/FinalityFFA-1.1.0.jar && echo "✅ FinalityFFA 1.1.0 installed (old jar in old-jars/) - restart the FFA"
