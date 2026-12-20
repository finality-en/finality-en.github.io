#!/bin/bash
# Diamond: AxKoth holograms overlap because koths/mega.yml is a copy of koth.yml (same hill).
# Shows every KOTH's zone + hologram section, then turns the Mega KOTH hologram off (backup .bak-holo).
set -u
K=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins/AxKoth/koths
python3 - "$K" <<'PY'
import sys,glob,os,re,shutil
K=sys.argv[1]
def sect(s,name):
    m=re.search(r'(?m)^'+name+r':\n((?:[ \t].*\n|\n)*)',s); return m
for f in sorted(glob.glob(K+'/*.yml')):
    s=open(f,encoding='utf-8').read()
    print('=====',os.path.basename(f))
    for k in ('display-name','world','enabled'):
        m=re.search(r'(?m)^'+k+r':.*$',s); print(' ',m.group(0) if m else k+': -')
    for name in ('zone','region','corner1','corner2','pos1','pos2','location','hologram'):
        m=sect(s,name)
        if m: print('  '+name+':'); print(''.join('    '+l+'\n' for l in m.group(1).rstrip().split('\n')[:12]),end='')
mf=K+'/mega.yml'
if os.path.isfile(mf):
    s=open(mf,encoding='utf-8').read(); m=sect(s,'hologram')
    if m and re.search(r'(?m)^  enabled:',m.group(1)):
        nb=re.sub(r'(?m)^(  enabled:).*$',r'\1 false',m.group(1),count=1)
        n=s[:m.start(1)]+nb+s[m.end(1):]
        if n!=s:
            shutil.copy2(mf,mf+'.bak-holo'); st=os.stat(mf); open(mf,'w',encoding='utf-8').write(n); os.chown(mf,st.st_uid,st.st_gid)
            print('\nFIXED: Mega KOTH hologram off')
        else: print('\nMega KOTH hologram is already off')
    else: print('\n!! mega.yml hologram has no enabled: key - send me this output')
else: print('\n!! no mega.yml - send me this output')
PY
echo "Then restart Diamond (or: axkoth reload)"
