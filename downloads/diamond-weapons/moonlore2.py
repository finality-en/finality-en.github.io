import re, sys, os, shutil
P = sys.argv[1]
f = os.path.join(P, 'Nexo/items/weapons.yml')
L = open(f, encoding='utf-8').read().split('\n')
shutil.copy2(f, f + '.bak-moonlore2')
LORE = {
    'moon_sword': ['<#C9D6FF>11 Attack Damage', '<#F2F5FF>20% chance to make your target float', '',
                   '<gray>Forged from a shard of fallen', '<gray>moonlight. Gravity <#C9D6FF>lets go</#C9D6FF> on impact.'],
    'moon_bow':   ['<#9FE8FF>Full draw: 20% chance to burst', '<#E6F7FF>4 damage + freeze to all nearby', '',
                   '<gray>Strung with frozen moonlight.', '<gray>Every arrow carries the <#9FE8FF>cold</#9FE8FF>.'],
}
def item(iid):
    s = L.index(iid + ':'); e = s + 1
    while e < len(L) and (L[e].strip() == '' or L[e].startswith(' ') or L[e].lstrip().startswith('#')): e += 1
    while e > s + 1 and L[e - 1].strip() == '': e -= 1
    return s, e
for iid, lines in LORE.items():
    if iid + ':' not in L: print(f'  {iid}: not found'); continue
    s, e = item(iid)
    new = ['  lore:'] + ['  - ' + "'" + x.replace("'", "''") + "'" for x in lines]
    a = next((i for i in range(s + 1, e) if re.match(r'^  lore:', L[i])), None)
    if a is None: L[e:e] = new
    else:
        b = a + 1
        while b < e and (L[b].startswith('   ') or L[b].startswith('  -')): b += 1
        L[a:b] = new
    print(f'  {iid}: lore set (Frostfang style)')
open(f, 'w', encoding='utf-8').write('\n'.join(L))
