#!/usr/bin/env python3
"""Diamond SMP weapon / armour rebalance. Edits files in place (the shell wrapper backs them up first).
Text-level edits only, so comments and layout in every file are kept.
usage: edit.py <plugins dir> [--dry]
"""
import os, re, sys, glob

P = sys.argv[1]
DRY = '--dry' in sys.argv
log = lambda s: print(s)

SWORD_DMG = 10          # Nexo amount: 1 base + 10 = 11 attack damage
MARROW_DMG = 11         # 12 attack damage
SPEED = -2.4            # 1.6 attack speed, same as a netherite sword
STD_ENCH = [('sharpness', 5), ('unbreaking', 3), ('mending', 1)]
# swords whose damage comes from FinalityItems boss-weapons (Nexo must NOT also add damage, or it would stack)
FI_SWORDS = {'krampus_chain', 'nutcracker_sabre', 'hex_wand'}
NEXO_SWORDS = {'elf_candy_cane', 'frostfang', 'marrowfang', 'glacier_blade', 'demonic_cleaver', 'astral_dagger',
               'astral_riftblade', 'moon_sword', 'resin_sword'}
ARMOUR = {'demonedge_helmet', 'demonedge_chestplate', 'demonedge_leggings', 'demonedge_boots',
          'resin_helmet', 'resin_chestplate', 'resin_leggings', 'resin_boots', 'yeti_hide'}
SKIP_FILES = {'unused.yml'}

# ----------------------------------------------------------------- tiny line-based YAML block editor
def indent(l): return len(l) - len(l.lstrip(' '))
def blank(l): return l.strip() == '' or l.lstrip().startswith('#')

def blocks(lines, ind):
    """yield (key, start, end) for keys at exactly this indent (end exclusive)"""
    i, n = 0, len(lines)
    while i < n:
        l = lines[i]
        m = re.match(r'^' + ' ' * ind + r'([A-Za-z0-9_\-]+):(.*)$', l)
        if m and indent(l) == ind:
            j = i + 1
            while j < n:
                x = lines[j]
                if blank(x) or indent(x) > ind or (ind > 0 and indent(x) == ind and x.lstrip().startswith('- ')): j += 1; continue
                break
            k = j
            while k > i + 1 and blank(lines[k - 1]): k -= 1   # trailing comments/blank lines belong to what follows
            yield m.group(1), i, k
            i = j
        else:
            i += 1

def find(lines, key, s, e, ind):
    sub = lines[s:e]
    for k, a, b in blocks(sub, ind):
        if k == key: return s + a, s + b
    return None

def field_indent(lines, s, e):
    for l in lines[s + 1:e]:
        if not blank(l): return indent(l)
    return indent(lines[s]) + 2

def set_block(lines, s, e, key, new, ind):
    """replace key (and its children) inside [s,e) with `new` lines; append at the end if missing. returns new e"""
    f = find(lines, key, s, e, ind)
    if f:
        a, b = f
        lines[a:b] = new
        return e - (b - a) + len(new)
    lines[e:e] = new
    return e + len(new)

def read_ench(lines, s, e, ind):
    f = find(lines, 'Enchantments', s, e, ind)
    if not f: return {}
    a, b = f
    head = lines[a].split(':', 1)[1].strip()
    out = {}
    if head.startswith('{'):
        for k, v in re.findall(r'([a-z_]+)\s*:\s*(\d+)', head): out[k] = int(v)
    for l in lines[a + 1:b]:
        m = re.match(r'^\s+([a-z_:]+)\s*:\s*(\d+)\s*$', l)
        if m: out[m.group(1)] = int(m.group(2))
    return out

def ench_lines(ind, ench):
    return [' ' * ind + 'Enchantments:'] + [' ' * (ind + 2) + f'{k}: {v}' for k, v in ench]

