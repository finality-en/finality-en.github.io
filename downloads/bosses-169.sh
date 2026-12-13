#!/bin/bash
# FinalityBosses 1.6.9 on SpearMace + Diamond: boss survive-regen fix + timers show seconds.
J=FinalityBosses-1.6.9.jar; T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/$J" -o $T/$J && echo "6397a4b7a39d1b5bd4823690e1ef3225d4cb3cd8a868fe49014288ba5a68df81  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
for v in 9b618852-57d9-4326-b2ae-506798142a97:SpearMace 71ff3aec-d103-4466-a9cd-58c06500b906:Diamond; do
  V=/var/lib/pterodactyl/volumes/${v%%:*}
  OLD=$(ls $V/plugins/ | grep -E '^FinalityBosses-.*\.jar$' | tr '\n' ' ')
  mkdir -p $V/old-jars; mv $V/plugins/FinalityBosses-*.jar $V/old-jars/ 2>/dev/null
  cp $T/$J $V/plugins/ && chown --reference=$V/plugins $V/plugins/$J && echo "✅ ${v##*:}: ${OLD:-none} -> $J"
done
echo "➡ Restart SpearMace + Diamond (when no boss is alive)."
