import sys,re,shutil,time,os
P=sys.argv[1]
ts=str(int(time.time()))
# 1) CMI schedule: replace the warzone countdown/regen commands with one line
f=P+'/CMI/Settings/Schedules.yml'; L=open(f,encoding='utf-8').read().split('\n')
i=next((k for k,l in enumerate(L) if 'regenerating in 30 seconds' in l),None)
if i is None and any('saferegen announce' in l for l in L): print('CMI: already using saferegen')
else:
    c=max(k for k in range(i) if L[k].strip()=='Commands:')
    e=c+1
    while e<len(L) and re.match(r'^\s*- ',L[e]): e+=1
    ind=re.match(r'^(\s*)-',L[c+1]).group(1)
    shutil.copy(f,f+'.bak-'+ts)
    L[c+1:e]=[ind+'- saferegen announce']
    open(f,'w',encoding='utf-8').write('\n'.join(L)); print('CMI: warzone schedule now runs "saferegen announce"')
# 2) FinalityBosses pre-spawn
f=P+'/FinalityBosses/config.yml'; s=open(f,encoding='utf-8').read()
n=s.count("commands: ['clearblocks', 'ar regen warzone']")
if n:
    shutil.copy(f,f+'.bak-'+ts)
    s=s.replace("commands: ['clearblocks', 'ar regen warzone']","commands: ['saferegen']")
    open(f,'w',encoding='utf-8').write(s)
print('FinalityBosses: %d pre-spawn regen(s) now use saferegen'%n)
