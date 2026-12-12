import re, sys, os, glob, shutil
P = sys.argv[1]
f = os.path.join(P, 'Nexo/items/weapons.yml')
L = open(f, encoding='utf-8').read().split('\n')
shutil.copy2(f, f + '.bak-moonlore')
ind = lambda l: len(l) - len(l.lstrip(' '))
def item(iid):
    s = L.index(iid + ':'); e = s + 1
    while e < len(L) and (L[e].strip() == '' or L[e].startswith(' ') or L[e].lstrip().startswith('#')): e += 1
    while e > s + 1 and L[e - 1].strip() == '': e -= 1
    return s, e
def key(s, e, k):
    for i in range(s + 1, e):
        if re.match(r'^  ' + k + r':', L[i]):
            j = i + 1
            while j < e and (L[j].startswith('   ') or L[j].startswith('  -')): j += 1
            return i, j
    return None
def add_lore(iid, lines, marker):
    s, e = item(iid)
    if any(marker in L[i] for i in range(s, e)): print(f'  {iid}: lore already there'); return
    k = key(s, e, 'lore')
    new = ['  - ' + "'" + x.replace("'", "''") + "'" for x in lines]
    if k:
        a, b = k
        if '[' in L[a]:   # inline list -> rewrite as block
            items = re.findall(r"'((?:[^']|'')*)'|\"([^\"]*)\"", L[a])
            old = ['  - ' + "'" + (x or y) + "'" for x, y in items]
            L[a:b] = ['  lore:'] + old + new
        else:
            L[b:b] = new
    else:
        L[e:e] = ['  lore:'] + new
    print(f'  {iid}: lore added')
# glacier blade -> 10 attack damage (Nexo amount 9)
s, e = item('glacier_blade'); done = False
for i in range(s, e):
    if 'GENERIC_ATTACK_DAMAGE' in L[i]:
        for j in range(i, min(i + 4, e)):
            if L[j].strip().startswith('amount:'): L[j] = re.sub(r'amount:.*', 'amount: 9', L[j]); done = True; break
    L[i] = re.sub(r'\b\d+ Attack Damage', '10 Attack Damage', L[i])
print('  glacier_blade: 10 attack damage' if done else '  glacier_blade: no damage line found')
add_lore('moon_sword', ['', '<#C9D6FF>☾ Moonstruck', '<gray>Full-strength hits have a <white>20%</white> chance', '<gray>to make your target <white>float</white> for <white>3s</white>.', '<dark_gray>(players and mobs, 8s per-target cooldown)'], 'Moonstruck')
add_lore('moon_bow', ['', '<#9FE8FF>❄ Lunar Frost', '<gray>Fully charged shots have a <white>20%</white> chance to', '<gray>burst: <white>4 damage</white> + <white>2s freeze</white> to everything', '<gray>within <white>3 blocks</white> of where it lands.', '<dark_gray>(8s per-target cooldown)'], 'Lunar Frost')
open(f, 'w', encoding='utf-8').write('\n'.join(L))
fb = os.path.join(P, 'FinalityBosses/config.yml')
t = open(fb, encoding='utf-8').read()
print('  FinalityBosses moon effects in config:', 'YES' if '  moon_sword:' in t and '  moon_bow:' in t else 'NO - run diamond-weapons.sh')
print('  FinalityBosses jar:', ', '.join(os.path.basename(x) for x in glob.glob(os.path.join(P, 'FinalityBosses-*.jar'))))
