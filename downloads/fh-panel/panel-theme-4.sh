#!/bin/bash
# Finality Hosting panel theme installer (Pterodactyl 1.15.2)
set -e
P=/var/www/pterodactyl
URL=https://raw.githubusercontent.com/finality-en/finality-en.github.io/e0b39ea/downloads/fh-panel/fh-panel-theme-4.tgz
SHA=ec25c9e3f6a8e8daf72a9dcc83d34321d0fb57a31463be6eaf830c24157e4ca1
TS=$(date +%Y%m%d-%H%M)
BK=/root/panel-backup-$TS.tgz
cd "$P"
echo "== 1/5 backup -> $BK"
tar czf "$BK" resources/scripts resources/views/templates tailwind.config.js public/assets public/favicons .env
echo "== 2/5 download + verify theme"
curl -fsSL "$URL" -o /tmp/fh-panel-theme.tgz
echo "$SHA  /tmp/fh-panel-theme.tgz" | sha256sum -c -
tar xzf /tmp/fh-panel-theme.tgz -C "$P"
echo "== 3/5 build tools"
if ! node -v 2>/dev/null | grep -qE '^v(2[2-9]|[3-9][0-9])'; then
  curl -fsSL https://deb.nodesource.com/setup_22.x | bash - >/dev/null
  apt-get install -y nodejs >/dev/null
fi
command -v yarn >/dev/null || npm i -g yarn >/dev/null
echo "node $(node -v), yarn $(yarn -v)"
echo "== 4/5 build (takes a few minutes)"
yarn install --frozen-lockfile --silent
if ! NODE_OPTIONS=--max-old-space-size=4096 yarn build:production; then
  echo "BUILD FAILED - restoring previous panel files"
  tar xzf "$BK" -C "$P"
  exit 1
fi
echo "== 5/5 name + caches"
if grep -q '^APP_NAME=' .env; then sed -i 's/^APP_NAME=.*/APP_NAME="Finality Hosting"/' .env; else echo 'APP_NAME="Finality Hosting"' >> .env; fi
chown -R www-data:www-data "$P/public" "$P/storage" "$P/bootstrap/cache"
sudo -u www-data php artisan optimize:clear >/dev/null
echo "DONE. Backup: $BK"
