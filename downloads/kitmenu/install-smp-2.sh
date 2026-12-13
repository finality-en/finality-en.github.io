#!/bin/bash
# Builds the Finality kit menus from SpearMace's own CMI kits and installs them into its DeluxeMenus
set -e
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins
K=$(find $V/CMI -iname kits.yml | head -1); [ -n "$K" ] || { echo "CMI kits file not found"; exit 1; }
W=/tmp/kitmenu-smp; rm -rf $W; mkdir -p $W
curl -fsSL https://raw.githubusercontent.com/finality-en/finality-en.github.io/3429753/downloads/kitmenu/kitmenu-gen-2.tgz -o /tmp/kitmenu-gen.tgz
echo "7c2448f3f754646b0da6a54c75c537d9412c05a33cf0489df1929fac27d42d0b  /tmp/kitmenu-gen.tgz" | sha256sum -c -
tar xzf /tmp/kitmenu-gen.tgz -C $W
cp "$K" $W/kits.yml
(cd $W/tools && npm install --silent --no-audit --no-fund >/dev/null && node generate.mjs)
D=$V/DeluxeMenus; B=/root/deluxemenus-backup-$(date +%Y%m%d-%H%M); mkdir -p $B; cp -r $D/gui_menus $D/config.yml $B/
rm -f $D/gui_menus/vertex_kit*.yml $D/gui_menus/finality_kit*.yml
cp $W/finished/gui_menus/*.yml $D/gui_menus/
python3 - $D/config.yml $W/finished/config.yml <<'PY'
import sys,re
cfg,new=sys.argv[1],sys.argv[2]
lines=open(cfg).read().split('\n')
out=[];skip=False
for l in lines:
    if re.match(r'^  (vertex_kit|finality_kit)\S*:\s*$',l): skip=True; continue
    if skip and l.startswith('    '): continue
    skip=False; out.append(l)
entries=[l for l in open(new).read().split('\n') if l.startswith('  ')]
i=next(k for k,l in enumerate(out) if l.rstrip()=='gui_menus:')
out[i+1:i+1]=entries
open(cfg,'w').write('\n'.join(out)); print('config.yml: kit menus merged, other menus kept')
PY
chown -R pterodactyl:pterodactyl $D
grep -A40 '^gui_menus:' $D/config.yml | grep -E '^  [a-z_]+:' 
echo "DONE - backup in $B. Now run: dm reload"
