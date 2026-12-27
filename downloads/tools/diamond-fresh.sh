#!/usr/bin/env bash
# Diamond SMP: resets ALL player data, keeps every world exactly as it is (overworld, Nether, End, bases, chests).
#   bash diamond-fresh.sh          preview, changes nothing (server can stay on)
#   GO=1 bash diamond-fresh.sh     applies (Diamond STOPPED). Everything removed is backed up first, with an undo script.
# Refuses to apply while it finds player data it has no decision for. Decide with: WIPE="path path" KEEP="path path"
set -uo pipefail
SID=71ff3aec-d103-4466-a9cd-58c06500b906; export V="${VOLS:-/var/lib/pterodactyl/volumes}/$SID" GO="${GO:-0}" WIPE="${WIPE:-}" KEEP="${KEEP:-}" BK="${BK:-/root}" SID
[ -d "$V/plugins" ] && [ -f "$V/world/level.dat" ] || { echo "❌ Diamond's folder not found."; exit 1; }
PS=$(docker ps --no-trunc --format '{{.Names}}' 2>/dev/null) || { [ "$GO" = 1 ] && { echo "❌ Can't ask docker what is running. Nothing was changed."; exit 1; }; PS=""; }
if [ "$GO" = 1 ] && grep -q "$SID" <<<"$PS"; then echo "❌ Stop Diamond in the panel first. Nothing was changed."; exit 1; fi
python3 - <<'PY'
import collections, fnmatch, glob, gzip, hashlib, json, os, re, shutil, sqlite3, sys, tarfile, time
E = os.environ; V, GO, BK = E['V'], E['GO'] == '1', E['BK']; PL = V + '/plugins'
try: import yaml
except ImportError: print('❌ python3-yaml is missing (apt install python3-yaml).'); sys.exit(1)
def die(m): print('❌ ' + m + ' Nothing was changed.'); sys.exit(1)
rel = lambda p: os.path.relpath(p, V)
def size(p):
    if os.path.isfile(p): return os.path.getsize(p)
    return sum(os.path.getsize(os.path.join(d, f)) for d, _, fs in os.walk(p) for f in fs if os.path.isfile(os.path.join(d, f)))
def h(n):
    for u in 'BKMG':
        if n < 1024 or u == 'G': return f'{n:.0f}{u}'
        n /= 1024
# ---------------------------------------------------------------- what goes
P = [('CMI/cmi.sqlite.db*', 'money, homes, playtime, kit cooldowns, nicknames, mail'), ('CoinsEngine/data.db*', 'coins'), ('EconomyShopGUI*/*.db*', 'shop limits'),
 ('PvPManager/database.db*', 'PvP toggles, newbie protection'), ('VotingPlugin/Users.db*', 'vote points and streaks'), ('VotingPlugin/ServerData.yml', 'vote party'),
 ('UltraCosmetics/data', 'chosen cosmetics'), ('BetterTeams/teamInfo', 'teams'), ('BetterTeams/teams.yml', 'teams'), ('VeinMiner/veinminer.db*', 'veinminer toggles'),
 ('AxKoth/data.mv.db', 'KOTH stats'), ('AxKoth/data.trace.db', 'KOTH stats'), ('ajLeaderboards/cache.mv.db', 'leaderboards'), ('ajLeaderboards/cache_storage.yml', 'leaderboards'),
 ('ajLeaderboards/past-resets', 'leaderboards'), ('XLeaderBoards/*.mv.db', 'leaderboards'), ('BetterRTP/data', 'RTP cooldowns'),
 ('Multiverse-Inventories/players', 'saved inventories'), ('Multiverse-Inventories/playernames.json', 'saved inventories'), ('Multiverse-Inventories/groups/*/*.json', 'saved inventories'), ('Multiverse-Inventories/worlds/*/*.json', 'saved inventories'),
 ('PlayerVaults/newvaults', 'player vaults'), ('PlayerVaults/base64vaults', 'player vaults'), ('FinalityChallenges/data.yml', 'challenges'), ('FinalityChallenges/mined.yml', 'challenges'),
 ('FinalityItems/perks.yml', 'perks'), ('FinalityItems/coin-drops-today.yml', 'coin drop limits'), ('FinalityItems/santa-grants.yml', 'Santa Hat grants'),
 ('finality-classes/players.yml', 'classes'), ('FinalityBosses/last-fights.yml', 'boss fight results'), ('FinalityFairPlay/data.yml', 'saved boss prizes, KOTH winner'),
 ('FinalityPvP/playtime.yml', 'PvP stats'), ('FinalityPvP/names.yml', 'PvP stats'), ('pvpstats/pvpstats.yml', 'PvP stats'), ('FinalityWebStats/players.json', 'website stats'), ('Duels/players.yml', 'duel stats')]
