#!/bin/bash
set -e
V=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906
B=/root/rank-armor-backup-$(date +%Y%m%d-%H%M); mkdir -p $B
R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/d26742b/downloads
curl -fsSL $R/FinalityItems-1.9.6.jar -o /tmp/FinalityItems-1.9.6.jar
curl -fsSL $R/rank-armor/rank-armor-2.yml -o /tmp/rank-armor.yml
printf '%s  %s\n' 5e3a320abf10cbeda421cc603e97e010bacdaad76ba6bd1796ff100548021ddd /tmp/FinalityItems-1.9.6.jar e8257d40b22c2314c2deb40e1192ba6678269b581be8d738d628704f8f671a0d /tmp/rank-armor.yml | sha256sum -c -
cp $V/plugins/FinalityItems/config.yml $B/
for j in $V/plugins/FinalityItems-*.jar; do [ -e "$j" ] && mv "$j" $B/; done
cp /tmp/FinalityItems-1.9.6.jar $V/plugins/
python3 - "$V/plugins/FinalityItems/config.yml" /tmp/rank-armor.yml <<'PY'
import sys,re
p,b=sys.argv[1],sys.argv[2]; lines=open(p).read().split('\n'); block=open(b).read().rstrip('\n')
key=re.compile(r'^  (emerald|obsidian)_(helmet|chestplate|pants|boots):\s*$'); top=re.compile(r'^  \S')
out=[]; skip=False
for l in lines:
    if l.startswith('  # --- Emerald / Obsidian rank armour'): continue
    if key.match(l): skip=True; continue
    if skip and (top.match(l) or (l and not l.startswith(' '))): skip=False
    if not skip: out.append(l)
i=next(k for k,l in enumerate(out) if l.rstrip()=='boss-weapons:')
out.insert(i+1, block); open(p,'w').write('\n'.join(out)); print('config: 8 armour pieces updated (1.5x durability)')
PY
chown pterodactyl:pterodactyl $V/plugins/FinalityItems-1.9.6.jar $V/plugins/FinalityItems/config.yml
grep -c 'max-damage: \(545\|792\|743\|644\)' $V/plugins/FinalityItems/config.yml | sed 's/^/pieces with new durability: /'
ls $V/plugins | grep -i finalityitems
echo "DONE - backup in $B. Restart Diamond SMP."
