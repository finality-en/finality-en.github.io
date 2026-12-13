#!/bin/bash
# FinalityBosses 1.7.2 on SpearMace: warzone cobweb limit (3 webs, then 10s cooldown). Includes regen fix, timer seconds, last winners.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; J=FinalityBosses-1.7.2.jar; T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/$J" -o $T/$J && echo "2c7a98e202dccbea79a41ea840e788323cf7a16c4ba1dfaea8e749e4198fc499  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
OLD=$(ls $V/plugins/ | grep -E '^FinalityBosses-.*\.jar$' | tr '\n' ' ')
mkdir -p $V/old-jars; mv $V/plugins/FinalityBosses-*.jar $V/old-jars/ 2>/dev/null
cp $T/$J $V/plugins/ && chown --reference=$V/plugins $V/plugins/$J
C=$V/plugins/FinalityBosses/config.yml; cp -p $C $C.bak-weblimit
if grep -q '^web-limit:' $C; then sed -i '/^web-limit:/,/^[^ ]/ s/^  enabled: .*/  enabled: true/' $C; else cat >> $C <<'YML'

# Cobweb spam limit in the warzone: max-webs, then no webs for cooldown-seconds (bypass: finalitybosses.weblimit.bypass)
web-limit:
  enabled: true
  regions: [warzone]
  max-webs: 3
  cooldown-seconds: 10
  message: "&cCobwebs on cooldown &7- &f{s}s"
  limit-message: "&cWeb limit reached &7- wait &f{s}s"
YML
fi
echo "✅ SpearMace: ${OLD:-none} -> $J | web-limit: $(sed -n '/^web-limit:/,/^[^ ]/p' $C | grep -E 'enabled|max-webs|cooldown' | tr -s ' ' | tr '\n' ' ')"
echo "➡ Restart SpearMace."
