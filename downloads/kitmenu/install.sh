#!/bin/bash
# Builds the Finality kit menus from a server's own CMI kits and installs them into its DeluxeMenus
set -e
V=/var/lib/pterodactyl/volumes/${1:?usage: install.sh <server volume id>}/plugins
K=$(find $V/CMI -iname kits.yml | head -1); [ -n "$K" ] || { echo "CMI kits file not found"; exit 1; }
W=/tmp/kitmenu-$1; rm -rf $W; mkdir -p $W
curl -fsSL https://raw.githubusercontent.com/finality-en/finality-en.github.io/8140267/downloads/kitmenu/kitmenu-gen-4.tgz -o /tmp/kitmenu-gen.tgz
echo "65eb22d0881859d8fb76fd77b146c6ee72bbb27d2b191c5f90a50789bc976088  /tmp/kitmenu-gen.tgz" | sha256sum -c -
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