# player data removed, but the IDs of the bot's Discord posts stay, so it edits its posts and doesn't post them again
STRIP = ['FinalityPvP/data.yml', 'FinalityPvP/koth-data.yml', 'FinalityPvP/leaderboard-data.yml', 'TeamEvents/data.yml']
MSG = {'team-vote-msg', 'dffb', 'date-msg', 'info-msg', 'status-msg', 'message-id'}
# ---------------------------------------------------------------- what stays, and why
K = [('LuckPerms', 'ranks and bought perks'), ('FinalityStore', 'store'), ('FinalityRankSync', 'ranks'), ('FinalityBans', 'bans and mutes'), ('ChatSentry', 'moderation'), ('SVCMute', 'voice mutes'), ('CoreProtect', 'block history'), ('Vulcan', 'anti-cheat'),
 ('DiscordSRV', 'linked Discords'), ('FinalityBoosters', 'boosters'), ('FinalityUnlocks/data.yml', 'season timeline (fund and firsts are reset by command, see the end)'), ('FinalityBosses/data*.yml', 'boss Discord post'), ('FinalityBosses/board-*.txt', 'boss Discord post'),
 ('FinalityAdvent', 'Advent anti-alt'), ('ArenaRegen', 'warzone save'), ('WorldGuard', 'regions'), ('WorldEdit', 'builds'), ('FastAsyncWorldEdit', 'builds'), ('FancyNpcs', 'NPCs'), ('FancyHolograms', 'holograms'), ('ChristmasMelodies', 'songs'), ('CMI/Saves', 'warps etc.'), ('CMI/Translations', 'texts'),
 ('CMILib', '-'), ('spark', '-'), ('bStats', '-'), ('.paper-remapped', '-'), ('FancyAnalytics', '-'), ('Skript/scripts', 'scripts'), ('Nexo', 'item textures'), ('FinalityLiquidClear', 'warzone water'), ('MaceLimiter', 'mace limits'), ('ViaVersion', '-'), ('TAB', 'tab list')]
wipe, keep = {}, {}
def exp(pat): return sorted(p for p in glob.glob(os.path.join(PL, pat)) if '.bak' not in p)
for w in sorted(glob.glob(V + '/*/level.dat')):
    for sub in ('playerdata', 'stats', 'advancements', 'players/data', 'players/stats', 'players/advancements'):
        for f in sorted(glob.glob(os.path.join(os.path.dirname(w), sub, '*'))): wipe[f] = 'inventories, ender chests, XP, stats, advancements'
for pat, why in P:
    for p in exp(pat): wipe[p] = why
for p in E['WIPE'].split(): 
    q = os.path.normpath(os.path.join(V, p))
    if not q.startswith(PL + os.sep) or not os.path.exists(q): die(f'WIPE path is not an existing file inside plugins: {p}')
    wipe[q] = 'your choice'
for pat, why in K + [(p[8:] if p.startswith('plugins/') else p, 'your choice') for p in E['KEEP'].split()]:
    for p in exp(pat): keep[p] = why