# ----------------------------------------------------------------- 1. Nexo items
changed = {}
seen = set()
for f in sorted(glob.glob(os.path.join(P, 'Nexo/items/**/*.yml'), recursive=True)):
    if os.path.basename(f) in SKIP_FILES or '.bak' in f: continue
    lines = open(f, encoding='utf-8').read().split('\n')
    orig = list(lines)
    # walk items from the bottom so indexes stay valid
    items = list(blocks(lines, 0))
    for iid, s, e in reversed(items):
        seen.add(iid)
        fi = field_indent(lines, s, e)
        mm = find(lines, 'material', s, e, fi)
        mat = lines[mm[0]].split(':', 1)[1].strip().strip("'\"") if mm else ''
        did = []
        if iid in NEXO_SWORDS or iid in FI_SWORDS:
            if iid == 'moon_sword' and mat != 'NETHERITE_SWORD' and mm:
                lines[mm[0]] = ' ' * fi + 'material: NETHERITE_SWORD'; did.append(f'{mat}->NETHERITE_SWORD')
            e = set_block(lines, s, e, 'Enchantments', ench_lines(fi, STD_ENCH), fi); did.append('enchants=sharp5/unb3/mending')
            if iid in NEXO_SWORDS:
                dmg = MARROW_DMG if iid == 'marrowfang' else SWORD_DMG
                attrs = [' ' * fi + 'AttributeModifiers:',
                         ' ' * fi + '- attribute: GENERIC_ATTACK_DAMAGE', ' ' * fi + f'  amount: {dmg}', ' ' * fi + '  operation: ADD_NUMBER', ' ' * fi + '  slot: MAINHAND',
                         ' ' * fi + '- attribute: GENERIC_ATTACK_SPEED', ' ' * fi + f'  amount: {SPEED}', ' ' * fi + '  operation: ADD_NUMBER', ' ' * fi + '  slot: MAINHAND']
                e = set_block(lines, s, e, 'AttributeModifiers', attrs, fi); did.append(f'{dmg + 1} attack damage')
                want = '12' if iid == 'marrowfang' else '11'
                for i in range(s, e):
                    if re.search(r'\b\d+ Attack Damage', lines[i]):
                        new = re.sub(r'\b\d+ Attack Damage', want + ' Attack Damage', lines[i])
                        if new != lines[i]: lines[i] = new; did.append('lore')
        elif mat in ('BOW', 'CROSSBOW'):
            ench = read_ench(lines, s, e, fi)
            if ench.get('power', 0) > 6:
                ench['power'] = 6
                e = set_block(lines, s, e, 'Enchantments', ench_lines(fi, list(ench.items())), fi); did.append('power->6')
        if iid in ARMOUR:
            if mat.startswith('NETHERITE_') and mm:
                lines[mm[0]] = ' ' * fi + 'material: ' + mat.replace('NETHERITE_', 'DIAMOND_'); did.append(mat + '->' + mat.replace('NETHERITE_', 'DIAMOND_'))
            if iid.startswith('resin_'):
                ench = read_ench(lines, s, e, fi)
                if ench.get('protection', 0) > 4:
                    ench['protection'] = 4
                    e = set_block(lines, s, e, 'Enchantments', ench_lines(fi, list(ench.items())), fi); did.append('protection->4')
            # drop any netherite-strength attribute lines on Nexo armour (diamond defaults apply)
            if find(lines, 'AttributeModifiers', s, e, fi) and iid != 'yeti_hide':
                a, b = find(lines, 'AttributeModifiers', s, e, fi); del lines[a:b]; e -= (b - a); did.append('removed armour attributes')
            if iid == 'yeti_hide':
                for i in range(s, e):
                    lines[i] = lines[i].replace('over netherite', 'over diamond').replace('Netherite-strength', 'Diamond-strength')
        if did: changed.setdefault(os.path.relpath(f, P), []).append(f'{iid}: ' + ', '.join(did))
    if lines != orig and not DRY: open(f, 'w', encoding='utf-8').write('\n'.join(lines))
for f, items in changed.items():
    log(f'✅ {f}'); [log('     ' + x) for x in items]
missing = (NEXO_SWORDS | FI_SWORDS | ARMOUR) - seen
if missing: log('⚠  not found in Nexo (skipped): ' + ', '.join(sorted(missing)))

