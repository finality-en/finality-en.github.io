#!/bin/bash
# FinalityItems 1.8.7: Hex Wand becomes a netherite sword (same damage/speed/enchants, unbreakable).
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
J=FinalityItems-1.8.7.jar; S=f2ad366df47f0346adc44f7801c8d1a8ce49736273f57626d48bebf8e6849052
T=$(mktemp -d); curl -fsSL "$R/$J" -o "$T/$J" && echo "$S  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
NX=$(grep -rl '^hex_wand:' $P/Nexo/items | head -1); FI=$P/FinalityItems/config.yml
[ -n "$NX" ] && [ -f "$FI" ] || { echo "❌ hex_wand not found in Nexo items or FinalityItems config - nothing changed"; exit 1; }
cp "$NX" "$NX.bak-187"; cp "$FI" "$FI.bak-187"
python3 - "$NX" "$FI" <<'PY' || exit 1
import sys
nx, fi = sys.argv[1], sys.argv[2]
# Nexo: material -> NETHERITE_SWORD, drop the cobweb-only tool rule (the sword has its own)
L = open(nx).read().split('\n'); s = L.index('hex_wand:'); e = s + 1
while e < len(L) and (L[e].startswith(' ') or L[e] == ''): e += 1
b = L[s:e]; b = [x.replace('material: BLAZE_ROD', 'material: NETHERITE_SWORD') if x.strip() == 'material: BLAZE_ROD' else x for x in b]
if '    tool:' in b:
    i = b.index('    tool:'); j = i + 1
    while j < len(b) and b[j].startswith('      '): j += 1
    del b[i:j]
    if '  Components:' in b:
        k = b.index('  Components:')
        if k + 1 >= len(b) or not b[k + 1].startswith('    '): del b[k]
L[s:e] = b; open(nx, 'w').write('\n'.join(L))
# FinalityItems: material + unbreakable
t = open(fi).read(); a = '    nexo-id: hex_wand\n    material: BLAZE_ROD\n'
if a in t: t = t.replace(a, '    nexo-id: hex_wand\n    material: NETHERITE_SWORD\n    unbreakable: true\n')
elif 'material: NETHERITE_SWORD\n    unbreakable: true' not in t.split('nexo-id: hex_wand', 1)[1][:200]: sys.exit('❌ FinalityItems hex_wand block looks different - configs backed up, jar not installed')
open(fi, 'w').write(t); print('✅ configs updated:', nx, fi)
PY
mkdir -p $V/old-jars; for o in $P/FinalityItems-*.jar; do [ -f "$o" ] && mv "$o" $V/old-jars/; done
cp "$T/$J" $P/ && chown --reference=$P $P/$J && echo "✅ $J installed - restart the SMP"
