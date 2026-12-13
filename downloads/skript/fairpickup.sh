#!/bin/bash
# Installs fairpickup.sk (/pickupreset) on SpearMace + Diamond.
T=$(mktemp -d); curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/skript/fairpickup.sk" -o $T/f.sk && echo "dfb2718540c1960d92b90fec98047ed8fabe933ecf91239cca459de9f7187567  $T/f.sk" | sha256sum -c --quiet - || { echo "❌ download/checksum failed"; exit 1; }
for v in 9b618852-57d9-4326-b2ae-506798142a97:SpearMace 71ff3aec-d103-4466-a9cd-58c06500b906:Diamond; do
  D=/var/lib/pterodactyl/volumes/${v%%:*}/plugins/Skript/scripts
  [ -d $D ] || { echo "❌ ${v##*:}: no Skript scripts folder"; continue; }
  cp $T/f.sk $D/fairpickup.sk && chown --reference=$D $D/fairpickup.sk && echo "✅ ${v##*:}: fairpickup.sk installed"
done
echo "➡ In BOTH consoles: sk reload fairpickup"
