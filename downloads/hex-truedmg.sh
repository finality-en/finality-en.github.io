#!/bin/bash
# Hex Wand ability (right-click only): 1.5 hearts TRUE damage, wider aim assist. Melee unchanged. Backs up config.
# Weapon/class abilities that damage players (Hex Bolt, Nutcracker crack, Bleed, Thor) now combat-tag both players.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
J=FinalityItems-1.7.7.jar; SUM=35e9054a3dc75dde7ee1c1c30a2a1e120ce1cc024dd83ce72a0aee5915cadc52; J2=finality-classes-1.22.5.jar; SUM2=087503aac8f297d6bb8209ec9e1fd8877cd37786685b735d3debdc96c078b77c
T=$(mktemp -d); for x in "$J $SUM" "$J2 $SUM2"; do set -- $x; curl -fsSL "$R/$1" -o "$T/$1" && echo "$2  $T/$1" | sha256sum -c --quiet - || { echo "❌ $1 download/checksum failed - nothing changed"; exit 1; }; done
mkdir -p $V/old-jars; for o in $P/FinalityItems-*.jar $P/finality-classes-*.jar; do [ -f "$o" ] && mv "$o" $V/old-jars/; done
for j in $J $J2; do cp "$T/$j" $P/ && chown --reference=$P $P/$j && echo "✅ $j installed"; done
python3 - "$P/FinalityItems/config.yml" <<'PY'
import re,sys,shutil,time
f=sys.argv[1]; s=open(f,encoding='utf-8').read(); o=s
m=re.search(r'(?ms)^  hex_wand:\n.*?(?=^  [a-z_]+:\n|\Z)',s); b=m.group(0); nb=b
nb=nb if 'true-damage' in nb else re.sub(r'(    on-use:\n      type: hex-bolt\n)      damage: [\d.]+\n',r'\1      damage: 0\n      true-damage: 3 # 1.5 hearts, ignores armour/Protection/Resistance\n      aim-assist-degrees: 15\n',nb)
nb=nb.replace("'&7  deals &f{on-use.damage} &7damage, Withers and Slows'","'&7  deals &f1.5❤ true damage&7, Withers and Slows'")
s=s.replace(b,nb)
if s!=o: shutil.copy2(f,f+'.bak-hex-'+time.strftime('%Y%m%d-%H%M%S')); open(f,'w',encoding='utf-8').write(s); print('✅ hex_wand on-use: 0 normal + 3 true damage, aim assist 15°, lore updated')
else: print('ℹ️  hex_wand already set')
PY
grep -n -A6 "      type: hex-bolt" $P/FinalityItems/config.yml
echo "Restart the SMP, then run: fitems weapon refresh"
