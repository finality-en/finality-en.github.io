#!/bin/bash
# FinalityWebStats 1.1.0 (End City elytra leaderboard) on SpearMace SMP
set -u
P=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins
cd /tmp && curl -fsSLo FinalityWebStats-1.1.0.jar https://raw.githubusercontent.com/finality-en/finality-en.github.io/f861ac1/downloads/FinalityWebStats-1.1.0.jar && echo "4a75d474cbba28bf07d6f30c2e48c4a68667e8239d2b6c1b579375f82173e855  FinalityWebStats-1.1.0.jar" | sha256sum -c || exit 1
mkdir -p $P/../plugins-disabled; OWN=$(stat -c %u:%g $P)
for j in $P/FinalityWebStats*.jar; do [ -e "$j" ] && mv "$j" $P/../plugins-disabled/; done
cp FinalityWebStats-1.1.0.jar $P/ && chown $OWN $P/FinalityWebStats-1.1.0.jar && ls $P | grep -i webstats
echo "DONE - restart SpearMace SMP"
