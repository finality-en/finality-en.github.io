#!/bin/bash
# usage: install-3.sh <server volume id> [--kits]
# FinalityItems 1.9.8 + Emerald/Obsidian rank armour (diamond and netherite tiers). --kits also adds the
# Emerald and Obsidian CMI kits (only when the server is STOPPED, so CMI can't overwrite the file).
set -e
ID=${1:?usage: install-3.sh <server volume id> [--kits]}; V=/var/lib/pterodactyl/volumes/$ID/plugins
B=/root/rank-armor-backup-$(date +%Y%m%d-%H%M); mkdir -p $B
R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/bef47de/downloads
curl -fsSL $R/FinalityItems-1.9.8.jar -o /tmp/FI-1.9.8.jar
curl -fsSL $R/rank-armor/rank-armor-netherite.yml -o /tmp/ra-neth.yml
curl -fsSL $R/rank-armor/rank-armor-diamond.yml -o /tmp/ra-dia.yml
curl -fsSL $R/rank-armor/kits-emerald-obsidian.yml -o /tmp/ra-kits.yml
printf '%s  %s\n' caa01b670926ea41456bdd89dddfefb004efef2e06d2ac20f1c3e8f71775a191 /tmp/FI-1.9.8.jar 4bd59780f2eebd197d4a717c5585d6f9da4f331711e6a41764a2c099c1c73d03 /tmp/ra-neth.yml e8257d40b22c2314c2deb40e1192ba6678269b581be8d738d628704f8f671a0d /tmp/ra-dia.yml 276d39ba4b7e76b4cac9219424de19f8ca423c2abe48343b865741419bc61ba6 /tmp/ra-kits.yml | sha256sum -c -
cp $V/FinalityItems/config.yml $B/
for j in $V/FinalityItems-*.jar; do [ -e "$j" ] && mv "$j" $B/; done
cp /tmp/FI-1.9.8.jar $V/
python3 - "$V/FinalityItems/config.yml" /tmp/ra-dia.yml /tmp/ra-neth.yml <<'PY'
import sys
p=sys.argv[1]; lines=open(p).read().split('\n')
i=next(k for k,l in enumerate(lines) if l.rstrip()=='boss-weapons:')
for f,marker,label in ((sys.argv[3],'emerald_netherite_helmet:','netherite'),(sys.argv[2],'emerald_helmet:','diamond')):
    if any(l.strip()==marker for l in lines): print('config:',label,'armour already there'); continue
    lines.insert(i+1, open(f).read().rstrip('\n')); print('config:',label,'armour added')
open(p,'w').write('\n'.join(lines))
PY
if [ "$2" = "--kits" ]; then
  if [ "$(docker inspect -f '{{.State.Running}}' $ID 2>/dev/null)" = "true" ]; then echo "SKIPPED kits: stop the server first, then run again with --kits"; else
    KF=$(find $V/CMI -iname kits.yml | head -1); cp "$KF" $B/Kits.yml
    if grep -q '^Emerald:' "$KF"; then echo "kits: Emerald already there, left as is"; else cat /tmp/ra-kits.yml >> "$KF"; echo "kits: Emerald + Obsidian added (10d)"; fi
    chown pterodactyl:pterodactyl "$KF"
  fi
fi
chown pterodactyl:pterodactyl $V/FinalityItems-1.9.8.jar $V/FinalityItems/config.yml
ls $V | grep -i finalityitems
echo "DONE - backup in $B"
