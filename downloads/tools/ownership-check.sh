#!/usr/bin/env bash
# Read-only: who owns custom weapons and Glacier armour on Diamond right now. Changes nothing. Prints no coordinates.
D=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906
T=$(mktemp -d); cat > "$T/own.py" <<'PY'
import os, re, sys, glob, gzip, zlib, struct, base64, json, sqlite3, collections, time
from multiprocessing import Pool
V = sys.argv[1].rstrip('/'); P = V + '/plugins'; T0 = time.time()
WEAP = ['glacier_blade','astral_riftblade','astral_dagger','astral_bow','demonic_cleaver','frostfang','elf_candy_cane','marrowfang','hex_wand','krampus_chain','nutcracker_sabre','soulreaper','moon_sword','moon_bow']
ARM = ['resin_helmet','resin_chestplate','resin_leggings','resin_boots']
OTHER = ['demon_wings','yeti_hide','demonedge_helmet','demonedge_chestplate','demonedge_leggings','demonedge_boots','glacier_pickaxe_1','glacier_pickaxe_2','glacier_pickaxe_3','mushroom_elytra','blossom_elytra','oak_elytra']
ALL = set(WEAP + ARM + OTHER)
NM = {'resin_helmet':'helmet','resin_chestplate':'chest','resin_leggings':'pants','resin_boots':'boots'}
def nbt(b):
    p = [0]
    def u(f, n):
        r = struct.unpack_from(f, b, p[0])[0]; p[0] += n; return r
    def s():
        n = u('>H', 2); r = b[p[0]:p[0]+n].decode('utf-8', 'replace'); p[0] += n; return r
    def v(t):
        if t == 1: return u('>b', 1)
        if t == 2: return u('>h', 2)
        if t == 3: return u('>i', 4)
        if t == 4: return u('>q', 8)
        if t == 5: return u('>f', 4)
        if t == 6: return u('>d', 8)
        if t == 7: n = u('>i', 4); p[0] += n; return None
        if t == 8: return s()
        if t == 9:
            e = u('>b', 1); n = u('>i', 4); return [v(e) for _ in range(n)] if n > 0 else []
        if t == 10:
            d = {}
            while True:
                k = u('>b', 1)
                if k == 0: return d
                a = s(); d[a] = v(k)
        if t == 11: n = u('>i', 4); p[0] += 4*n; return None
        if t == 12: n = u('>i', 4); p[0] += 8*n; return None
        raise ValueError('tag %d' % t)
    t = u('>b', 1); s(); return v(t)
def items(o, c):
    st = [o]
    while st:
        o = st.pop()
        if isinstance(o, list): st.extend(x for x in o if isinstance(x, (dict, list)))
        elif isinstance(o, dict):
            cd = o.get('components')
            if isinstance(cd, dict):
                pb = (cd.get('minecraft:custom_data') or {}); pb = pb.get('PublicBukkitValues') if isinstance(pb, dict) else None
                i = pb.get('nexo:id') if isinstance(pb, dict) else None
                if i in ALL: c[i] += int(o.get('count') or 1)
            st.extend(x for x in o.values() if isinstance(x, (dict, list)))
    return c
def region(f):
    out, n, lz, err = [], 0, 0, 0; ent = os.path.basename(os.path.dirname(f)) == 'entities'
    try: d = open(f, 'rb').read()
    except Exception: return f, out, 0, 0, 1
    for i in range(0, min(4096, len(d)), 4):
        o = int.from_bytes(d[i:i+3], 'big') * 4096
        if not o or o + 5 > len(d): continue
        ln = int.from_bytes(d[o:o+4], 'big'); k = d[o+4]; r = d[o+5:o+4+ln]; n += 1
        try:
            r = zlib.decompress(r) if k == 2 else gzip.decompress(r) if k == 1 else r if k == 3 else None
            if r is None: lz += 1; continue
            if b'nexo:id' not in r: continue
            x = nbt(r)
            for e in (x.get('Entities') if ent else x.get('block_entities')) or []:
                c = items(e, collections.Counter())
                if c: pos = e.get('Pos'); out.append((str(e.get('id')), None if ent else (e.get('x'), e.get('y'), e.get('z')), dict(c)))
        except Exception: err += 1
    return f, out, n, lz, err
def blob(t):
    c = collections.Counter()
    def cnt(b):
        for m in re.finditer(rb'nexo:id(?:"?\s*:\s*\\?"|..)([a-z0-9_]+)', b, re.S):
            i = m.group(1).decode()
            if i in ALL: c[i] += 1
    cnt(t)
    for m in re.finditer(rb'[A-Za-z0-9+/\r\n ]{80,}={0,2}', t):
        try: b = base64.b64decode(re.sub(rb'\s', b'', m.group(0)) + b'==')
        except Exception: continue
        cnt(b); i = b.find(b'\x1f\x8b\x08')
        while i >= 0:
            try: cnt(zlib.decompressobj(31).decompress(b[i:]))
            except Exception: pass
            i = b.find(b'\x1f\x8b\x08', i + 3)
    return c
