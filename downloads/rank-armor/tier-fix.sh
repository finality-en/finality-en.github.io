#!/bin/bash
# usage: tier-fix.sh <server volume id> <diamond|netherite>   (server must be STOPPED)
# - rank armour lore in FinalityItems config: "<Tier> protection, 1.5x durability."
# - Emerald/Obsidian CMI kits: lore updated; for netherite the kit pieces become the netherite tier
set -e
ID=${1:?volume id}; TIER=${2:?diamond or netherite}; V=/var/lib/pterodactyl/volumes/$ID/plugins
[ "$(docker inspect -f '{{.State.Running}}' $ID 2>/dev/null)" = "true" ] && { echo "Stop the server first."; exit 1; }
B=/root/tier-fix-backup-$(date +%Y%m%d-%H%M)-$ID; mkdir -p $B
C=$V/FinalityItems/config.yml; K=$(find $V/CMI -iname kits.yml | head -1)
cp $C $K $B/
sed -i "s/'&7Diamond-strength armour.'/'\&7Diamond protection, \&f1.5x \&7durability.'/; s/'&7Netherite-strength armour.'/'\&7Netherite protection, \&f1.5x \&7durability.'/" $C
echo "config lore lines now: $(grep -c '1.5x &7durability' $C) (want 16)"
python3 - "$K" "$TIER" <<'PY'
import re,gzip,base64,sys
path,tier=sys.argv[1],sys.argv[2]
def S(t): b=t.encode(); return len(b).to_bytes(2,'big')+b
reps=[(S('Diamond-strength armour.'), S(('Netherite' if tier=='netherite' else 'Diamond')+' protection, 1.5x durability.'))]
if tier=='netherite':
    for r in ('emerald','obsidian'):
        for p in ('helmet','chestplate','pants','boots'):
            reps.append((S(f'{r}_{p}'), S(f'{r}_netherite_{p}')))
            for n in range(4): reps.append((S(f'finalitybosses:{r}_{p}_{n}'), S(f'finalitybosses:{r}_netherite_{p}_{n}')))
n=0
def fix(m):
    global n
    try: raw=gzip.decompress(base64.b64decode(m.group(2)))
    except Exception: return m.group(0)
    new=raw
    for a,b in reps: new=new.replace(a,b)
    if new==raw: return m.group(0)
    n+=1; return m.group(1)+base64.b64encode(gzip.compress(new,mtime=0)).decode()
s=open(path).read(); out=re.sub(r'(?m)^(\s+)([A-Za-z0-9+/=]{40,})$',fix,s); open(path,'w').write(out)
print('kit pieces updated:',n,'(want 8) ->',tier)
PY
chown pterodactyl:pterodactyl $C $K
echo "DONE - backup in $B"
