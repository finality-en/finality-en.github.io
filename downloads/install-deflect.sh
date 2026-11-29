#!/bin/bash
# FFA: lets players hit wind charges / pearls / fireballs back inside WorldGuard arenas. Restart the FFA after.
F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
curl -fsSL "$R/FinalityDeflect-1.0.0.jar" -o /tmp/FinalityDeflect-1.0.0.jar && echo "7a5375323c08a8f3a4acca16555d193d959b7c205f034f4f8e57100598fa8a33  /tmp/FinalityDeflect-1.0.0.jar" | sha256sum -c --quiet - || { echo "❌ download/checksum failed"; exit 1; }
cp /tmp/FinalityDeflect-1.0.0.jar $F/ && chown --reference=$F $F/FinalityDeflect-1.0.0.jar && echo "✅ FinalityDeflect installed on the FFA - restart the FFA"
