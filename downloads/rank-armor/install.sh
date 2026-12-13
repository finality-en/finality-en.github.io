#!/bin/bash
set -e
V=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906
B=/root/rank-armor-backup-$(date +%Y%m%d-%H%M); mkdir -p $B
R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/1ecf793/downloads
curl -fsSL $R/FinalityItems-1.9.5.jar -o /tmp/FinalityItems-1.9.5.jar
curl -fsSL $R/rank-armor/rank-armor.yml -o /tmp/rank-armor.yml
printf '%s  %s\n' cd5e909328758882ecfd1c6d4e9e0a26b521563fe9283c3a3df061763ec027a1 /tmp/FinalityItems-1.9.5.jar ca02e366812983eef4391b69a2a3ecda756207b3d80498135fd9339fec80c6b3 /tmp/rank-armor.yml | sha256sum -c -
cp $V/plugins/FinalityItems/config.yml $B/
for j in $V/plugins/FinalityItems-*.jar; do [ -e "$j" ] && mv "$j" $B/; done
cp /tmp/FinalityItems-1.9.5.jar $V/plugins/
python3 - "$V/plugins/FinalityItems/config.yml" /tmp/rank-armor.yml <<'PY'
import sys
p,b=sys.argv[1],sys.argv[2]; s=open(p).read(); block=open(b).read()
if 'emerald_helmet:' in s: print('config: armour already present, left as is'); sys.exit()
lines=s.split('\n'); i=next(k for k,l in enumerate(lines) if l.rstrip()=='boss-weapons:')
lines.insert(i+1, block.rstrip('\n')); open(p,'w').write('\n'.join(lines)); print('config: 8 armour pieces added')
PY
chown -R pterodactyl:pterodactyl $V/plugins/FinalityItems-1.9.5.jar $V/plugins/FinalityItems/config.yml
ls $V/plugins | grep -i finalityitems
echo "DONE - backup in $B. Restart Diamond SMP."
