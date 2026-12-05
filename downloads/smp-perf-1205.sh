#!/bin/bash
# Finality SMP: lower MSPT (from the 2026-12-05 spark profile). Backs up every file it touches. Restart after.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; B=$V/old-jars/perf-backup-$(date +%Y%m%d-%H%M); mkdir -p $B
for f in bukkit.yml spigot.yml purpur.yml config/paper-world-defaults.yml; do [ -f $V/$f ] && mkdir -p $B/$(dirname $f) && cp -p $V/$f $B/$f; done
python3 - "$V" <<'PY'
import sys,re
V=sys.argv[1]
def setp(fn,path,val):
    f=V+'/'+fn; L=open(f).read().split('\n'); stack=[]
    for i,l in enumerate(L):
        m=re.match(r'^(\s*)([^\s#][^:]*):(.*)$',l)
        if not m: continue
        ind=len(m.group(1)); k=m.group(2).strip().strip("'\"")
        while stack and stack[-1][0]>=ind: stack.pop()
        stack.append((ind,k))
        if [s[1] for s in stack]==path:
            old=m.group(3).strip(); L[i]=f"{m.group(1)}{m.group(2)}: {val}"
            open(f,'w').write('\n'.join(L)); print(f"  {fn}: {'.'.join(path)}  {old} -> {val}"); return
    print(f"  !! {fn}: {'.'.join(path)} not found (skipped)")
W=['world-settings','default']
setp('bukkit.yml',['spawn-limits','monsters'],50)
setp('bukkit.yml',['ticks-per','monster-spawns'],2)
setp('spigot.yml',W+['entity-activation-range','monsters'],32)
setp('spigot.yml',W+['entity-activation-range','raiders'],32)
setp('spigot.yml',W+['entity-activation-range','flying-monsters'],32)
setp('spigot.yml',W+['entity-activation-range','tick-inactive-villagers'],'false')
setp('spigot.yml',W+['merge-radius','item'],3.5)
setp('config/paper-world-defaults.yml',['entities','spawning','despawn-ranges','monster','hard'],96)
setp('config/paper-world-defaults.yml',['tick-rates','behavior','villager','validatenearbypoi'],60)
setp('purpur.yml',W+['mobs','villager','lobotomize','enabled'],'true')
PY
chown -R --reference=$V $V/bukkit.yml $V/spigot.yml $V/purpur.yml $V/config/paper-world-defaults.yml
echo "✅ backups in $B  ➡ restart Finality SMP"
