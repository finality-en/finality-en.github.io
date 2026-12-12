#!/usr/bin/env bash
# Diamond SMP - Grave Lord round 3: FinalityBosses 1.5.4. 2500 HP, x3 damage, Grave Smash (9 hearts true damage),
# arrow meteor shower, Marrow Swarm, Grave Rush, prison box with a mite hole.
# Run as root on the game machine with DIAMOND STOPPED. Backups go to /root/gravelord3-backup-<time>.
set -u
ID=71ff3aec-d103-4466-a9cd-58c06500b906
P=/var/lib/pterodactyl/volumes/$ID/plugins
RAW=https://raw.githubusercontent.com/finality-en/finality-en.github.io/ccba47d/downloads
BK=/root/gravelord3-backup-$(date +%F-%H%M); mkdir -p $BK; T=$(mktemp -d)
ok(){ echo "✅ $*"; }; no(){ echo "❌ $*"; }
if docker ps --format '{{.Names}}' | grep -q $ID; then echo "Stop Diamond SMP in the panel first, then run this again."; exit 1; fi
OWN=$(stat -c %u:%g $P)
bak(){ [ -f "$1" ] && cp -p "$1" "$BK/$(echo ${1#$P/} | tr / _)"; }

echo "===== 1. Download + verify"
cat > $T/sums <<'EOF'
e9ee4b9058c142c86eceecada35c1034866984bd30efc2c0bc524a28c1732857  fb.jar
e652ff10035becc003ab2c19a194c24c31a59c9771cdcca89a7c29891e56a512  grave_lord_block.yml
EOF
curl -fsSL $RAW/FinalityBosses-1.5.4.jar -o $T/fb.jar || { no "download jar"; exit 1; }
for f in grave_lord_block.yml; do curl -fsSL "$RAW/grave-lord/$f" -o $T/$f || { no "download $f"; exit 1; }; done
(cd $T && sha256sum -c --quiet sums) && ok "all files verified" || { no "checksum mismatch - nothing changed"; exit 1; }

echo "===== 2. FinalityBosses 1.5.4"
for j in $P/FinalityBosses-*.jar; do [ -f "$j" ] && mv "$j" $BK/ && echo "  old $(basename $j) -> backup"; done
cp $T/fb.jar $P/FinalityBosses-1.5.4.jar && chown $OWN $P/FinalityBosses-1.5.4.jar && ok "FinalityBosses-1.5.4.jar installed"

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

chown -R $OWN $P/FinalityBosses 2>/dev/null
echo; echo "DONE. Backups: $BK"
echo "Start Diamond, then test:  fboss spawn grave_lord   |   remove:  fboss kill grave_lord"
