#!/usr/bin/env python3
"""Copies the Moon Sword (Nexo item + model/texture files + FinalityBosses float effect) from Diamond to SpearMace,
with 12 attack damage on SpearMace. usage: copy.py <diamond plugins> <spearmace plugins> <backup dir>"""
import os, re, sys, glob, shutil
D, S, B = sys.argv[1], sys.argv[2], sys.argv[3]
os.makedirs(B, exist_ok=True)
def top_block(lines, key):
    for i, l in enumerate(lines):
        if l.rstrip() == key + ':':
            j = i + 1
            while j < len(lines) and (lines[j].strip() == '' or lines[j].startswith((' ', '#', '-'))): j += 1
            while j > i + 1 and lines[j - 1].strip() == '': j -= 1
            return i, j
    return None
def find_item(plugins):
    for f in sorted(glob.glob(os.path.join(plugins, 'Nexo/items/**/*.yml'), recursive=True)):
        if '.bak' in f: continue
        L = open(f, encoding='utf-8').read().split('\n')
        r = top_block(L, 'moon_sword')
        if r: return f, L, r
    return None, None, None
# ---- 1. Nexo item
df, DL, dr = find_item(D)
if not df: print('❌ moon_sword not found in Diamond Nexo items - nothing changed'); sys.exit(1)
blk = DL[dr[0]:dr[1]]
txt = '\n'.join(blk)
# 12 attack damage on SpearMace: Nexo amount 11 (+1 base); lore follows
txt = re.sub(r'(attribute:\s*(?:GENERIC_)?ATTACK_DAMAGE\s*\n\s*amount:\s*)[0-9.]+', r'\g<1>11', txt)
txt = re.sub(r'\b\d+ Attack Damage', '12 Attack Damage', txt)
blk = txt.split('\n')
sf, SL, sr = find_item(S)
if sf:
    shutil.copy2(sf, os.path.join(B, 'nexo-' + os.path.basename(sf)))
    SL[sr[0]:sr[1]] = blk; out = sf
else:
    out = os.path.join(S, 'Nexo/items/finality_moon.yml')
    SL = open(out, encoding='utf-8').read().split('\n') if os.path.exists(out) else []
    if SL: shutil.copy2(out, os.path.join(B, 'nexo-finality_moon.yml'))
    SL = SL + ([''] if SL and SL[-1].strip() else []) + blk
open(out, 'w', encoding='utf-8').write('\n'.join(SL).rstrip('\n') + '\n')
dmg = re.search(r'ATTACK_DAMAGE\s*\n\s*amount:\s*([0-9.]+)', txt)
print('✅ Nexo item moon_sword -> ' + os.path.relpath(out, S) + (' (12 attack damage)' if dmg else ' (no damage attribute found - check it in game)'))
# ---- 2. model / texture files: anything named *moon* in Diamond's Nexo pack that SpearMace lacks
n = 0
for f in glob.glob(os.path.join(D, 'Nexo/pack/**/*moon*'), recursive=True):
    if not os.path.isfile(f): continue
    rel = os.path.relpath(f, os.path.join(D, 'Nexo/pack'))
    dst = os.path.join(S, 'Nexo/pack', rel)
    if os.path.exists(dst) and open(dst, 'rb').read() == open(f, 'rb').read(): continue
    os.makedirs(os.path.dirname(dst), exist_ok=True); shutil.copy2(f, dst); n += 1
print('✅ pack files copied: %d' % n)
# ---- 3. FinalityBosses float effect (Moonstruck)
dc, sc = os.path.join(D, 'FinalityBosses/config.yml'), os.path.join(S, 'FinalityBosses/config.yml')
DC = open(dc, encoding='utf-8').read().split('\n'); SC = open(sc, encoding='utf-8').read().split('\n')
if any(l == '  moon_sword:' for l in SC): print('✅ Moonstruck effect already on SpearMace')
else:
    i = DC.index('  moon_sword:') if '  moon_sword:' in DC else -1
    if i < 0: print('⚠ no moon_sword effect in Diamond config - skipped')
    else:
        j = i + 1
        while j < len(DC) and DC[j].startswith('    '): j += 1
        eff = DC[i:j]
        shutil.copy2(sc, os.path.join(B, 'FinalityBosses-config.yml'))
        if 'weapon-effects:' in SC: k = SC.index('weapon-effects:'); SC[k + 1:k + 1] = eff
        else: SC += ['', 'weapon-effects:'] + eff
        open(sc, 'w', encoding='utf-8').write('\n'.join(SC)); print('✅ Moonstruck effect added (20% slow falling, 3s)')
