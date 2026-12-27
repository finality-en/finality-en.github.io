#!/usr/bin/env bash
# Diamond SMP: fresh overworld, Nether and End on the SAME seed, without losing the pre-generated map.
# Only chunks saved since CUT (= players have been there) are removed; the game makes them again from the seed. Untouched chunks are already what the seed makes.
# Always kept: every WorldGuard region (spawn, warzone, End KOTH ...) + MARGIN, and the End's main island.
#   bash diamond-world.sh          preview, changes nothing (server can stay on)
#   GO=1 bash diamond-world.sh     applies (Diamond STOPPED). The old world is moved to a backup, with an undo script.
# CUT=2026-12-19T13:00 (UTC)  when play began, needed for GO=1
# MARGIN=48  extra blocks kept around the regions      ACCEPT=1  go ahead although something listed sits outside the kept area
set -uo pipefail
SID=71ff3aec-d103-4466-a9cd-58c06500b906; export CUT="${CUT:-}" VOLS="${VOLS:-/var/lib/pterodactyl/volumes}" GO="${GO:-0}" MARGIN="${MARGIN:-48}" ACCEPT="${ACCEPT:-0}" BK="${BK:-/root}" SID
export V="$VOLS/$SID"
[ -d "$V/plugins" ] && [ -f "$V/world/level.dat" ] || { echo "❌ Diamond's folder not found."; exit 1; }
PS=$(docker ps --no-trunc --format '{{.Names}}' 2>/dev/null) || { [ "$GO" = 1 ] && { echo "❌ Can't ask docker what is running. Nothing was changed."; exit 1; }; PS=""; }
if [ "$GO" = 1 ] && grep -q "$SID" <<<"$PS"; then echo "❌ Stop Diamond in the panel first. Nothing was changed."; exit 1; fi
python3 - <<'PY'
import calendar, collections, glob, gzip, hashlib, multiprocessing, os, random, re, shutil, struct, sys, time, zlib
os.nice(10)
E = os.environ; V, GO, BK, SID = E['V'], E['GO'] == '1', E['BK'], E['SID']; PL = V + '/plugins'; MC = -(-int(E['MARGIN']) // 16)
def die(m): print('❌ ' + m + ' Nothing was changed.'); sys.exit(1)
try: import yaml
except ImportError: die('python3-yaml is missing (apt install python3-yaml).')
Y = getattr(yaml, 'CSafeLoader', yaml.SafeLoader)
def h(n):
    for u in 'BKMG':
        if n < 1024 or u == 'G': return f'{n:.1f}{u}' if u == 'G' else f'{n:.0f}{u}'
        n /= 1024
DIM = {'world': '', 'world_nether': 'DIM-1', 'world_the_end': 'DIM1'}; SUB = ('region', 'entities', 'poi')
# ------------------------------------------------ level.dat (read; and cut one key out)
def nbt(b):
    pos = 0
    def take(f):
        nonlocal pos
        r = struct.unpack_from('>' + f, b, pos)[0]; pos += struct.calcsize(f); return r
    def s():
        nonlocal pos
        n = take('H'); r = b[pos:pos + n].decode('utf-8', 'replace'); pos += n; return r
    spans = {}
    def val(t, path):
        nonlocal pos
        if t in (1, 2, 3, 4, 5, 6): return take(' bhiqfd'[t])
        if t == 8: return s()
        if t in (7, 11, 12):
            n = take('i'); f = {7: 'b', 11: 'i', 12: 'q'}[t]; return [take(f) for _ in range(n)]
        if t == 9:
            k = take('b'); n = take('i'); return [val(k, path + '/[]') for _ in range(n)]
        if t == 10:
            o = {}
            while True:
                a = pos; k = take('b')
                if k == 0: return o
                n = s(); o[n] = val(k, path + '/' + n); spans[path + '/' + n] = (a, pos)
        raise ValueError(t)
    if take('b') != 10: raise ValueError('root')
    s(); return val(10, ''), spans
lv = {}
for w in DIM:
    p = f'{V}/{w}/level.dat'
    if not os.path.isfile(p): die(f'{w}/level.dat is missing.')
    try: raw = gzip.open(p).read(); lv[w] = (raw, *nbt(raw))
    except Exception as e: die(f'{w}/level.dat can\'t be read ({e}).')
    if not os.path.isdir(os.path.join(V, w, DIM[w], 'region')): die(f'No region folder for {w} where it should be.')
    if glob.glob(os.path.join(V, w, DIM[w], '*', '*.linear')): die(f'{w} uses .linear region files, this script only knows .mca.')
def seed(w):
    d = lv[w][1]['Data']; return d.get('WorldGenSettings', {}).get('seed', d.get('RandomSeed'))
if seed('world') is None: die("Can't find the seed in level.dat.")
# ------------------------------------------------ what stays: WorldGuard regions in the overworld + margin
boxes, notes, odd = {w: [] for w in ('world', 'world_nether', 'world_the_end')}, [], []
boxes['world_the_end'].append((-20, -20, 19, 19))      # main island
for w in DIM:
    p = f'{PL}/WorldGuard/worlds/{w}/regions.yml'
    try: R = (yaml.load(open(p, encoding='utf-8'), Y) or {}).get('regions') or {}
    except FileNotFoundError: R = {}
    except Exception: die(f"WorldGuard's regions for {w} can't be read.")
    for n, r in R.items():
        if r.get('type') == 'cuboid': xs = [r['min']['x'], r['max']['x']]; zs = [r['min']['z'], r['max']['z']]
        elif r.get('type') == 'poly2d': xs = [q['x'] for q in r['points']]; zs = [q['z'] for q in r['points']]
        else: continue
        x1, x2, z1, z2 = (int(min(xs)), int(max(xs)), int(min(zs)), int(max(zs))); t = f'{n} ({x1},{z1} to {x2},{z2})'
        if x2 - x1 > 1500 or z2 - z1 > 1500: odd.append(f'{w}: WorldGuard region {t} is huge, so it is NOT used to decide what stays'); continue
        boxes[w].append(((x1 >> 4) - MC, (z1 >> 4) - MC, (x2 >> 4) + MC, (z2 >> 4) + MC)); notes.append((w, t))
if not any(w == 'world' and n.startswith('spawn ') for w, n in notes) or not any(w == 'world' and n.startswith('warzone ') for w, n in notes): die('The WorldGuard regions "spawn" and "warzone" were not both found.')
kept = lambda w, cx, cz: any(a <= cx <= c and b <= cz <= d for a, b, c, d in boxes[w])
# ------------------------------------------------ things that plugins placed outside of it
pts = set()
def add(src, w, x, z):
    try: x, z = float(x), float(z)
    except (TypeError, ValueError): return
    if w in DIM and not kept(w, int(x // 16), int(z // 16)): pts.add((w, int(x // 16), int(z // 16), f'{w}: {src} at {x:.0f},{z:.0f}'))
S = re.compile(r'^\s*(world|world_nether|world_the_end)\s*[;:,| ]+(-?\d+(?:\.\d+)?)\s*[;:,| ]+(-?\d+(?:\.\d+)?)\s*[;:,| ]+(-?\d+(?:\.\d+)?)')
def walk(o, src):
    if isinstance(o, dict):
        q = {str(k).lower(): v for k, v in o.items()}
        if 'x' in q and 'z' in q: add(src, q.get('world') or q.get('world-name') or q.get('worldname'), q['x'], q['z'])
        for k, v in o.items(): walk(v, f'{src} > {k}' if src.count('>') < 3 else src)
    elif isinstance(o, list):
        for v in o: walk(v, src)
    elif isinstance(o, str):
        m = S.match(o)
        if m: add(src, m[1], m[2], m[4])
for name in ('FancyNpcs', 'FancyHolograms', 'AdvancedCrates', 'EliteLootbox', 'CMI/Saves', 'AxKoth', 'FinalityBosses', 'FinalityPvP', 'ArenaRegen', 'finality-classes', 'FinalityItems', 'FinalityBoosters', 'TeamEvents'):
    for f in glob.glob(f'{PL}/{name}/**/*.yml', recursive=True):
        if '.bak' in f or 'backup' in f.lower() or os.path.getsize(f) > 5_000_000: continue
        try: walk(yaml.load(open(f, encoding='utf-8'), Y), os.path.relpath(f, PL))
        except Exception: pass
D = lv['world'][1]['Data']; sp = D.get('spawn'); sx, sz = (sp['pos'][0], sp['pos'][2]) if isinstance(sp, dict) and 'pos' in sp else (D.get('SpawnX'), D.get('SpawnZ')); add('world spawn point', 'world', sx, sz)
# ------------------------------------------------ which chunks have been visited: every chunk has its last save time in the file header
M = re.compile(r'r\.(-?\d+)\.(-?\d+)\.mca$'); X = re.compile(r'c\.(-?\d+)\.(-?\d+)\.mcc$')
try: CUT = calendar.timegm(time.strptime(E['CUT'] or '2026-12-19T13:00', '%Y-%m-%dT%H:%M'))
except ValueError: die('CUT must look like 2026-12-19T13:00.')
print('Reading the map, this takes a few minutes ...', flush=True)
def hdr(p):
    with open(p, 'rb') as f: b = f.read(8192)
    return (struct.unpack('>1024I', b[:4096]), struct.unpack('>1024I', b[4096:])) if len(b) == 8192 else None
files, days, tot, size, pick = {}, {w: collections.Counter() for w in DIM}, collections.Counter(), collections.Counter(), collections.defaultdict(list)
touched = {w: set() for w in DIM}; random.seed(5); seen = collections.Counter()
for w in DIM:
    for s in SUB:
        d = os.path.join(V, w, DIM[w], s)
        if not os.path.isdir(d): continue
        for f in os.listdir(d):
            m = M.match(f); p = d + '/' + f
            if not m: continue
            a, b = int(m[1]) * 32, int(m[2]) * 32; files[p] = (w, s, a, b); size[w] += os.path.getsize(p); H = hdr(p)
            if not H: continue
            L, T = H
            if s == 'region':
                c = collections.Counter(t // 86400 for l, t in zip(L, T) if l); days[w].update(c); tot[w] += sum(c.values())
                for y in c:                      # a few random chunks of every day, to look inside
                    seen[w, y] += 1; r = pick[w, y]
                    if len(r) < 60 or random.random() < 60 / seen[w, y]:
                        i = random.choice([i for i in range(1024) if L[i] and T[i] // 86400 == y]); (r.append((p, i)) if len(r) < 60 else r.__setitem__(random.randrange(60), (p, i)))
            if max(T) >= CUT:
                for i in range(1024):
                    if L[i] and T[i] >= CUT: touched[w].add((a + i % 32, b + i // 32))
for w in DIM: touched[w] = {c for c in touched[w] if not kept(w, *c)}
def data(p, i):
    with open(p, 'rb') as f:
        f.seek(i * 4); l = int.from_bytes(f.read(4), 'big')
        if not l: return b''
        f.seek((l >> 8) * 4096); n, k = struct.unpack('>IB', f.read(5)); b = f.read(max(0, n - 1))
    try: return b if k == 3 else gzip.decompress(b) if k == 1 else zlib.decompress(b) if k == 2 else b''
    except Exception: return b''
def lived(pi):
    b = data(*pi); j = b.find(b'\x04\x00\x0dInhabitedTime'); return -1 if j < 0 else struct.unpack_from('>q', b, j + 16)[0]
def admin(pi):           # barrier / light blocks only exist in builds made by staff
    b = data(*pi); return b'\x00\x11minecraft:barrier' in b or b'\x00\x0fminecraft:light' in b
print('=== DIAMOND WORLD RESET ' + ('APPLY' if GO else 'PREVIEW'))
if not GO:
    print('\n📅 When chunks were last saved (UTC), and how many of a sample players had been near')
    for w in DIM:
        print('  ' + w)
        for y in sorted(days[w]):
            q = [lived(x) for x in pick[w, y]]; q = [x for x in q if x >= 0]
            print(f'    {time.strftime("%a %d %b %Y", time.gmtime(y * 86400))}: {days[w][y]:>10,} chunks, ' + (f'visited {sum(x > 0 for x in q)} of {len(q)}, longest {max(q) / 1200:.0f} min' if q else 'could not look inside'))
reg = {w: collections.defaultdict(list) for w in DIM}
for w in DIM:
    for cx, cz in touched[w]: reg[w][cx >> 5, cz >> 5].append((cz & 31) * 32 + (cx & 31))
aff = {p: reg[w][a >> 5, b >> 5] for p, (w, s, a, b) in files.items() if (a >> 5, b >> 5) in reg[w]}
print(f'\n🗑  RESET: everywhere saved since {time.strftime("%a %d %b %H:%M", time.gmtime(CUT))} UTC (made new again on the same seed)')
for w in DIM: print(f'  {w}: {len(touched[w]):,} of {tot[w]:,} chunks ({h(size[w])} on disk)')
print('\n🔒 KEPT, not a block changed'); print('  Untouched pre-generated map')
for w in DIM:
    n = [t for v, t in notes if v == w]
    if n: print(f'  {w}, with {MC * 16} blocks around it: ' + ', '.join(n))
print('  The End\'s main island (-320 to 319). World settings: seed, border, gamerules, spawn point, maps. All other worlds')
print('  Seed: the same in ' + ', '.join(w for w in DIM if seed(w) == seed('world')) + ''.join(f'; {w} has its own seed, which it also keeps' for w in DIM if seed(w) != seed('world')))
fight = lv['world_the_end'][1]['Data'].get('DragonFight')
if isinstance(fight, dict) and (fight.get('DragonKilled') or fight.get('PreviouslyKilled')): odd.append('world_the_end: the Ender Dragon has been killed')
odd += sorted(t for w, x, z, t in pts if (x, z) in touched[w])
Q = [(p, i) for p, L in aff.items() if files[p][1] == 'region' for i in L]
if len(Q) > 1_500_000: print(f'  (too many chunks to look for staff builds in all: checking 1,500,000 of {len(Q):,})'); Q = random.sample(Q, 1_500_000)
with multiprocessing.Pool(max(1, min(6, (os.cpu_count() or 2) // 2))) as pool: R = pool.map(admin, Q, chunksize=500)
grp = collections.Counter()
for (p, i), r in zip(Q, R):
    if r: w, _, a, b = files[p]; grp[w, (a + i % 32) // 8 * 128, (b + i // 32) // 8 * 128] += 1
odd += [f'{w}: {n} chunks with barrier/light blocks (staff build?) around {x},{z}' for (w, x, z), n in sorted(grp.items(), key=lambda k: -k[1])]
if odd:
    print('\n❓ WOULD BE RESET, but looks like something of yours (send this to Claude)')
    for o in odd[:80]: print('  ' + o)
    if len(odd) > 80: print(f'  ... and {len(odd) - 80} more')
else: print('\n✅ No NPCs, holograms, warps, crates or staff builds in what gets reset.')
dev = os.stat(V + '/world').st_dev
root = BK if os.stat(BK).st_dev == dev else os.path.dirname(E['VOLS'].rstrip('/'))
if os.stat(root).st_dev != dev: die('No place on the same disk for the backup.')
need = sum(os.path.getsize(p) for p in aff); free = shutil.disk_usage(root).free
print(f'\n💾 Backup of the {len(aff):,} map files that change: {h(need)} in {root} ({h(free)} free)')
if not GO: print('\nPREVIEW ONLY - nothing was changed.'); sys.exit()
if not E['CUT']: die('CUT is not set.')
if odd and E['ACCEPT'] != '1': die('Something of yours would be reset, see the list above.')
if not aff: die('There is nothing to reset.')
if free < need + 10e9: die('Less than 10 GB would be free.')
# ------------------------------------------------ apply
def mark():
    x = hashlib.sha256(); n = 0
    for p, (w, s, a, b) in sorted(files.items()):
        if not any(a <= c and a + 31 >= q and b <= e and b + 31 >= r for q, r, c, e in boxes[w]): continue
        z = open(p, 'rb').read()
        for i in range(1024):
            o = int.from_bytes(z[i * 4:i * 4 + 3], 'big') * 4096
            if o and kept(w, a + i % 32, b + i // 32): x.update(f'{w}{s}{a},{b},{i}'.encode() + z[o:o + z[i * 4 + 3] * 4096]); n += 1
    return n, x.hexdigest()
before = mark(); B = f'{root}/diamond-world-backup-{time.strftime("%Y%m%d-%H%M%S")}'; os.mkdir(B, 0o700)
open(B + '/undo.sh', 'w').write(f"""#!/usr/bin/env bash
# Puts the places that were reset back as they were. Anything built there since is lost. Stop Diamond first. Works once.
PS=$(docker ps --no-trunc --format '{{{{.Names}}}}') || {{ echo "Can't ask docker. Nothing was changed."; exit 1; }}
grep -q {SID} <<<"$PS" && {{ echo "Stop Diamond first. Nothing was changed."; exit 1; }}
cd '{B}/files' && find . -type f -print0 | while IFS= read -r -d '' f; do mv -f "$f" '{V}'/"$f" || exit 1; done && echo "✅ The old world is back. Start Diamond."
""")
print(f'\nUndo (Diamond stopped): bash {B}/undo.sh\nWorking, don\'t start Diamond yet ...', flush=True); done = 0
for k, (p, L) in enumerate(aff.items()):
    w, s, a, b = files[p]; q = f'{B}/files/{os.path.relpath(p, V)}'; os.makedirs(os.path.dirname(q), exist_ok=True); st = os.stat(p); drop = set(L)
    for i in L:
        c = os.path.join(os.path.dirname(p), f'c.{a + i % 32}.{b + i // 32}.mcc')
        if os.path.exists(c): os.rename(c, os.path.join(os.path.dirname(q), os.path.basename(c)))
    H = hdr(p); done += sum(1 for i in L if H and H[0][i]) if s == 'region' else 0
    if H and any(H[0][i] and i not in drop for i in range(1024)):
        shutil.copy2(p, p + '.new'); os.chown(p + '.new', st.st_uid, st.st_gid)
        with open(p + '.new', 'r+b') as o:
            t = bytearray(o.read(8192))
            for i in L: t[i * 4:i * 4 + 4] = b'\0' * 4; t[4096 + i * 4:4100 + i * 4] = b'\0' * 4
            o.seek(0); o.write(t)
        os.rename(p, q); os.rename(p + '.new', p)
    else: os.rename(p, q)
    if k % 1000 == 999: print(f'  {k + 1:,} of {len(aff):,} files', flush=True)
files = {p: v for p, v in files.items() if os.path.exists(p)}
print(f'✅ World reset: {done:,} chunks'); print(f'✅ Spawn, warzone and End builds unchanged ({before[0]:,} chunk records checked)' if mark() == before else '⚠ Something around spawn changed. Run the undo and send this to Claude')
print('➡ Start Diamond.')
PY
