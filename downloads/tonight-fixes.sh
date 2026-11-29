#!/bin/bash
# Hex Wand ability (right-click only): 1.5 hearts TRUE damage, wider aim assist. Melee unchanged. Backs up config.
# Totems can no longer go in bundles (any colour); totems already in bundles are taken out.
# Weapon/class abilities that damage players (Hex Bolt, Nutcracker crack, Bleed, Thor) now combat-tag both players.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
J=FinalityItems-1.7.8.jar; SUM=829251a443548364595465a0925a0c769eba76ac0864a41017238ead4c41ef6d; J2=finality-classes-1.22.5.jar; SUM2=087503aac8f297d6bb8209ec9e1fd8877cd37786685b735d3debdc96c078b77c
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
# Totem Limiter script: also treat dyed bundles as bundles
SK=$(grep -rl "Totem Limiter" $P/Skript/scripts 2>/dev/null | head -1)
if [ -n "$SK" ]; then
  cp "$SK" "$SK.bak-$(date +%Y%m%d-%H%M%S)"
  sed -i 's/if event-item is bundle:/if "%type of event-item%" contains "bundle":/; s/if player'"'"'s cursor slot is bundle:/if "%type of player'"'"'s cursor slot%" contains "bundle":/' "$SK"
  echo "✅ $(basename "$SK"): dyed bundles count as bundles too (run: sk reload $(basename "$SK" .sk))"
else echo "ℹ️  totem limiter script not found - skipped"; fi
echo "Restart the SMP, then run: fitems weapon refresh"
