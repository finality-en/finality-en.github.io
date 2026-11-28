#!/bin/bash
# Hex Wand ability (right-click only): 1.5 hearts TRUE damage, wider aim assist. Melee unchanged. Backs up config.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
J=FinalityItems-1.7.7.jar; SUM=9a4ab719de1b093ffeb4f62c53540e77beb2d24a040cc9be592cfcd96be954dd
T=$(mktemp -d); curl -fsSL "$R/$J" -o "$T/$J" && echo "$SUM  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
mkdir -p $V/old-jars; for o in $P/FinalityItems-*.jar; do [ -f "$o" ] && mv "$o" $V/old-jars/; done
cp "$T/$J" $P/ && chown --reference=$P $P/$J && echo "✅ $J installed"
python3 - "$P/FinalityItems/config.yml" <<'PY'
import re,sys,shutil,time
f=sys.argv[1]; s=open(f,encoding='utf-8').read(); o=s
m=re.search(r'(?ms)^  hex_wand:\n.*?(?=^  [a-z_]+:\n|\Z)',s); b=m.group(0); nb=b
nb=re.sub(r'(    on-use:\n      type: hex-bolt\n)      damage: [\d.]+\n',r'\1      damage: 0\n      true-damage: 3 # 1.5 hearts, ignores armour/Protection/Resistance\n      aim-assist-degrees: 15\n',nb)
nb=nb.replace("'&7  deals &f{on-use.damage} &7damage, Withers and Slows'","'&7  deals &f1.5❤ true damage&7, Withers and Slows'")
s=s.replace(b,nb)
if s!=o: shutil.copy2(f,f+'.bak-hex-'+time.strftime('%Y%m%d-%H%M%S')); open(f,'w',encoding='utf-8').write(s); print('✅ hex_wand on-use: 0 normal + 3 true damage, aim assist 15°, lore updated')
else: print('ℹ️  hex_wand already set')
PY
grep -n -A6 "      type: hex-bolt" $P/FinalityItems/config.yml
echo "Restart the SMP, then run: fitems weapon refresh"
