#!/usr/bin/env python3
# usage: patch.py <FinalityItems config.yml> <CMI Kits.yml>
# Rank armour (emerald/obsidian, diamond + netherite tiers) gets Curse of Vanishing + "Vanishes on death." lore,
# in the FinalityItems config AND in the Emerald/Obsidian kit items stored in CMI.
import sys, re, gzip, base64, struct
cfg, kits = sys.argv[1], sys.argv[2]
KEY = re.compile(r'^  (emerald|obsidian)(_netherite)?_(helmet|chestplate|pants|boots):\s*$')

# ---- config
lines = open(cfg).read().split('\n'); out = []; inside = False; nc = 0
for l in lines:
    if re.match(r'^  \S', l): inside = bool(KEY.match(l))
    elif l and not l.startswith(' '): inside = False
    if inside and l.startswith('    enchants: {') and 'vanishing_curse' not in l:
        l = l.rstrip()[:-1] + ', vanishing_curse: 1}'; nc += 1
    if inside and l.startswith('    lore: [') and 'Vanishes on death' not in l:
        l = l.rstrip()[:-1] + ", '', '&c✖ Vanishes on death.']"
    out.append(l)
open(cfg, 'w').write('\n'.join(out)); print('config: curse added to', nc, 'pieces (want 16)')

# ---- minimal NBT reader/writer (keeps every tag type)
def rd(b, i, t):
    if t == 1: return b[i:i+1], i+1
    if t == 2: return b[i:i+2], i+2
    if t in (3, 5): return b[i:i+4], i+4
    if t in (4, 6): return b[i:i+8], i+8
    if t == 7: n = struct.unpack('>i', b[i:i+4])[0]; return b[i:i+4+n], i+4+n
    if t == 8: n = struct.unpack('>H', b[i:i+2])[0]; return b[i+2:i+2+n].decode('utf8'), i+2+n
    if t == 9:
        et = b[i]; n = struct.unpack('>i', b[i+1:i+5])[0]; i += 5; v = []
        for _ in range(n): x, i = rd(b, i, et); v.append(x)
        return (et, v), i
    if t == 10:
        v = []
        while True:
            tt = b[i]; i += 1
            if tt == 0: return v, i
            n = struct.unpack('>H', b[i:i+2])[0]; name = b[i+2:i+2+n].decode('utf8'); i += 2+n
            x, i = rd(b, i, tt); v.append([name, tt, x])
    if t == 11: n = struct.unpack('>i', b[i:i+4])[0]; return b[i:i+4+4*n], i+4+4*n
    if t == 12: n = struct.unpack('>i', b[i:i+4])[0]; return b[i:i+4+8*n], i+4+8*n
    raise ValueError(t)
def s(x): e = x.encode('utf8'); return struct.pack('>H', len(e)) + e
def wr(t, v):
    if t == 8: return s(v)
    if t == 9: et, items = v; return bytes([et]) + struct.pack('>i', len(items)) + b''.join(wr(et, x) for x in items)
    if t == 10: return b''.join(bytes([tt]) + s(n) + wr(tt, x) for n, tt, x in v) + b'\x00'
    return v
def get(c, name): return next((e for e in c if e[0] == name), None)

def patch_item(raw):
    t = raw[0]; n = struct.unpack('>H', raw[1:3])[0]; root, _ = rd(raw, 3+n, 10)
    cd = get(root, 'components')
    if not cd: return None
    comp = cd[2]; data = get(comp, 'minecraft:custom_data')
    pbv = data and get(data[2], 'PublicBukkitValues'); bid = pbv and get(pbv[2], 'finalitybosses:boss_item')
    if not bid or not re.match(r'^(emerald|obsidian)(_netherite)?_(helmet|chestplate|pants|boots)$', bid[2]): return None
    ench = get(comp, 'minecraft:enchantments')
    if ench is None: ench = ['minecraft:enchantments', 10, []]; comp.append(ench)
    target = ench[2]; lv = get(target, 'levels')
    if lv: target = lv[2]
    if not get(target, 'minecraft:vanishing_curse'): target.append(['minecraft:vanishing_curse', 3, struct.pack('>i', 1)])
    lore = get(comp, 'minecraft:lore')
    if lore and not any(isinstance(x, list) and any(e[0] == 'text' and 'Vanishes' in str(e[2]) for e in x) for x in lore[2][1]):
        et = lore[2][0]
        if et == 10:
            lore[2][1].append([['text', 8, '']])
            lore[2][1].append([['italic', 1, b'\x00'], ['color', 8, 'red'], ['text', 8, '✖ Vanishes on death.']])
    new = bytes([t]) + raw[1:3+n] + wr(10, root)
    return None if new == raw else new

src = open(kits).read(); count = 0
def fix(m):
    global count
    try: raw = gzip.decompress(base64.b64decode(m.group(2)))
    except Exception: return m.group(0)
    new = patch_item(raw)
    if new is None: return m.group(0)
    count += 1; return m.group(1) + base64.b64encode(gzip.compress(new, mtime=0)).decode()
open(kits, 'w').write(re.sub(r'(?m)^(\s+)([A-Za-z0-9+/=]{40,})$', fix, src))
print('kits: curse added to', count, 'kit pieces (want 8)')
