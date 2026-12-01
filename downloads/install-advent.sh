#!/bin/bash
set -e
P=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins
curl -fsSL https://raw.githubusercontent.com/finality-en/finality-en.github.io/f1fb31e/downloads/FinalityAdvent-1.0.0.jar -o /tmp/FinalityAdvent-1.0.0.jar
echo "8ac9ab6aafcea6dcfe6cd1c0189e48ab5fb243dc3175427e4053b3a1c2feeca6  /tmp/FinalityAdvent-1.0.0.jar" | sha256sum -c -
cp /tmp/FinalityAdvent-1.0.0.jar $P/ && chown --reference=$P $P/FinalityAdvent-1.0.0.jar
echo "== Installed:"; ls $P | grep -i advent
echo "== Nexo ids for the Day 25 mystery pool (santa_hat / frostfang must match):"
grep -rhoE '^[a-z0-9_]*(santa|frost)[a-z0-9_]*:' $P/Nexo/items/ 2>/dev/null | sort -u || true
echo "Restart the SMP to load it, then /calendar"
