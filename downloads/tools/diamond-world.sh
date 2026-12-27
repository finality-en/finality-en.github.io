#!/usr/bin/env bash
# Diamond SMP: fresh overworld, Nether and End on the SAME seed. Spawn + warzone (every WorldGuard region in the overworld) stay exactly as they are.
#   bash diamond-world.sh          preview, changes nothing (server can stay on)
#   GO=1 bash diamond-world.sh     applies (Diamond STOPPED). The old world is moved to a backup, with an undo script.
# MARGIN=48  extra blocks kept around the regions      ACCEPT=1  go ahead although something listed sits outside the kept area
set -uo pipefail
SID=71ff3aec-d103-4466-a9cd-58c06500b906; export VOLS="${VOLS:-/var/lib/pterodactyl/volumes}" GO="${GO:-0}" MARGIN="${MARGIN:-48}" ACCEPT="${ACCEPT:-0}" BK="${BK:-/root}" SID
export V="$VOLS/$SID"
[ -d "$V/plugins" ] && [ -f "$V/world/level.dat" ] || { echo "❌ Diamond's folder not found."; exit 1; }
PS=$(docker ps --no-trunc --format '{{.Names}}' 2>/dev/null) || { [ "$GO" = 1 ] && { echo "❌ Can't ask docker what is running. Nothing was changed."; exit 1; }; PS=""; }
if [ "$GO" = 1 ] && grep -q "$SID" <<<"$PS"; then echo "❌ Stop Diamond in the panel first. Nothing was changed."; exit 1; fi
python3 - <<'PY'
import glob, gzip, os, re, shutil, struct, sys, time, hashlib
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
boxes, notes, odd = [], [], []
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
        if w != 'world': odd.append(f'{w}: WorldGuard region {t}'); continue
        if x2 - x1 > 1500 or z2 - z1 > 1500: odd.append(f'world: WorldGuard region {t} is huge, so it is NOT used to decide what stays'); continue
        boxes.append(((x1 >> 4) - MC, (z1 >> 4) - MC, (x2 >> 4) + MC, (z2 >> 4) + MC)); notes.append(t)
