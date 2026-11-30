#!/bin/bash
set -e
P=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins
curl -fsSL https://raw.githubusercontent.com/finality-en/finality-en.github.io/698ff14/downloads/MaceGuard-1.0.0.jar -o /tmp/MaceGuard-1.0.0.jar
echo "de7eedf3d070001f74b21b02407fc6f2727441f5b72a534110ebaa2ec25ad0d5  /tmp/MaceGuard-1.0.0.jar" | sha256sum -c -
cp /tmp/MaceGuard-1.0.0.jar $P/ && chown --reference=$P $P/MaceGuard-1.0.0.jar
ls -la $P | grep -i maceguard
echo "Installed. Restart the SMP to load it."
