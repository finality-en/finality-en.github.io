#!/bin/bash
# Berserker max 13 hearts, +5% damage · Demon Wings +2 hearts / +20% speed (attached chestplates update too)
# Pharo Level II: +20% speed in water. Backs up every file it changes. Restart after.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
T=$(mktemp -d)
for x in "FinalityItems-1.7.9.jar 8a870637ed60fd8b02ac0e686d871d338606d6e6f93937d4a320752ba60aa0a3" "finality-classes-1.22.6.jar cf1b5f224ef435d39c7aa5c5c5dce6d5fa7920321b69888f42fc619a0977f430"; do set -- $x; curl -fsSL "$R/$1" -o "$T/$1" && echo "$2  $T/$1" | sha256sum -c --quiet - || { echo "❌ $1 download/checksum failed - nothing changed"; exit 1; }; done
mkdir -p $V/old-jars; for o in $P/FinalityItems-*.jar $P/finality-classes-*.jar; do [ -f "$o" ] && mv "$o" $V/old-jars/; done
for j in FinalityItems-1.7.9.jar finality-classes-1.22.6.jar; do cp "$T/$j" $P/ && chown --reference=$P $P/$j && echo "✅ $j installed"; done
NX=$(grep -rl "^demon_wings:" $P/Nexo/items | head -1)
python3 - "$P/finality-classes" "$NX" <<'PY'
import re,sys,shutil,time
C,NX=sys.argv[1],sys.argv[2]; ts=time.strftime('%Y%m%d-%H%M%S')
def edit(path,fn,label):
    s=open(path,encoding='utf-8').read(); n=fn(s)
    if n!=s:
        import os
        if not os.path.exists(path+'.bak-'+ts): shutil.copy2(path,path+'.bak-'+ts)
        open(path,'w',encoding='utf-8').write(n); print('✅',label)
    else: print('⚠️  no change:',label)
edit(C+'/abilities.yml',lambda s:re.sub(r'(  berserk:\n    max-hearts: )\d+',r'\g<1>13',s),'Berserker max hearts -> 13')
def pharo(s):
    m=re.search(r'(?ms)^  pharo:\n.*?(?=^  [a-z_]+:\n)',s)
    if not m: return s
    b=m.group(0)
    nb=b.replace("      - LAVA_SPEED:100%\n","      - LAVA_SPEED:100%\n      - WATER_SPEED:20%\n") if 'WATER_SPEED' not in b else b
    nb=nb.replace("      - 2x movement speed in lava\n","      - 2x movement speed in lava\n      - 20% faster in water\n") if '20% faster in water' not in b else nb
    return s.replace(b,nb)
edit(C+'/classes.yml',pharo,'Pharo Level II: +20% water speed')
def berserker(s):
    m=re.search(r'(?ms)^  berserker:\n.*?(?=^  [a-z_]+:\n)',s)
    if not m: return s
    b=m.group(0); return s.replace(b,re.sub(r'(    - DAMAGE:)10%',r'\g<1>5%',b))
edit(C+'/classes.yml',berserker,'Berserker damage +10% -> +5%')
def wings(s):
    m=re.search(r'(?ms)^demon_wings:\n.*?(?=^[a-z_]+:\n|\Z)',s); b=m.group(0); nb=b
    nb=re.sub(r'(- attribute: MAX_HEALTH\n    amount: )[\d.]+',r'\g<1>4',nb)
    nb=re.sub(r'(- attribute: MOVEMENT_SPEED\n    amount: )[\d.]+',r'\g<1>0.2',nb)
    nb=nb.replace('+30% Movement Speed','+20% Movement Speed').replace('+4 Extra Hearts','+2 Extra Hearts')
    return s.replace(b,nb)
if NX: edit(NX,wings,'Demon Wings: +2 hearts, +20% movement speed (Nexo)')
else: print('❌ demon_wings not found in Nexo/items')
PY
grep -n -A12 "^demon_wings:" "$NX" | grep -A1 "attribute"
grep -rn -i "update.*items\|items.*update" $P/Nexo/settings.yml 2>/dev/null | head -5
echo "Restart the SMP. Attached wings update on their own; loose wings update through Nexo's item updater (settings above)."
