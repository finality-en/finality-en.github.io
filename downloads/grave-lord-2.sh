#!/usr/bin/env bash
# Diamond SMP - Grave Lord rework: FinalityBosses 1.5.3, normal size, no knockback, bone-box prison + Marrow Mites,
# Grave Archers around the pit, warzone PvP OFF while he's alive (like the Evil Elf). Also fixes Marrowfang's Nexo file.
# Run as root on the game machine with DIAMOND STOPPED. Backups go to /root/gravelord2-backup-<time>.
set -u
ID=71ff3aec-d103-4466-a9cd-58c06500b906
P=/var/lib/pterodactyl/volumes/$ID/plugins
RAW=https://raw.githubusercontent.com/finality-en/finality-en.github.io/28d958b/downloads
BK=/root/gravelord2-backup-$(date +%F-%H%M); mkdir -p $BK; T=$(mktemp -d)
ok(){ echo "✅ $*"; }; no(){ echo "❌ $*"; }
if docker ps --format '{{.Names}}' | grep -q $ID; then echo "Stop Diamond SMP in the panel first, then run this again."; exit 1; fi
OWN=$(stat -c %u:%g $P)
bak(){ [ -f "$1" ] && cp -p "$1" "$BK/$(echo ${1#$P/} | tr / _)"; }

echo "===== 1. Download + verify"
cat > $T/sums <<'EOF'
3aa2d2517b9abd9739c93ed44db402b6cccd480562501f3b143f94dbb58c4ee5  fb.jar
84bf72bc7e06cc142902c5a40713168ca976a655ea10c52e168026adcde35db9  grave_lord_block.yml
0093dcd8f8aa44a8f6fa0d21bab33d0ab6b61fadb5ad1a4adbcdf1799f4df1f4  marrowfang_nexo.yml
8dc51c45976d6e8e5eea099ac5f48adeae25c393a964ffc5b9e4a45cd8517036  marrowfang.png
EOF
curl -fsSL $RAW/FinalityBosses-1.5.3.jar -o $T/fb.jar || { no "download jar"; exit 1; }
for f in grave_lord_block.yml marrowfang_nexo.yml marrowfang.png; do curl -fsSL "$RAW/grave-lord/$f" -o $T/$f || { no "download $f"; exit 1; }; done
(cd $T && sha256sum -c --quiet sums) && ok "all files verified" || { no "checksum mismatch - nothing changed"; exit 1; }

echo "===== 2. FinalityBosses 1.5.3"
for j in $P/FinalityBosses-*.jar; do [ -f "$j" ] && mv "$j" $BK/ && echo "  old $(basename $j) -> backup"; done
cp $T/fb.jar $P/FinalityBosses-1.5.3.jar && chown $OWN $P/FinalityBosses-1.5.3.jar && ok "FinalityBosses-1.5.3.jar installed"

echo "===== 3. Grave Lord settings + PvP message"
C=$P/FinalityBosses/config.yml; bak $C
python3 - "$C" "$T/grave_lord_block.yml" <<'PY'
import re, sys
path, blockf = sys.argv[1], sys.argv[2]
lines = open(path, encoding='utf-8').read().split('\n')
block = open(blockf, encoding='utf-8').read().rstrip('\n').split('\n')
try:
    i = lines.index('  grave_lord:')
except ValueError:
    i = None
if i is not None:
    s = i
    while s > 0 and lines[s-1].startswith('  #'): s -= 1
    e = i + 1
    while e < len(lines) and not re.match(r'^(  [A-Za-z_]|[^ #\s])', lines[e]): e += 1
    lines[s:e] = block
    print('✅ grave_lord settings replaced (normal size, no knockback, box prison, grave archers, pvp off)')
else:
    b = lines.index('bosses:')
    lines[b+1:b+1] = block
    print('✅ grave_lord settings added')
out = []
fixed = False
for l in lines:
    if l.lstrip().startswith('disabled-message:') and '{name}' not in l:
        nl = re.sub(r"the &a&lEvil Elf", "{name}", l)
        if nl == l: nl = re.sub(r"&a&lEvil Elf", "{name}", l)
        fixed = fixed or nl != l
        l = nl
    out.append(l)
