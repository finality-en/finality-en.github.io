#!/usr/bin/env bash
# FinalityTransfer 2.2.0 on FFA: /ffa on the FFA server goes to the FFA plugin (join, leave, regen...), not a reconnect.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9/plugins
JAR=FinalityTransfer-2.2.0.jar
B=/root/plugin-backup-ffa-$(date +%Y%m%d-%H%M); mkdir -p "$B"
curl -fsSLo /tmp/$JAR "https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/transfer/$JAR"
echo "14c331ad6d374d4dee1119155d364dc60491e7b0cdbacc428a0156f8c6e3a5fb  /tmp/$JAR" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityTransfer-*.jar; do [ -e "$f" ] && mv "$f" "$B/"; done
install -m 644 -o "$U" -g "$G" /tmp/$JAR "$P/$JAR" && echo "installed $JAR - restart FFA"
