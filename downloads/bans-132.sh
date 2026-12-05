#!/bin/bash
# FinalityBans 1.3.2 on SMP + FFA: XRay mod = kick + re-check every join (not a ban), one detection = one offence, no Freecam.
J=FinalityBans-1.3.2.jar; T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/$J" -o $T/$J && echo "077d0690e96dc2b31160806b1ab63dbc891059844a2a2a75a80c66b210c0a295  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
for V in /var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97 /var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9; do
  N=$([ "${V#*7bf900c2}" != "$V" ] && echo FFA || echo SMP)
  mkdir -p $V/old-jars; mv $V/plugins/FinalityBans-*.jar $V/old-jars/ 2>/dev/null
  cp $T/$J $V/plugins/ && chown --reference=$V/plugins $V/plugins/$J
  C=$V/plugins/FinalityBans/config.yml; cp -p $C $C.bak-132
  python3 - $C <<'PY'
import re,sys; f=sys.argv[1]; s=open(f).read()
s=re.sub(r'(?m)^([ \t]*)- name: Freecam\n(?:\1  .*\n)*','',s)
s=re.sub(r'(?m)^[ \t]*- \{name: Freecam,.*\n','',s)
def kick(m):
    blk=m.group(0)
    return blk if 'action:' in blk else blk+m.group(1)+'  action: kick\n'
s=re.sub(r'(?m)^([ \t]*)- name: XRay Mod\n(?:\1  .*\n)*',kick,s)
s=re.sub(r'(?m)^([ \t]*- \{name: XRay Mod,[^}\n]*?)(\})',lambda m: m.group(0) if 'action' in m.group(1) else m.group(1)+', action: kick}',s)
open(f,'w').write(s)
PY
  echo "✅ $N: $J | freecam left: $(grep -ci freecam $C) | xray kick: $(grep -A4 'XRay Mod' $C | grep -c 'action: kick')"
done
echo "➡ Restart SMP + FFA. If not done yet, SMP console: banwave unban dizzy6767 clear"
