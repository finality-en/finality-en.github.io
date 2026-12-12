#!/usr/bin/env python3
"""Makes Stars' tablist ping update like Finality's: copies SpearMace's TAB refresh interval for %ping% / %player_ping%
   (or 5 s if SpearMace doesn't set one), so short spikes aren't shown. Backs up Stars' TAB config. Run 'tab reload' after."""
import re, shutil
V = '/var/lib/pterodactyl/volumes'
SM = V + '/9b618852-57d9-4326-b2ae-506798142a97/plugins/TAB/config.yml'
ST = V + '/5e4107df-0a30-4a91-bfa2-40db8084d318/plugins/TAB/config.yml'
def block(L, key):
    i = next((k for k, l in enumerate(L) if re.match(r'^' + key + r':\s*$', l)), None)
    if i is None: return None, None
    e = i + 1
    while e < len(L) and (L[e].startswith(' ') or not L[e].strip() or L[e].lstrip().startswith('#')): e += 1
    return i, e
sm = open(SM, encoding='utf-8').read().split('\n')
i, e = block(sm, 'placeholder-refresh-intervals')
fin = {}
if i is not None:
    for l in sm[i + 1:e]:
        m = re.match(r"^\s+['\"]?(%[a-z_-]+%|default-refresh-interval)['\"]?:\s*(-?\d+)", l)
        if m: fin[m.group(1)] = int(m.group(2))
po_i, po_e = block(sm, 'playerlist-objective')
fin_obj = '\n'.join(sm[po_i:po_e]) if po_i is not None else '(none)'
print('Finality (SpearMace) refresh:', {k: v for k, v in fin.items() if 'ping' in k or k.startswith('default')} or '(not set)')
want = fin.get('%ping%') or fin.get('%player_ping%') or fin.get('default-refresh-interval')
if not want or want < 3000: want = max(want or 0, 5000)
st = open(ST, encoding='utf-8').read().split('\n'); shutil.copy2(ST, ST + '.bak-ping')
i, e = block(st, 'placeholder-refresh-intervals')
if i is None: st += ['placeholder-refresh-intervals:']; i, e = len(st) - 1, len(st)
for ph in ('%ping%', '%player_ping%'):
    j = next((x for x in range(i + 1, e) if re.match(r"^\s+['\"]?" + re.escape(ph) + r"['\"]?:", st[x])), None)
    line = f"  '{ph}': {want}"
    if j is not None: st[j] = line
    else: st.insert(i + 1, line); e += 1
open(ST, 'w', encoding='utf-8').write('\n'.join(st))
print(f'✅ Stars: %ping% and %player_ping% now refresh every {want / 1000:g}s (was every update) -> short spikes are smoothed out')
print('\nFor comparison, Finality\'s ping column setting (playerlist-objective):'); print(fin_obj)
