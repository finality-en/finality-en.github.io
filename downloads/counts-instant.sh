#!/usr/bin/env bash
# Network counts that update straight away on every server (SpearMace, Diamond, FFA, hub):
#  - each server counts its own players locally (%server_online%)
#  - PlaceholderAPI asks Velocity for the network total every 2s (was 30s)
#  - TAB refreshes those placeholders every second
# Backs up every file it changes. Then in EACH console: papi ecloud download Server / Math / Bungee, papi reload, tab reload
set -e
python3 - <<'PY'
import re, shutil, time
V='/var/lib/pterodactyl/volumes'; ts=time.strftime('%Y%m%d-%H%M%S')
servers={'smp':'9b618852-57d9-4326-b2ae-506798142a97','diamond':'71ff3aec-d103-4466-a9cd-58c06500b906',
         'ffa':'7bf900c2-aa97-4fcf-a0a3-78d93c283de9','hub':'273057c1-36c0-4367-9a19-cbb3c3d42bb3'}
def save(f, old, new, what):
    if new != old: shutil.copy(f, f+'.bak-'+ts); open(f,'w',encoding='utf-8').write(new); print('   ', what)
for sid, vol in servers.items():
    print('==', sid)
    # --- TAB: local count + 1s refresh
    f=f'{V}/{vol}/plugins/TAB/config.yml'
    try:
        s=open(f,encoding='utf-8').read(); n=s
        n=n.replace(f'&b%bungee_{sid}% &8|','&b%server_online% &8|').replace(f'-{{bungee_{sid}}}%','-{server_online}%')
        math='%math_0_{bungee_total}-{server_online}%'
        want={'%server_online%':1000,'%bungee_total%':1000,math:1000}
        m=re.search(r'(?m)^placeholder-refresh-intervals:\n((?:[ ]+.*\n)*)', n)
        if m:
            body=m.group(1)
            body=re.sub(r'(?m)^(\s*default-refresh-interval:\s*)\d+', r'\g<1>500', body)
            for k,v in want.items():
                ks=re.escape(k)
                if re.search(rf'(?m)^\s*["\']?{ks}["\']?\s*:', body): body=re.sub(rf'(?m)^(\s*["\']?{ks}["\']?\s*:\s*)\d+', rf'\g<1>{v}', body)
                else: body+=f"  '{k}': {v}\n"
            n=n[:m.start(1)]+body+n[m.end(1):]
        else:
            n=n.rstrip('\n')+'\nplaceholder-refresh-intervals:\n  default-refresh-interval: 500\n'+''.join(f"  '{k}': {v}\n" for k,v in want.items())
        save(f,s,n,'TAB: own count is local, refreshes every second')
        if n==s: print('    TAB: already set')
    except FileNotFoundError: print('    no TAB')
    # --- PlaceholderAPI: ask Velocity for counts every 2s
    f=f'{V}/{vol}/plugins/PlaceholderAPI/config.yml'
    try:
        s=open(f,encoding='utf-8').read(); n=s
        if re.search(r'(?m)^\s+bungee:\s*\n\s+check_interval:', n):
            n=re.sub(r'(?m)^(\s+bungee:\s*\n\s+check_interval:\s*)\d+', r'\g<1>2', n)
        elif re.search(r'(?m)^expansions:\s*$', n):
            n=re.sub(r'(?m)^expansions:\s*$', 'expansions:\n  bungee:\n    check_interval: 2', n, count=1)
        else:
            n=n.rstrip('\n')+'\nexpansions:\n  bungee:\n    check_interval: 2\n'
        save(f,s,n,'PlaceholderAPI: network count every 2s')
        if n==s: print('    PlaceholderAPI: already set')
    except FileNotFoundError: print('    no PlaceholderAPI')
PY
chown -R pterodactyl:pterodactyl /var/lib/pterodactyl/volumes/{9b618852-57d9-4326-b2ae-506798142a97,71ff3aec-d103-4466-a9cd-58c06500b906,7bf900c2-aa97-4fcf-a0a3-78d93c283de9,273057c1-36c0-4367-9a19-cbb3c3d42bb3}/plugins/{TAB,PlaceholderAPI} 2>/dev/null || true
echo; echo "Now in EACH server console (hub, SpearMace, Diamond, FFA):"
echo "  papi ecloud download Server"; echo "  papi ecloud download Math"; echo "  papi ecloud download Bungee"; echo "  papi reload"; echo "  tab reload"