open(path, 'w', encoding='utf-8').write('\n'.join(out))
print('✅ PvP-off message now names whichever boss spawned' if fixed else '   (PvP-off message left as is)')
PY
echo "  warzone PvP toggle on Diamond:"; grep -A3 '^pvp-toggle:' $C | sed 's/^/    /'

echo "===== 4. Marrowfang Nexo fix"
I=$P/Nexo/items; F=$I/finality_bosses.yml
for f in $I/*.bak*; do [ -f "$f" ] || continue
  if grep -q '^marrowfang:' "$f"; then bak "$f"; python3 - "$f" <<'PY'
import sys,re
p=sys.argv[1]; s=open(p,encoding='utf-8').read()
k=s.find('\n# Marrowfang - 2% drop')
if k>=0: open(p,'w',encoding='utf-8').write(s[:k].rstrip('\n')+'\n')
PY
  ok "removed Marrowfang from backup file $(basename $f)"; fi; done
# put Marrowfang in the same Nexo file + texture folder as the other Finality boss weapons
python3 - "$P/Nexo" "$T/marrowfang_nexo.yml" "$T/marrowfang.png" "$BK" <<'PY'
import os, re, sys, shutil
nexo, item, png, bk = sys.argv[1:5]
idir = os.path.join(nexo, 'items')
files = [os.path.join(r, f) for r, _, fs in os.walk(idir) for f in fs if f.endswith('.yml')]
for f in files:
    if re.search(r'^marrowfang:', open(f, encoding='utf-8', errors='ignore').read(), re.M):
        print('✅ Marrowfang already in Nexo/items/' + os.path.relpath(f, idir)); target = f; break
else:
    target = None
    for key in ('frostfang', 'elf_candy_cane', 'elf_shiv', 'soulreaper'):
        for f in files:
            if re.search(r'^' + key + r':', open(f, encoding='utf-8', errors='ignore').read(), re.M): target = f; break
        if target: break
    if not target:
        for f in files:
            if 'finality_bosses/' in open(f, encoding='utf-8', errors='ignore').read(): target = f; break
    if not target: target = os.path.join(idir, 'finality_bosses.yml')
    if os.path.exists(target): shutil.copy2(target, os.path.join(bk, 'nexo_' + os.path.basename(target)))
    with open(target, 'a', encoding='utf-8') as o: o.write(open(item, encoding='utf-8').read())
    print('✅ Marrowfang -> Nexo/items/' + os.path.relpath(target, idir) + ' (with the other boss weapons)')
# texture: next to the textures the other weapons in that file use
txt = open(target, encoding='utf-8', errors='ignore').read()
dest = None
for ref in re.findall(r'^\s*texture:\s*(\S+)', txt, re.M):
    if 'marrowfang' in ref: continue
    ns, _, rel = ref.partition(':') if ':' in ref else ('minecraft', '', ref)
    cand = os.path.join(nexo, 'pack', 'assets', ns, 'textures', rel + '.png')
    if os.path.exists(cand): dest = os.path.dirname(cand); folder = (ns + ':' if ns != 'minecraft' else '') + os.path.dirname(rel); break
if dest is None:
    dest = os.path.join(nexo, 'pack', 'assets', 'minecraft', 'textures', 'finality_bosses'); folder = 'finality_bosses'
os.makedirs(dest, exist_ok=True)
shutil.copy2(png, os.path.join(dest, 'marrowfang.png'))
new = re.sub(r'texture: \S*marrowfang', 'texture: ' + folder + '/marrowfang', txt)
if new != txt: open(target, 'w', encoding='utf-8').write(new)
print('✅ texture -> ' + os.path.relpath(os.path.join(dest, 'marrowfang.png'), nexo) + '  (item points at ' + folder + '/marrowfang)')
PY
echo "  Nexo item files:"; find $P/Nexo/items -name '*.yml' | sed "s#$P/Nexo/items/#    #"
chown -R $OWN $P/FinalityBosses $P/Nexo 2>/dev/null

echo "===== 5. Diamond crates (for the reward keys)"
ls -R $P/AdvancedCrates 2>/dev/null | head -40

echo; echo "DONE. Backups: $BK"
echo "Start Diamond, then in console:  nexo reload all"
echo "Test it (no rewards, PvP untouched):  fboss test grave_lord spawn   |   real spawn (PvP goes off):  fboss spawn grave_lord"
