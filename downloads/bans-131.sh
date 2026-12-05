#!/bin/bash
# FinalityBans 1.3.1 on SMP + FFA: one detection = one offence, Freecam removed from the hacked client check.
J=FinalityBans-1.3.1.jar; T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/$J" -o $T/$J && echo "4b0f1065f16ccbbd3cfcb49be8e09fb2e851b2d84a80946c89685b5352d88aae  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
for V in /var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97 /var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9; do
  N=$([ "${V#*7bf900c2}" != "$V" ] && echo FFA || echo SMP)
  mkdir -p $V/old-jars; mv $V/plugins/FinalityBans-*.jar $V/old-jars/ 2>/dev/null
  cp $T/$J $V/plugins/ && chown --reference=$V/plugins $V/plugins/$J
  C=$V/plugins/FinalityBans/config.yml; cp -p $C $C.bak-131
  python3 - $C <<'PY'
import re,sys; f=sys.argv[1]; s=open(f).read()
s=re.sub(r'(?m)^([ \t]*)- name: Freecam\n(?:\1  .*\n)*','',s)
s=re.sub(r'(?m)^[ \t]*- \{name: Freecam,.*\n','',s)
open(f,'w').write(s)
PY
  echo "✅ $N: $J installed, freecam left in config: $(grep -ci freecam $C)"
done
echo "➡ Restart SMP + FFA, then in the SMP console: banwave unban dizzy6767 clear"
