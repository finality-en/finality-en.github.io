#!/bin/bash
# Installs helper-mute.sk (/hmute max 60 min, /hunmute own mutes only) on SpearMace + Diamond.
T=$(mktemp -d); curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/skript/helper-mute.sk" -o $T/h.sk && echo "411b0a3748f5fa785b09b015735889cef1df5671576854f3416026a071bdaf76  $T/h.sk" | sha256sum -c --quiet - || { echo "❌ download/checksum failed"; exit 1; }
for v in 9b618852-57d9-4326-b2ae-506798142a97:SpearMace 71ff3aec-d103-4466-a9cd-58c06500b906:Diamond; do
  D=/var/lib/pterodactyl/volumes/${v%%:*}/plugins/Skript/scripts
  [ -d $D ] || { echo "❌ ${v##*:}: no Skript scripts folder"; continue; }
  cp $T/h.sk $D/helper-mute.sk && chown --reference=$D $D/helper-mute.sk && echo "✅ ${v##*:}: helper-mute.sk installed"
done
echo "➡ In BOTH consoles: sk reload helper-mute"
