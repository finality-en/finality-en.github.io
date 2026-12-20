#!/bin/bash
# finality-classes-diamond 1.26.3 (Diamond only): class menu ability text shows your real config values
# (Berserker now says max 13 hearts, matching abilities.yml). Only change from 1.26.2. No config changes.
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins; T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/finality-classes-diamond-1.26.3.jar" -o $T/c.jar && echo "bc0b07406e7a55b468e6a489640090beeebe3cba33980c6b551ab66913d29a03  $T/c.jar" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
mkdir -p $P/../old-jars; mv $P/finality-classes-*.jar $P/../old-jars/ 2>/dev/null
cp $T/c.jar $P/finality-classes-diamond-1.26.3.jar && chown --reference=$P $P/finality-classes-diamond-1.26.3.jar && echo "✅ Diamond: finality-classes-diamond-1.26.3.jar installed (old jar moved to old-jars/)"
echo "➡ Restart Diamond."
