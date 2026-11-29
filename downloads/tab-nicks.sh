#!/bin/bash
# TAB: show CMI nicknames (with colours) in the tab list. Backs up groups.yml first. Run `tab reload` in console after.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; T=$V/plugins/TAB
PH=${PH:-%cmi_user_display_name%}
[ -f "$T/groups.yml" ] || { echo "❌ $T/groups.yml not found"; ls $V/plugins | grep -i tab; exit 1; }
python3 - "$T" "$PH" <<'PY'
import re,sys,shutil,time
T,PH=sys.argv[1],sys.argv[2]; f=T+'/groups.yml'
s=open(f,encoding='utf-8').read(); o=s
# any existing customtabname that uses the plain name -> nickname
s=re.sub(r'(?m)^(\s*customtabname:\s*)(["\']?)(.*?)%player%(.*?)\2[ \t]*$', lambda m:f'{m.group(1)}"{m.group(3)}{PH}{m.group(4)}"', s)
# _DEFAULT_ must have one
m=re.search(r'(?m)^_DEFAULT_:\s*\n((?:[ \t]+.*\n|[ \t]*\n)*)', s)
if m and 'customtabname' not in m.group(1):
    ind=re.match(r'([ \t]+)', m.group(1)).group(1) if m.group(1).strip() else '  '
    s=s[:m.end(0)-len(m.group(1))]+f'{ind}customtabname: "{PH}"\n'+m.group(1)+s[m.end(0):]
elif not m:
    s+=f'\n_DEFAULT_:\n  customtabname: "{PH}"\n'
if s!=o:
    b=f+'.bak-nicks-'+time.strftime('%Y%m%d-%H%M%S'); shutil.copy2(f,b)
    open(f,'w',encoding='utf-8').write(s); print('✅ groups.yml updated (backup: '+b.split('/')[-1]+')')
else: print('ℹ️  groups.yml already uses nicknames')
c=T+'/config.yml'
try:
    cs=open(c,encoding='utf-8').read()
    m=re.search(r'(?m)^tablist-name-formatting:\s*\n\s+enabled:\s*(\w+)',cs)
    if m and m.group(1).lower()=='false':
        shutil.copy2(c,c+'.bak-nicks'); open(c,'w',encoding='utf-8').write(cs[:m.start(1)]+'true'+cs[m.end(1):]); print('✅ enabled tablist-name-formatting in config.yml')
except Exception as e: print('⚠️ ',e)
PY
echo "--- customtabname lines now:"; grep -n "customtabname" $T/groups.yml
chown -R --reference=$T $T/groups.yml $T/config.yml 2>/dev/null
echo "Now run in the SMP console:  tab reload"
