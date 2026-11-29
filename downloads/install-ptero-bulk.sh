#!/bin/bash
# Adds a "Bulk" button next to the Pterodactyl console input (send many commands at once).
# Undo: bash install-ptero-bulk.sh --remove     (panel updates also remove it - just run this again after updating)
set -e
P=$(for d in /var/www/pterodactyl /var/www/panel /var/www/html /srv/pterodactyl; do [ -f "$d/artisan" ] && [ -f "$d/resources/views/templates/wrapper.blade.php" ] && echo $d && break; done)
[ -n "$P" ] || { echo "❌ Pterodactyl panel not found on this machine (looked in /var/www/*). Is the panel on another server?"; exit 1; }
W=$P/resources/views/templates/wrapper.blade.php; OWN=$(stat -c %U:%G $P/public)
if [ "$1" = "--remove" ]; then sed -i '/finality-bulk-console/d' $W; rm -f $P/public/finality-bulk-console.js; (cd $P && php artisan view:clear >/dev/null); echo "✅ removed"; exit 0; fi
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
curl -fsSL "$R/ptero-bulk-console.js" -o /tmp/fbc.js && echo "d4a727351528f9faa28eb9a6bb9accf499d61951129a60d135a52f643d1d1936  /tmp/fbc.js" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
install -o ${OWN%%:*} -g ${OWN##*:} -m 644 /tmp/fbc.js $P/public/finality-bulk-console.js
cp -n $W $W.bak-finality
sed -i '/finality-bulk-console/d' $W
grep -q '</body>' $W || { echo "❌ no </body> in $W - nothing injected"; exit 1; }
sed -i 's#</body>#    <script src="/finality-bulk-console.js?v=d4a72735" defer></script>\n</body>#' $W
(cd $P && php artisan view:clear >/dev/null)
echo "✅ Bulk button added to the panel console ($P). Refresh the panel page (Ctrl+F5)."
