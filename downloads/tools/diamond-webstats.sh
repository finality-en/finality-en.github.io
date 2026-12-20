#!/bin/bash
# Diamond SMP: turn FinalityWebStats on and point it at data/players-diamond.json (the site's Diamond stats).
# Never prints the token. If Diamond's config has no token, it copies SpearMace's on the box.
set -u
V=/var/lib/pterodactyl/volumes
D=$V/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
S=$V/9b618852-57d9-4326-b2ae-506798142a97/plugins
ls $D | grep -qi '^FinalityWebStats.*\.jar$' || { echo "FinalityWebStats jar is missing on Diamond"; ls $D/../plugins-disabled 2>/dev/null | grep -i webstats; exit 1; }
C=$D/FinalityWebStats/config.yml
[ -f "$C" ] || { echo "No $C yet - restart Diamond once so the plugin writes it, then re-run"; exit 1; }
cp -p "$C" "$C.bak-$(date +%Y%m%d-%H%M%S)"
python3 - "$C" "$S/FinalityWebStats/config.yml" <<'PY'
import re,sys
c,s=sys.argv[1:]
t=open(c,encoding='utf8').read()
def setk(t,k,v):
    if re.search(rf'(?m)^{k}:',t): return re.sub(rf'(?m)^{k}:.*$',f'{k}: {v}',t,1)
    return t.rstrip('\n')+f'\n{k}: {v}\n'
tok=re.search(r"(?m)^token:\s*['\"]?([^'\"\s#]*)",t)
if not (tok and tok.group(1)):
    try:
        st=re.search(r"(?m)^token:\s*['\"]?([^'\"\s#]*)",open(s,encoding='utf8').read())
        if st and st.group(1):
            t=setk(t,'token',"'"+st.group(1)+"'"); print('token: copied from SpearMace')
        else: print('token: MISSING on both - paste a token into the Diamond config yourself');
    except FileNotFoundError: print('token: MISSING (no SpearMace config either)')
else: print('token: present')
t=setk(t,'repo','finality-en/finality-en.github.io')
t=setk(t,'branch','main')
t=setk(t,'path','data/players-diamond.json')
t=setk(t,'enabled','true')
open(c,'w',encoding='utf8').write(t)
for k in ('enabled','repo','branch','path','interval-minutes'):
    m=re.search(rf'(?m)^{k}:.*$',t); print(m.group(0) if m else k+': (default)')
PY
echo "DONE - now type  webstats  in the Diamond console (no restart needed)"
