#!/usr/bin/env python3
# READ-ONLY audit for the Diamond SMP weapon/armour/rank changes. Changes nothing. Prints no secrets.
import os, re, glob
V = '/var/lib/pterodactyl/volumes'
D = V + '/71ff3aec-d103-4466-a9cd-58c06500b906/plugins'
SERVERS = {'SpearMace': '9b618852-57d9-4326-b2ae-506798142a97', 'Diamond': '71ff3aec-d103-4466-a9cd-58c06500b906',
           'FFA': '7bf900c2-aa97-4fcf-a0a3-78d93c283de9', 'Hub': '273057c1-36c0-4367-9a19-cbb3c3d42bb3'}
WEAP = re.compile(r'(SWORD|_AXE|^BOW$|CROSSBOW|MACE|TRIDENT|SPEAR)')
ARM = re.compile(r'(HELMET|CHESTPLATE|LEGGINGS|BOOTS)$')
try:
    import yaml
except ImportError:
    yaml = None
print('== 1. Diamond Nexo weapons + armour (id | file | material | attack dmg mod | enchants | armour attrs)')
for f in sorted(glob.glob(D + '/Nexo/items/**/*.yml', recursive=True)):
    if yaml is None: print('  (python3-yaml missing)'); break
    try: data = yaml.safe_load(open(f, encoding='utf-8')) or {}
    except Exception as e: print('  ! cannot read', f.split('/items/')[1], e); continue
    for iid, it in data.items():
        if not isinstance(it, dict): continue
        mat = str(it.get('material', ''))
        if not (WEAP.search(mat) or ARM.search(mat)): continue
        mods = it.get('AttributeModifiers') or []
        dmg = [m.get('amount') for m in mods if isinstance(m, dict) and 'ATTACK_DAMAGE' in str(m.get('attribute', '')).upper()]
        arm = [f"{str(m.get('attribute','')).split('_',1)[-1].lower()}={m.get('amount')}" for m in mods if isinstance(m, dict) and re.search('ARMOR|KNOCKBACK', str(m.get('attribute','')).upper())]
        ench = it.get('Enchantments') or {}
        print(f"  {iid} | {f.split('/items/')[1]} | {mat} | dmg {dmg or '-'} | {','.join(f'{k}{v}' for k,v in ench.items()) or '-'} | {' '.join(arm) or '-'}")
print('\n== 2. Diamond FinalityItems boss-weapons')
fi = D + '/FinalityItems/config.yml'
if yaml and os.path.exists(fi):
    bw = (yaml.safe_load(open(fi, encoding='utf-8')) or {}).get('boss-weapons') or {}
    for k, c in bw.items():
        st = c.get('stats') or c.get('attributes') or {}
        print(f"  {k} | {c.get('material')} | nexo {c.get('nexo-id','-')} | stats {st} | enchants {c.get('enchants')} | on-hit {list((c.get('on-hit') or {}).keys())}")
print('\n== 3. Netherite armour in Diamond loot / crates / vouchers (file: count)')
pat = re.compile(r'NETHERITE_(HELMET|CHESTPLATE|LEGGINGS|BOOTS)', re.I)
for f in glob.glob(D + '/AdvancedCrates/Crates/*.yml') + [D + '/FinalityBosses/loot.yml', D + '/FinalityChallenges/config.yml'] + glob.glob(D + '/*/loot*.yml'):
    if not os.path.isfile(f) or '.bak' in f: continue
    n = len(pat.findall(open(f, encoding='utf-8', errors='ignore').read()))
    if n: print(f"  {f.split('/plugins/')[1]}: {n}")
print('\n== 4. Plugins per server')
for name, vid in SERVERS.items():
    jars = sorted(os.path.basename(j)[:-4] for j in glob.glob(f'{V}/{vid}/plugins/*.jar'))
    print(f"  {name} ({len(jars)}): " + ', '.join(jars))
print('\n== 5. LuckPerms storage on Diamond (method only)')
lp = D + '/LuckPerms/config.yml'
if os.path.exists(lp):
    m = re.search(r'^storage-method:\s*(\S+)', open(lp, encoding='utf-8').read(), re.M); print('  storage-method:', m.group(1) if m else '?')