strip = [PL + '/' + s for s in STRIP if os.path.isfile(PL + '/' + s)]
clash = [p for p in wipe if p in keep]
if clash: die('Both kept and wiped: ' + ', '.join(map(rel, clash)))
def under(p, S): return any(p == x or p.startswith(x + os.sep) for x in S)
# ---------------------------------------------------------------- anything else with player data in it?
U = re.compile(rb'[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}', re.I)
try: cache = json.load(open(V + '/usercache.json'))
except Exception: cache = []
uu = {c['uuid'].lower().encode() for c in cache} | {os.path.splitext(os.path.basename(f))[0].lower().encode() for f in glob.glob(V + '/world/playerdata/*.dat')}
names = {c['name'].lower().encode() for c in cache if len(c.get('name', '')) >= 5}
try: names -= {o['name'].lower().encode() for o in json.load(open(V + '/ops.json'))}
except Exception: pass
W = re.compile(rb'(?<![\w.])[A-Za-z0-9_]{5,16}(?![\w.])')
unk, big = [], []
for name in sorted(os.listdir(PL)):
    base = os.path.join(PL, name)
    if not os.path.isdir(base) or under(base, keep): continue
    for d, ds, fs in os.walk(base):
        ds[:] = sorted(x for x in ds if not os.path.islink(os.path.join(d, x)) and not under(os.path.join(d, x), keep) and not under(os.path.join(d, x), wipe) and x not in ('backups', 'backup', 'logs'))
        uf = [f for f in fs if U.fullmatch(os.path.splitext(f)[0].encode())]
        if len(uf) >= 2: unk.append((d, f'{len(uf)} player files')); ds[:] = []; continue
        for f in sorted(fs):
            p = os.path.join(d, f); low = f.lower()
            if under(p, wipe) or under(p, keep) or p in strip or '.bak' in low or os.path.islink(p) or low.endswith(('.jar', '.png', '.ogg', '.log', '.gz', '.zip', '.schem', '.lock', '-shm', '-wal')): continue
            if p == PL + '/Skript/variables.csv': continue
            n = os.path.getsize(p)
            if not n: continue
            if n > 60_000_000: big.append((p, h(n))); continue
            b = open(p, 'rb').read()
            if b[:15] == b'SQLite format 3':
                try:
                    c = sqlite3.connect(f'file:{p}?mode=ro&immutable=1', uri=True); t = [(r[0], c.execute(f'select count(*) from "{r[0]}"').fetchone()[0]) for r in c.execute("select name from sqlite_master where type='table' and name not like 'sqlite_%'")]
                    c.close(); t = [x for x in t if x[1]]
                    if t: unk.append((p, 'database: ' + ', '.join(f'{a} {k} rows' for a, k in t[:6])))
                except sqlite3.Error as e: unk.append((p, f'database ({e})'))
                continue
            if low.endswith(('.mv.db', '.h2.db', '.db', '.sqlite')): unk.append((p, f'database, {h(n)}')); continue
            a = {x.lower() for x in U.findall(b)}; k = len(a & uu); m = len({x.lower() for x in W.findall(b)} & names) if n < 5_000_000 else 0
            if k >= 2 or m >= 4: unk.append((p, f'{max(k, m)} players inside'))
# ---------------------------------------------------------------- Skript
sk = PL + '/Skript/variables.csv'; skn = 0; skt = ''
if os.path.isfile(sk):
    skt = open(sk, encoding='utf-8', errors='surrogateescape', newline='').read()
    hit = lambda l: l and not l.startswith('#') and (U.search(l.split(',')[0].encode('utf-8', 'surrogateescape')))
    L = skt.split('\n'); skn = sum(1 for l in L if hit(l)); skt = '\n'.join(l for l in L if not hit(l))
def only_ids(o):
    if isinstance(o, dict):
        r = {}
        for a, b in o.items():
            if str(a) in MSG and not isinstance(b, (dict, list)): r[a] = b
            elif isinstance(b, dict):
                x = only_ids(b)
                if x: r[a] = x
        return r
    return {}
new = {}
for p in strip:
    try: y = yaml.safe_load(open(p, encoding='utf-8').read()) or {}
    except Exception: die(rel(p) + " can't be read.")
    if y != only_ids(y): new[p] = (only_ids(y), [k for k in y if k not in only_ids(y)])
# ---------------------------------------------------------------- show it
print('=== DIAMOND PLAYER RESET ' + ('APPLY' if GO else 'PREVIEW')); print('\n🗑  RESET')
g = collections.OrderedDict()
for p, w in wipe.items(): g.setdefault(w, []).append(p)
for w, ps in g.items(): print(f'  {w}: ' + (f'{len(ps)} files' if len(ps) > 3 else ', '.join(rel(p)[8:] if rel(p).startswith('plugins/') else rel(p) for p in ps)) + f' ({h(sum(map(size, ps)))})')
if skn: print(f'  Skript player variables: {skn}')
for p, (_, gone) in new.items(): print(f'  {rel(p)[8:]}: ' + ', '.join(map(str, gone[:12])) + (' ...' if len(gone) > 12 else '') + ' (Discord post IDs kept)')
print('\n🔒 KEPT'); wd = [os.path.basename(os.path.dirname(x)) for x in sorted(glob.glob(V + '/*/level.dat'))]
print('  Worlds, untouched: ' + ', '.join(wd)); kk = collections.OrderedDict()
for p, w in keep.items():
    if w != '-': kk.setdefault(w, []).append(rel(p)[8:].split('/')[0])