def rd(f): return open(f, encoding='utf-8', errors='replace').read()
def main():
    names = {}
    try:
        for e in json.load(open(V + '/usercache.json')): names[e['uuid']] = e['name']
    except Exception: pass
    U = re.compile(r'[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}')
    L = sorted(glob.glob(V + '/logs/2026-12-*.log.gz')) + [V + '/logs/latest.log']; logs = []
    for f in L:
        m = re.match(r'2026-12-(\d\d)', os.path.basename(f))
        if m and int(m.group(1)) < 19: continue
        try: t = (gzip.open(f, 'rt', encoding='utf-8', errors='replace') if f.endswith('.gz') else open(f, encoding='utf-8', errors='replace')).read()
        except Exception: continue
        logs.append((m.group(1) + ' Dec' if m else 'today', t))
        for a, b in re.findall(r'UUID of player (\w+) is ([0-9a-f-]{36})', t): names.setdefault(b, a)
    team = {}
    for f in glob.glob(P + '/BetterTeams/teamInfo/*.yml'):
        t = rd(f); m = re.search(r'(?m)^name:\s*(.+)$', t); nm = (m.group(1).strip().strip('\'"') if m else os.path.basename(f)[:8])
        for u in re.findall(r"(?m)^\s*- '?(" + U.pattern + r")\s*,", t): team[u] = nm
    own = collections.defaultdict(collections.Counter); inv = collections.defaultdict(collections.Counter); warn = []
    for f in glob.glob(V + '/world*/playerdata/*.dat') + glob.glob(V + '/world*/players/data/*.dat'):
        u = os.path.basename(f)[:-4]
        if not U.fullmatch(u): continue
        try:
            b = open(f, 'rb').read(); b = gzip.decompress(b) if b[:2] == b'\x1f\x8b' else b
            if b'nexo:id' not in b: continue
            c = items(nbt(b), collections.Counter()); own[names.get(u, u[:8])].update(c); inv[names.get(u, u[:8])].update(c)
        except Exception as e: warn.append('player file %s: %s' % (names.get(u, u[:8]), e))
    vf = 0
    for f in glob.glob(P + '/PlayerVaults/newvaults/*'):
        m = U.search(os.path.basename(f))
        if not m or not os.path.isfile(f): continue
        vf += 1; own[names.get(m[0], m[0][:8])].update(blob(open(f, 'rb').read()))
    tstore = collections.defaultdict(collections.Counter)
    for f in glob.glob(P + '/BetterTeams/teamInfo/*.yml'):
        t = rd(f); m = re.search(r'(?m)^name:\s*(.+)$', t); c = blob(t.encode())
        if c: tstore[m.group(1).strip().strip('\'"') if m else '?'].update(c)
    rf = [os.path.join(d, x) for d, ds, fs in os.walk(V) if os.path.basename(d) in ('region', 'entities') and '/plugins' not in d and 'backup' not in d.lower() for x in fs if x.endswith('.mca')]
    con = None; db = P + '/CoreProtect/database.db'; cu = {}; cw = {}
    try:
        if os.path.exists(db):
            con = sqlite3.connect('file:%s?mode=ro' % db, uri=True, timeout=20); cu = dict(con.execute('select id,user from co_user')); cw = {b: a for a, b in con.execute('select id,world from co_world')}
    except Exception as e: con = None; warn.append('CoreProtect: %s' % e)
    chests = collections.Counter(); disp = collections.Counter(); unk = collections.Counter(); n = lz = er = 0
    name2 = {v: k for k, v in names.items()}
    with Pool(6) as pool:
        for f, out, a, b, c in pool.imap_unordered(region, rf, 4):
            n += a; lz += b; er += c
            w = os.path.relpath(f, V).split('/')[0]
            for kind, pos, it in out:
                if pos is None: disp.update(it); continue
                chests.update(it); who = None
                if con:
                    try:
                        r = con.execute('select user,count(*) n from co_container where wid=? and x=? and z=? and y between ? and ? and action=1 group by user order by n desc limit 5', (cw.get(w), pos[0], pos[2], pos[1]-1, pos[1]+1)).fetchall()
                        who = next((cu.get(x) for x, _ in r if not str(cu.get(x, '#')).startswith('#')), None)
                    except Exception as e:
                        warn.append('CoreProtect lookup: %s' % e); con = None
                if who: own[who].update(it)
                else: unk.update(it)
    fmt = lambda c, ks: ', '.join('%s %d' % (NM.get(k, k), c[k]) for k in ks if c[k]) or '-'
    W = lambda c: sum(c[k] for k in WEAP); full = lambda c: min(c[k] for k in ARM)
    print('OWNERSHIP CHECK - Diamond SMP (read-only)')
    print('player files with custom gear: %d | vaults read: %d | map chunks: %d | %.0fs' % (len(inv), vf, n, time.time() - T0))
    if lz: print('!! %d chunks use LZ4 and were NOT read' % lz)
    if er: print('!! %d unreadable chunks/files' % er)
    tot = collections.Counter(unk)
    for c in own.values(): tot.update(c)
    for c in tstore.values(): tot.update(c)
    print('\n== 1. TOTAL ON THE SERVER'); print('weapons (%d): %s' % (W(tot), fmt(tot, WEAP))); print('Glacier armour (%d): %s' % (sum(tot[k] for k in ARM), fmt(tot, ARM))); print('other: ' + fmt(tot, OTHER))
    print('\n== 2. BY PLAYER (inventory, ender chest, vaults, and chests they fill)')
    for p, c in sorted(own.items(), key=lambda z: -(W(z[1]) * 2 + sum(z[1][k] for k in ARM))):
        if W(c) + sum(c[k] for k in ARM) == 0: continue
        print('%s [%s] weapons %d: %s | armour: %s | full sets %d | %s' % (p, team.get(name2.get(p), 'no team'), W(c), fmt(c, WEAP), fmt(c, ARM), full(c), fmt(c, OTHER)))
    print('\n== 3. BY TEAM'); tm = collections.defaultdict(collections.Counter); mem = collections.Counter(team.values())
    for p, c in own.items():
        if name2.get(p) in team: tm[team[name2[p]]].update(c)
    for t, c in tstore.items(): tm[t].update(c)
    for t, c in sorted(tm.items(), key=lambda z: -W(z[1])):
        print('%s (%d members): weapons %d, armour pieces %d, full Glacier sets %d' % (t, mem[t], W(c), sum(c[k] for k in ARM), full(c)))
    print('\n== 4. NOT LINKED TO A PLAYER'); print('team storage: ' + ('; '.join('%s: %s' % (t, fmt(c, WEAP + ARM)) for t, c in tstore.items()) or '-')); print('chests with unknown owner: ' + fmt(unk, WEAP + ARM)); print('on the ground / frames / displays / mobs (not in totals): ' + fmt(disp, WEAP + ARM + OTHER))
    print('\n== 5. GIVEN OUT, FROM THE LOGS'); g = collections.Counter(); gw = collections.defaultdict(collections.Counter); keys = collections.Counter(); st = []; S = re.compile(r'[&§]x(?:[&§][0-9a-fA-F]){6}|[&§][0-9a-fk-orA-FK-OR]|\x1b\[[0-9;]*m')
    for day, t in logs:
        for l in t.split('\n'):
            if 'Chat Thread' in l or 'issued server command' in l: continue
            x = S.sub('', l)
            if day == '19 Dec' and x[1:9] < '12:55:00': continue
            m = re.search(r'You gave (\w+) (\d+) \S+ (\w+)!', x)
            if m and m[3] in ALL: g[m[3]] += int(m[2]); gw[m[3]][m[1]] += int(m[2]); continue
            m = re.search(r'\[AC\]\s+Given (\d+) (.*?)key\(s\) to (\w+)', x)
            if m: keys[m[3]] += int(m[1]); continue
            if '[FinalityStore] Delivering' in x: st.append('%s %s %s' % (day, x[1:6], x.split('Delivering:', 1)[1].strip()[:110]))
    for k in WEAP + ARM + OTHER:
        if g[k]: print('crates gave %d x %s: %s' % (g[k], k, ', '.join('%s %d' % z for z in gw[k].most_common(6))))
    print('all crate keys given (every type): %d | %s' % (sum(keys.values()), ', '.join('%s %d' % z for z in keys.most_common(12))))
    print('store deliveries (%d):' % len(st)); [print('  ' + re.sub(r'\b\d{1,3}(\.\d{1,3}){3}\b', '<ip>', z)) for z in st[-45:]]
    for z in sorted(set(warn))[:6]: print('note:', z)
    print('END')
if __name__ == '__main__': main()
PY
echo "Reading the map, this can take a few minutes..."
nice -n 19 python3 "$T/own.py" "$D" 2>&1 | tee /tmp/ownership.txt
rm -rf "$T"
