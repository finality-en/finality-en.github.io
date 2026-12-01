#!/bin/bash
set -e
P=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins
curl -fsSL https://raw.githubusercontent.com/finality-en/finality-en.github.io/7a03cad/downloads/FinalityAdvent-2.0.0.jar -o /tmp/FinalityAdvent-2.0.0.jar
echo "b0c04391f405049e33eec7005ae8f4b84102bcd17baeb3445ef2ceb16bd73657  /tmp/FinalityAdvent-2.0.0.jar" | sha256sum -c -
mkdir -p $P/../old-jars; mv $P/FinalityAdvent-*.jar $P/../old-jars/ 2>/dev/null || true
# a v1 config would block the new loot table: keep it as a backup so v2 writes its own
[ -f $P/FinalityAdvent/config.yml ] && mv $P/FinalityAdvent/config.yml $P/FinalityAdvent/config.yml.v1-$(date +%s) || true
cp /tmp/FinalityAdvent-2.0.0.jar $P/ && chown --reference=$P $P/FinalityAdvent-2.0.0.jar
grep -q 'vip_rank_voucher:' $P/FinalityChallenges/config.yml && echo "rank vouchers: OK" || echo "!! rank vouchers missing - run the rank-vouchers.py command first"
ls $P | grep -i advent
echo "Restart the SMP to load it, then /calendar"
