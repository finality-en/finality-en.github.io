#!/usr/bin/env bash
# Repair: the previous run left TWO ping-passthrough lines in velocity.toml
# ("Entry [ping-passthrough] has been defined twice"). This removes every
# ping-passthrough line (any indentation) and writes exactly one top-level
# ping-passthrough = "DISABLED", so Velocity reports the whole-network count.
set -e
V=/var/lib/pterodactyl/volumes/eab5802e-8119-4151-82d7-209c8df36f09
T=$V/velocity.toml
[ -f "$T" ] || { echo "velocity.toml not found at $T"; exit 1; }

echo "Before (all ping-passthrough lines):"
grep -nE '^[[:space:]]*ping-passthrough[[:space:]]*=' "$T" || echo "  (none)"
cp -p "$T" "$T.bak-pingcount2"

# remove every ping-passthrough line, indented or not
sed -i -E '/^[[:space:]]*ping-passthrough[[:space:]]*=/d' "$T"
# add exactly one, top-level, right after player-info-forwarding-mode (or append)
if grep -qE '^player-info-forwarding-mode' "$T"; then
  sed -i '/^player-info-forwarding-mode/a ping-passthrough = "DISABLED"' "$T"
else
  echo 'ping-passthrough = "DISABLED"' >> "$T"
fi

N=$(grep -cE '^[[:space:]]*ping-passthrough[[:space:]]*=' "$T")
echo "After ($N ping-passthrough line, should be 1):"
grep -nE '^[[:space:]]*ping-passthrough[[:space:]]*=' "$T"
[ "$N" = "1" ] || { echo "WARNING: expected exactly 1 line, got $N - do not reload, send Claude the output above"; exit 1; }
echo
echo "Done. Now run in the Velocity console:  velocity reload"
