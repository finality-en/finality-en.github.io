#!/bin/bash
# FinalityBosses 1.7.0 on SpearMace + Diamond: regen fix, timers with seconds, last-winner placeholders.
J=FinalityBosses-1.7.0.jar; T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/$J" -o $T/$J && echo "b0127a4ed38164be3f2da1fae4a3368ab379bc250b721129db269d879dcb3f3c  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
for v in 9b618852-57d9-4326-b2ae-506798142a97:SpearMace 71ff3aec-d103-4466-a9cd-58c06500b906:Diamond; do
  V=/var/lib/pterodactyl/volumes/${v%%:*}
  OLD=$(ls $V/plugins/ | grep -E '^FinalityBosses-.*\.jar$' | tr '\n' ' ')
  mkdir -p $V/old-jars; mv $V/plugins/FinalityBosses-*.jar $V/old-jars/ 2>/dev/null
  cp $T/$J $V/plugins/ && chown --reference=$V/plugins $V/plugins/$J && echo "✅ ${v##*:}: ${OLD:-none} -> $J"
done
echo "➡ Restart SpearMace + Diamond (when no boss is alive)."