for w, ps in kk.items(): print(f'  {w}: ' + ', '.join(sorted(set(ps))))
u = PL + '/FinalityUnlocks/data.yml'
if os.path.isfile(u):
    try: print('  Unlocks data holds: ' + ', '.join(map(str, yaml.safe_load(open(u, encoding='utf-8')) or {})))
    except Exception: pass
st = []
for f in sorted(glob.glob(V + '/logs/*.log.gz')) + [V + '/logs/latest.log']:
    try:
        with (gzip.open if f.endswith('.gz') else open)(f, 'rt', encoding='utf-8', errors='replace') as fh:
            for l in fh:
                if '[FinalityStore] Delivering' in l: st.append(os.path.basename(f)[:10] + ' ' + re.sub(r'\b\d{1,3}(\.\d{1,3}){3}\b', '<ip>', l.split('Delivering', 1)[1].strip(' :\n'))[:150])
    except OSError: pass
print(f'\n🛒 STORE DELIVERIES ON DIAMOND ({len(st)}). Bought ranks stay. Bought keys and items are lost in a reset, so give these back:')
for l in st[-80:]: print('  ' + l)
if big: print('\nℹ Too big to read, left alone: ' + ', '.join(f'{rel(p)} ({s})' for p, s in big))
print('\n❓ NOT DECIDED (send this to Claude)' if unk else '\n✅ No other player data found.')
for p, w in unk: print(f'  {rel(p)}  ({w})')
if not GO: print('\nPREVIEW ONLY - nothing was changed.'); sys.exit()
if unk: die('There is player data without a decision, see the list above.')
# ---------------------------------------------------------------- apply
def mark():          # everything in every world except the player files
    x = hashlib.sha256(); n = 0
    for w in wd:
        for d, ds, fs in os.walk(os.path.join(V, w)):
            ds.sort()
            for f in sorted(fs):
                p = os.path.join(d, f)
                if p in wipe: continue
                s = os.stat(p); x.update(f'{rel(p)}|{s.st_size}|{s.st_mtime_ns}\n'.encode('utf-8', 'surrogateescape')); n += 1
    return n, x.hexdigest()
before = mark(); ch = list(new) + ([sk] if skn else []); need = sum(size(p) for p in list(wipe) + ch)
if shutil.disk_usage(BK).free < need * 1.2 + 1e9: die('Not enough free disk space for the backup.')
B = f'{BK}/diamond-fresh-backup-{time.strftime("%Y%m%d-%H%M%S")}'; os.mkdir(B, 0o700); T = B + '/data.tar.gz'; want = set()
with tarfile.open(T, 'w:gz', compresslevel=3) as t:
    for p in list(wipe) + ch: t.add(p, arcname=rel(p)); want.add(rel(p))
with tarfile.open(T) as t: have = set(t.getnames())
if want - have: die('The backup is not complete.')
open(B + '/undo.sh', 'w').write(f'''#!/usr/bin/env bash
# Puts all player data back as it was. Anything players did after the reset is replaced. Stop Diamond first.
PS=$(docker ps --no-trunc --format '{{{{.Names}}}}') || {{ echo "Can't ask docker. Nothing was changed."; exit 1; }}
grep -q {E["SID"]} <<<"$PS" && {{ echo "Stop Diamond first. Nothing was changed."; exit 1; }}
tar -C '{V}' -xzpf '{T}' && echo "✅ Undone. Start Diamond."
''')
print(f'\n💾 Backup: {T} ({h(os.path.getsize(T))})')
for p in wipe:
    if os.path.isdir(p) and not os.path.islink(p): shutil.rmtree(p)
    elif os.path.lexists(p): os.remove(p)
def put(p, s):
    z = os.stat(p); open(p + '.tmp', 'w', encoding='utf-8', errors='surrogateescape', newline='').write(s); shutil.copymode(p, p + '.tmp'); os.chown(p + '.tmp', z.st_uid, z.st_gid); os.replace(p + '.tmp', p)
for p, (y, _) in new.items(): put(p, yaml.safe_dump(y, allow_unicode=True, sort_keys=False) if y else '')
if skn: put(sk, skt)
left = [rel(p) for p in wipe if os.path.lexists(p)]; same = mark() == before
print('✅ Player data removed' if not left else '⚠ Still there: ' + ', '.join(left[:10])); print(f'✅ Worlds unchanged ({before[0]} files checked)' if same else '⚠ Something in the worlds changed, send this to Claude')
print(f'\nUndo (Diamond stopped): bash {B}/undo.sh'); print('➡ Start Diamond, then type in its console:\n   unlocks admin reset fund\n   unlocks admin reset firsts')
PY
