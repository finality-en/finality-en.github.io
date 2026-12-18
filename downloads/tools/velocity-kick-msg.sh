#!/usr/bin/env bash
# Velocity: show only the server's own kick reason ("Unable to connect to hub: ..." -> just the message).
# Edits velocity.error.cant-connect in every lang/messages*.properties. Then restart Velocity.
set -e
V=/var/lib/pterodactyl/volumes/eab5802e-8119-4151-82d7-209c8df36f09
ls $V/lang/messages*.properties >/dev/null 2>&1 || { echo "No lang folder in Velocity ($V/lang) - send Claude: ls $V"; exit 1; }
for f in $V/lang/messages*.properties; do
  cp -p "$f" "$f.bak-kick"
  if grep -q '^velocity.error.cant-connect=' "$f"; then sed -i 's/^velocity.error.cant-connect=.*/velocity.error.cant-connect={1}/' "$f"
  else echo 'velocity.error.cant-connect={1}' >> "$f"; fi
done
grep -h '^velocity.error.cant-connect=' $V/lang/messages*.properties | sort | uniq -c
echo "Done. Restart Velocity."