if not any(n.startswith('spawn ') for n in notes) or not any(n.startswith('warzone ') for n in notes): die('The WorldGuard regions "spawn" and "warzone" were not both found.')
kept = lambda cx, cz: any(a <= cx <= c and b <= cz <= d for a, b, c, d in boxes)
# ------------------------------------------------ things that plugins placed outside of it
pts = set()
def add(src, w, x, z):
    try: x, z = float(x), float(z)
    except (TypeError, ValueError): return
    if w in DIM and not (w == 'world' and kept(int(x // 16), int(z // 16))): pts.add(f'{w}: {src} at {x:.0f},{z:.0f}')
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
# ------------------------------------------------ count it
M = re.compile(r'r\.(-?\d+)\.(-?\d+)\.mca$'); X = re.compile(r'c\.(-?\d+)\.(-?\d+)\.mcc$')
def chunks(p):
    a, b = map(int, M.search(p).groups()); hd = open(p, 'rb').read(4096)
    if len(hd) < 4096: return
    for i in range(1024):
        if hd[i * 4:i * 4 + 4] != b'\0\0\0\0': yield i, a * 32 + i % 32, b * 32 + i // 32
plan, tot, info = [], 0, []
for w in DIM:
    nk = nr = nf = 0; sz = 0
    for s in SUB:
        d = os.path.join(V, w, DIM[w], s)
        if not os.path.isdir(d): continue
        keepf = []
        for f in sorted(os.listdir(d)):
            p = d + '/' + f; sz += os.path.getsize(p); m = M.match(f); x = X.match(f)
            if m:
                a, b = int(m[1]), int(m[2]); hit = w == 'world' and any(a * 32 <= c and a * 32 + 31 >= q and b * 32 <= e and b * 32 + 31 >= r for q, r, c, e in boxes)
                if hit: keepf.append(f)
                if s == 'region':
                    nf += 1
                    for _, cx, cz in chunks(p):
                        if hit and kept(cx, cz): nk += 1
                        else: nr += 1
            elif x and w == 'world' and kept(int(x[1]), int(x[2])): keepf.append(f)
        plan.append((w, s, d, keepf))
    tot += sz; info.append(f'  {w}: {nr:,} chunks reset' + (f', {nk:,} chunks kept' if w == 'world' else '') + f' ({nf} region files, {h(sz)})')
    if w == 'world' and nk < 200: die('Hardly any chunks were found around spawn, so something is off.')
print('=== DIAMOND WORLD RESET ' + ('APPLY' if GO else 'PREVIEW')); print('\n🗑  RESET (made new again on the same seed)'); print('\n'.join(info))
fight = lv['world_the_end'][1]['Data'].get('DragonFight')
print(f'  Ender Dragon: back to not killed' + (f' (now: killed={bool(fight.get("DragonKilled"))}, killed before={bool(fight.get("PreviouslyKilled"))})' if isinstance(fight, dict) else ''))
x1, z1, x2, z2 = min(b[0] for b in boxes) * 16, min(b[1] for b in boxes) * 16, max(b[2] for b in boxes) * 16 + 15, max(b[3] for b in boxes) * 16 + 15
print('\n🔒 KEPT, not a block changed'); print(f'  Overworld from {x1},{z1} to {x2},{z2}: ' + ', '.join(notes)); print('  World settings: seed, border, gamerules, spawn point, maps. All other worlds (koth, build, schem ...)')
print('  Seed: the same in ' + ', '.join(w for w in DIM if seed(w) == seed('world')) + ''.join(f'; {w} has its own seed, which it also keeps' for w in DIM if seed(w) != seed('world')))
print('  Pre-generator (Chunky): ' + ('installed' if glob.glob(PL + '/[Cc]hunky*.jar') else 'not installed'))
odd += sorted(pts)
if odd:
    print('\n❓ OUTSIDE THE KEPT AREA (send this to Claude)')
    for o in odd[:80]: print('  ' + o)
    if len(odd) > 80: print(f'  ... and {len(odd) - 80} more')
else: print('\n✅ No NPCs, holograms, warps or crates outside the kept area.')
dev = os.stat(V + '/world').st_dev
root = BK if os.stat(BK).st_dev == dev else os.path.dirname(E['VOLS'].rstrip('/'))
if os.stat(root).st_dev != dev: die('No place on the same disk for the backup.')
print(f'\n💾 The old world is moved to {root} (takes no extra space now; {h(shutil.disk_usage(root).free)} free on that disk)')
if not GO: print('\nPREVIEW ONLY - nothing was changed.'); sys.exit()
if odd and E['ACCEPT'] != '1': die('Something sits outside the kept area, see the list above.')
need = sum(os.path.getsize(d + '/' + f) for _, _, d, k in plan for f in k)
if shutil.disk_usage(root).free < need + 5e9: die('Less than 5 GB would be free.')
# ------------------------------------------------ apply
def mark():
    x = hashlib.sha256(); n = 0
    for w, s, d, k in plan:
        for f in k:
            p = d + '/' + f
            if f.endswith('.mcc'): x.update(open(p, 'rb').read()); continue
            b = open(p, 'rb').read()
            for i, cx, cz in chunks(p):
                if kept(cx, cz): o = int.from_bytes(b[i * 4:i * 4 + 3], 'big') * 4096; c = b[i * 4 + 3] * 4096; x.update(f'{s}{cx},{cz}'.encode() + b[o:o + c]); n += 1
    return n, x.hexdigest()
before = mark(); B = f'{root}/diamond-world-backup-{time.strftime("%Y%m%d-%H%M%S")}'; os.mkdir(B, 0o700); U = []
for w in DIM: shutil.copy2(f'{V}/{w}/level.dat', f'{B}/{w}.level.dat'); U.append(f"cp -p '{B}/{w}.level.dat' '{V}/{w}/level.dat' || exit 1")
for w, s, d, _ in plan: U.append(f"if [ -d '{B}/{w}.{s}' ]; then rm -rf '{d}'; mv '{B}/{w}.{s}' '{d}' || exit 1; fi")
open(B + '/undo.sh', 'w').write(f'''#!/usr/bin/env bash
# Puts the old world back. Everything built in the new one is lost. Stop Diamond first. Works once.
PS=$(docker ps --no-trunc --format '{{{{.Names}}}}') || {{ echo "Can't ask docker. Nothing was changed."; exit 1; }}
grep -q {SID} <<<"$PS" && {{ echo "Stop Diamond first. Nothing was changed."; exit 1; }}
''' + '\n'.join(U) + '\necho "✅ The old world is back. Start Diamond."\n')
print(f'\nUndo (Diamond stopped): bash {B}/undo.sh')
for w, s, d, k in plan:
    st = os.stat(d); os.rename(d, f'{B}/{w}.{s}'); os.mkdir(d); os.chown(d, st.st_uid, st.st_gid); os.chmod(d, st.st_mode & 0o7777)
    for f in k:
        q = f'{B}/{w}.{s}/{f}'; p = d + '/' + f; fs = os.stat(q); shutil.copy2(q, p); os.chown(p, fs.st_uid, fs.st_gid)
        if f.endswith('.mca'):
            with open(p, 'r+b') as o:
                for i, cx, cz in list(chunks(q)):
                    if not kept(cx, cz): o.seek(i * 4); o.write(b'\0' * 4); o.seek(4096 + i * 4); o.write(b'\0' * 4)
raw, _, spans = lv['world_the_end']
if '/Data/DragonFight' in spans:
    a, b = spans['/Data/DragonFight']; p = f'{V}/world_the_end/level.dat'; new = raw[:a] + raw[b:]; nbt(new); st = os.stat(p)
    with gzip.open(p + '.tmp', 'wb') as o: o.write(new)
    os.chown(p + '.tmp', st.st_uid, st.st_gid); shutil.copymode(p, p + '.tmp'); os.replace(p + '.tmp', p)
print('✅ World reset'); print(f'✅ Spawn and warzone unchanged ({before[0]:,} chunk records checked)' if mark() == before else '⚠ Something around spawn changed. Run the undo and send this to Claude')
print('➡ Start Diamond.')
PY
