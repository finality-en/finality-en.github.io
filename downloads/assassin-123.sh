#!/bin/bash
# finality-classes 1.23.0 — Assassin buff: permanent Speed I, Backstab +30% (wider angle), Execute +25% on
# players under 30% health, Smoke Bomb (vanish + Speed III below 4 hearts, 60s cooldown), 5s vanish on kill.
# Backs up the class configs, swaps the jar. Restart after — the config updates itself on start.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
J=finality-classes-1.23.0.jar; SUM=f1727d4cf61e13022f1f18815a441d9ad6baef89d40af451bfa51c8d0c5f1077
T=$(mktemp -d)
curl -fsSL "$R/$J" -o "$T/$J" && echo "$SUM  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
B=$V/old-jars/classes-config-$(date +%Y%m%d-%H%M); mkdir -p "$B" && cp -a $P/finality-classes/*.yml "$B"/ && echo "✅ configs backed up to $B"
for o in $P/finality-classes-*.jar; do [ -f "$o" ] && mv "$o" $V/old-jars/; done
cp "$T/$J" $P/ && chown --reference=$P $P/$J && echo "✅ $J installed — restart the SMP"
