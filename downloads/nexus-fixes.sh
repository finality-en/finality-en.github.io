#!/bin/bash
# nexusbagels fixes: Hex Wand, Santa Hat +50 durability, Demon Wings/Santa perks after relog/dimension,
# Pharaoh lava diving, anti-ESP/cave-mask relaxed. Backs up every file it changes. Takes effect on restart.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
T=$(mktemp -d); TS=$(date +%Y%m%d-%H%M%S); mkdir -p $V/old-jars
get() { curl -fsSL "$R/$1" -o "$T/$1" && echo "$2  $T/$1" | sha256sum -c --quiet - || { echo "❌ $1 download/checksum failed - nothing changed"; exit 1; }; }
get FinalityItems-1.7.5.jar 08da32aa76a64aba1fc6ffdb4f4009018eea04aa7d15369955c5336e6188932d
get finality-classes-1.22.4.jar 9078e55fdf6880423540bfeeac0ed0a153388e852f9ad0faeade80e6e67de0b9
for pre in FinalityItems finality-classes; do for o in $P/$pre-*.jar; do [ -f "$o" ] && mv "$o" $V/old-jars/; done; done
for j in FinalityItems-1.7.5.jar finality-classes-1.22.4.jar; do cp $T/$j $P/ && chown --reference=$P $P/$j && echo "✅ $j installed (old one moved to old-jars/)"; done
python3 - "$P" "$TS" <<'PY'
import re,sys,shutil
P,ts=sys.argv[1],sys.argv[2]
def edit(path,subs,label):
    s=open(path,encoding='utf-8').read(); o=s
    for pat,rep in subs:
        s,n=re.subn(pat,rep,s,count=1,flags=re.M|re.S)
        print(('  ✅ ' if n else '  ⚠️  not found/already done: ')+re.sub(r'\\g<1>|\\1|\(\?!.*','',rep).strip()[:70].replace('\n',' '))
    if s!=o: shutil.copy2(path,path+'.bak-'+ts); open(path,'w',encoding='utf-8').write(s)
print('FinalityItems:')
edit(P+'/FinalityItems/config.yml',[
 (r'(  hex_wand:.*?attack-speed: )1\.6', r'\g<1>2.0'),
 (r'^(santa-hat:\n  hearts: [^\n]*\n)(?!  bonus-durability)', r'\1  bonus-durability: 50   # extra max durability on a helmet with the Santa Hat attached\n'),
],'items')
print('finality-classes:')
edit(P+'/finality-classes/abilities.yml',[
 (r'^(    base-vertical: [^\n]*\n)(?!    base-down)', r'\1    base-down: 0.09 # sinking (sneak) in lava - looking down while swimming dives too\n'),
],'classes')
print('RaycastedAntiESP (players):')
edit(P+'/RaycastedAntiESP/config.yml',[
 (r'(    player:.*?max-occluding-count: )\d+', r'\g<1>6'),
 (r'(    player:.*?always-show-radius: )\d+', r'\g<1>48'),
 (r'(    player:.*?hide-on-spawn-distance: )\d+', r'\g<1>48'),
 (r'(    player:.*?raycast-radius: )\d+', r'\g<1>256'),  # spawn (y208) -> warzone (y63) is ~150 blocks; past this radius players are always hidden
 (r'(    player:.*?visible-recheck-interval-ticks: )\d+', r'\g<1>2'),
 (r'(    entity:.*?always-show-radius: )\d+', r'\g<1>24'),
],'esp')
print('RayTraceAntiXray (cave mask off - fixes ghost stone + caves not loading):')
edit(P+'/RayTraceAntiXray/config.yml',[
 (r'(world-settings:.*?    cave-mask:.*?      enabled: )true', r'\g<1>false'),
],'xray')
PY
rm -rf $T
echo "Done. Restart the SMP, then run: fitems weapon refresh   (gives existing Hex Wands the faster speed)"
