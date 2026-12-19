#!/usr/bin/env bash
# Fix the network player count in the server list / on the website.
# Cause: velocity.toml had ping-passthrough = "ALL", so the server-list ping (and
# mcsrvstat.us, which the site reads) showed ONE backend's count (SpearMace, via the
# try/forced server) instead of the whole proxy. Setting it to "DISABLED" makes
# Velocity report its own total (SpearMace + Diamond + FFA + hub). MiniMOTD keeps the MOTD.
set -e
V=/var/lib/pterodactyl/volumes/eab5802e-8119-4151-82d7-209c8df36f09
T=$V/velocity.toml
[ -f "$T" ] || { echo "velocity.toml not found at $T"; exit 1; }

echo "Before: $(grep -E '^ping-passthrough' "$T" || echo '(no ping-passthrough line)')"
cp -p "$T" "$T.bak-pingcount"

if grep -qE '^ping-passthrough' "$T"; then
  sed -i 's/^ping-passthrough[[:space:]]*=.*/ping-passthrough = "DISABLED"/' "$T"
else
  # insert near the other top-level keys
  sed -i '/^player-info-forwarding-mode/a ping-passthrough = "DISABLED"' "$T" \
    || echo 'ping-passthrough = "DISABLED"' >> "$T"
fi

echo "After:  $(grep -E '^ping-passthrough' "$T")"
echo
echo "Done. Now run this in the Velocity console:  velocity reload"
echo "(If the count still looks wrong after a minute, fully restart the Velocity server."
echo " The website pulls from mcsrvstat.us which caches for ~5 min, so give it that long.)"