# ----------------------------------------------------------------- 2. FinalityItems boss-weapons + explosion cap
fic = os.path.join(P, 'FinalityItems/config.yml')
if os.path.exists(fic):
    L = open(fic, encoding='utf-8').read().split('\n')
    bw = find(L, 'boss-weapons', 0, len(L), 0)
    did = []
    if bw:
        s0, e0 = bw
        for iid in ['yeti_hide', 'krampus_chain', 'nutcracker_sabre', 'hex_wand']:
            f = find(L, iid, s0, e0, 2)
            if not f: did.append(f'{iid}: not in config'); continue
            s, e = f; before = e - s
            if iid in FI_SWORDS:
                e = set_block(L, s, e, 'damage', ['    damage: 11'], 4)
                e = set_block(L, s, e, 'attack-speed', ['    attack-speed: 1.6'], 4)
                e = set_block(L, s, e, 'enchants', ['    enchants: {sharpness: 5, unbreaking: 3, mending: 1}'], 4)
                did.append(f'{iid}: 11 dmg, 1.6 speed, sharp5/unb3/mending')
            else:
                e = set_block(L, s, e, 'material', ['    material: DIAMOND_CHESTPLATE'], 4)
                e = set_block(L, s, e, 'attributes', ['    attributes:', "      - 'armor 8 add_number chest'",
                                                      "      - 'armor_toughness 2 add_number chest'", "      - 'max_health 4 add_number chest'"], 4)
                for i in range(s, e):
                    if L[i].lstrip().startswith('lore:'):
                        L[i] = (L[i].replace("'&b🛡 +15% Knockback Resistance', ", '').replace(", '&b🛡 +15% Knockback Resistance'", '')
                                .replace('over netherite', 'over diamond').replace('Netherite-strength', 'Diamond-strength'))
                did.append('yeti_hide: diamond chestplate (8 armour, 2 toughness), +2 hearts, no knockback resistance')
            e0 += (e - s) - before
    cap = find(L, 'explosion-cap', 0, len(L), 0)
    block = ['explosion-cap:', '  enabled: true', '  max-damage: 12.0', '  tnt-minecarts: true', '  beds-and-anchors: true']
    if cap: L[cap[0]:cap[1]] = block
    else: L += ['', '# Explosion cap: no single TNT minecart / bed / respawn anchor explosion takes more than 6 hearts (after armour, absorption included).'] + block
    did.append('explosion-cap ON: max 12 HP (6 hearts) per TNT minecart / bed / anchor explosion')
    if not DRY: open(fic, 'w', encoding='utf-8').write('\n'.join(L))
    log('✅ FinalityItems/config.yml'); [log('     ' + x) for x in did]
else:
    log('❌ FinalityItems/config.yml not found')

# ----------------------------------------------------------------- 3. FinalityBosses weapon-effects for the Moon weapons
fbc = os.path.join(P, 'FinalityBosses/config.yml')
if os.path.exists(fbc):
    L = open(fbc, encoding='utf-8').read().split('\n')
    add = []
    if not any(l == '  moon_sword:' for l in L):
        add += ['  moon_sword:', '    swing-particles: false', '    float:                       # full-strength hits only, players AND mobs',
                '      enabled: true', '      chance: 20', '      seconds: 3', '      cooldown-seconds: 8',
                "      message: '&f&lMOONSTRUCK! &7by &f{player}&7''s Moon Sword'"]
    if not any(l == '  moon_bow:' for l in L):
        add += ['  moon_bow:', '    swing-particles: false', '    splash:                      # fully charged shots only',
                '      enabled: true', '      chance: 20', '      min-force: 0.95', '      radius: 3', '      damage: 4',
                '      freeze-seconds: 2', '      slowness-level: 4', '      cooldown-seconds: 8',
                "      message: '&b&lFROZEN! &7by &f{player}&7''s Moon Bow'"]
    if add:
        if 'weapon-effects:' in L:
            i = L.index('weapon-effects:'); L[i + 1:i + 1] = add
        else: L += ['', 'weapon-effects:'] + add
        if not DRY: open(fbc, 'w', encoding='utf-8').write('\n'.join(L))
    log('✅ FinalityBosses/config.yml: Moon Sword float (20%, 3s) + Moon Bow splash freeze (20%, full charge)' if add else '✅ Moon weapon effects already there')

# ----------------------------------------------------------------- 4. netherite armour out of crates / loot
for f in [os.path.join(P, 'AdvancedCrates/Crates/relic.yml'), os.path.join(P, 'AdvancedCrates/Crates/endkoth.yml'),
          os.path.join(P, 'FinalityBosses/loot.yml'), os.path.join(P, 'FinalityChallenges/config.yml')]:
    if not os.path.exists(f): continue
    t = open(f, encoding='utf-8').read()
    n = len(re.findall(r'NETHERITE_(HELMET|CHESTPLATE|LEGGINGS|BOOTS)', t)) + len(re.findall(r'netherite_(helmet|chestplate|leggings|boots)', t))
    if not n: continue
    t2 = re.sub(r'NETHERITE_(HELMET|CHESTPLATE|LEGGINGS|BOOTS)', r'DIAMOND_\1', t)
    t2 = re.sub(r'netherite_(helmet|chestplate|leggings|boots)', r'diamond_\1', t2)
    t2 = re.sub(r'Netherite (Helmet|Chestplate|Leggings|Boots)', r'Diamond \1', t2)
    if not DRY: open(f, 'w', encoding='utf-8').write(t2)
    log(f'✅ {os.path.relpath(f, P)}: {n} netherite armour piece(s) -> diamond (same enchants)')
log('DRY RUN - nothing written' if DRY else 'all edits written')
