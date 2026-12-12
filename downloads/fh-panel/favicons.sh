#!/bin/bash
set -e
P=/var/www/pterodactyl
cd "$P"
tar czf /root/panel-favicons-backup-$(date +%Y%m%d-%H%M).tgz public/favicons resources/views/templates/wrapper.blade.php resources/views/layouts/admin.blade.php
curl -fsSL https://raw.githubusercontent.com/finality-en/finality-en.github.io/6daf145/downloads/fh-panel/fh-favicons-1.tgz -o /tmp/fh-favicons.tgz
echo "2bfb6b143db06b3c69d1f9dad880b396a98b850ebc88990f34cf93737f69cb6d  /tmp/fh-favicons.tgz" | sha256sum -c -
tar xzf /tmp/fh-favicons.tgz -C "$P"
for f in resources/views/templates/wrapper.blade.php resources/views/layouts/admin.blade.php; do
  sed -i -E 's#(/favicons/[A-Za-z0-9._-]+\.(png|ico|svg|json|xml))(\?v=[a-z0-9]+)?#\1?v=fh2#g' "$f"
done
grep -o '/favicons/[^"]*' resources/views/layouts/admin.blade.php | head -3
chown -R www-data:www-data public/favicons
sudo -u www-data php artisan view:clear >/dev/null
echo "DONE"
