#!/bin/bash
# Moon Sword Diamond -> SpearMace (12 dmg on SpearMace). Backs up first.
P=/var/lib/pterodactyl/volumes; D=$P/71ff3aec-d103-4466-a9cd-58c06500b906/plugins; S=$P/9b618852-57d9-4326-b2ae-506798142a97/plugins
B=/root/moon-sword-$(date +%F-%H%M); T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/moon/copy.py" -o $T/c.py && echo "767994ee351a3c6f35d3ff3940115eff665a410436d04e86b340ef840a4b6bc1  $T/c.py" | sha256sum -c --quiet - || { echo "❌ download/checksum failed"; exit 1; }
python3 -I $T/c.py $D $S $B && chown -R --reference=$S $S/Nexo/items $S/Nexo/pack $S/FinalityBosses/config.yml
echo "Backup: $B"
echo "➡ SpearMace console: nexo reload all   then   fboss reload"
echo "➡ Get one: nexo give <player> moon_sword"
