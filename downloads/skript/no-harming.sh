#!/bin/bash
# Installs no-harming.sk on Diamond SMP.
D=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins/Skript/scripts; T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/skript/no-harming.sk" -o $T/n.sk && echo "8497c1ad1dfd3aa16a83de0138c9909c9c0267c302428dbe746371f7edebd528  $T/n.sk" | sha256sum -c --quiet - || { echo "❌ download/checksum failed"; exit 1; }
cp $T/n.sk $D/no-harming.sk && chown --reference=$D $D/no-harming.sk && echo "✅ Diamond: no-harming.sk installed"
echo "➡ Diamond console: sk reload no-harming"
