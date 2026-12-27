#!/usr/bin/env bash
# Read-only: every reward source on Diamond (crates, KOTH, bosses, challenges, vouchers, unlocks, lootboxes, recipes)
# plus what the logs say was really given out. Changes nothing except writing reward-scan.txt in the Diamond files.
D=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906
OUT=$D/reward-scan.txt
python3 - "$D" "$OUT" <<'PY'
import os, re, sys, glob, gzip, base64, collections
try: import yaml
except ImportError: yaml = None
V = sys.argv[1].rstrip('/'); P = V + '/plugins'; out = []
def w(*a): out.append(' '.join(str(x) for x in a))
SC = str.maketrans('ᴀʙᴄᴅᴇꜰɢʜɪᴊᴋʟᴍɴᴏᴘǫʀꜱᴛᴜᴠᴡʏᴢ', 'abcdefghijklmnopqrstuvwyz')
def clean(s):
    s = re.sub(r'[&§]x([&§][0-9a-fA-F]){6}|[&§]?#[0-9a-fA-F]{6}|[&§][0-9a-fk-orA-FK-OR]|<[^<>]{1,40}>', '', str(s))
    return re.sub(r'\s+', ' ', s.translate(SC)).strip()
def hide(s):
    s = re.sub(r'(?i)https?://\S+', '<link>', s)
    s = re.sub(r'\b\d{1,3}(?:\.\d{1,3}){3}\b', '<ip>', s)
    return re.sub(r'(?i)^(\s*[\w\-]*(?:password|token|secret|webhook|license|channel-id|api-?key)[\w\-]*\s*:).*$', r'\1 <hidden>', s) if not re.search('upgradetoken', s) else s
def read(f): return open(f, encoding='utf-8', errors='replace').read()
def load(f):
    if not yaml: return None
    try: return yaml.safe_load(read(f))
    except Exception as e: w('  (could not parse %s: %s)' % (os.path.basename(f), str(e).split('\n')[0][:80])); return None
def rel(f): return os.path.relpath(f, P)
def bad(f): return re.search(r'\.bak|backup|\.old', f, re.I)

w('REWARD SCAN - Diamond SMP (read-only)'); w('yaml:', bool(yaml))
w('\n########## CRATES')
cs = [f for f in sorted(glob.glob(P + '/AdvancedCrates/[Cc]rates/**/*.yml', recursive=True)) if not bad(f)]
if not cs: w('NO CRATE FILES FOUND')
for f in cs:
    w('\n=====', rel(f)); d = load(f)
    if not isinstance(d, dict): w(read(f)[:6000]); continue
    for k, v in d.items():
        if k != 'Prizes' and not isinstance(v, (dict, list)): w('  %s: %s' % (k, clean(v)[:80]))
    pr = d.get('Prizes') or {}; tot = 0; rows = []
    for k, v in pr.items():
        if not isinstance(v, dict): continue
        try: c = float(v.get('Chance') or 0)
        except Exception: c = 0
        tot += c; nb = str(v.get('NBTtags') or ''); m = re.search(r'nexo:id"?\s*:\s*"([^"]+)', nb)
        rows.append((c, k, clean(v.get('Name') or '') or '-', m.group(1) if m else '', v.get('Material'), v.get('Amount'), v.get('GiveConfiguratedItem'), v.get('Commands') or [], v.get('LinkedRewards') or []))
    w('  prizes: %d, chances add up to %.2f' % (len(rows), tot))
    for c, k, n, nx, mat, am, g, cm, lr in sorted(rows, key=lambda r: -r[0]):
        w('  %6.2f%% | %s | %s | nexo=%s | %s x%s | gives-item=%s | cmds=%s%s' % (c / tot * 100 if tot else 0, k, n[:60], nx, mat, am, g, [str(x)[:110] for x in cm], ' | linked=%s' % lr if lr else ''))

w('\n########## KOTH')
for f in sorted(glob.glob(P + '/AxKoth/**/*.yml', recursive=True)):
    if bad(f) or re.search(r'lang|message|hologram', f, re.I): continue
    w('\n=====', rel(f)); w('\n'.join(hide(l) for l in read(f)[:7000].split('\n') if not l.strip().startswith('#')))

w('\n########## BOSSES')
f = P + '/FinalityBosses/config.yml'
if os.path.isfile(f):
    d = load(f)
    if isinstance(d, dict):
        w('top-level schedule:', d.get('schedule'))
        for b, v in (d.get('bosses') or {}).items():
            if not isinstance(v, dict): continue
            w('\n  --', b)
            for k in ('enabled', 'health', 'schedule', 'rewards', 'loot', 'chests', 'drops', 'loot-chests'):
                if k in v: w('     %s: %s' % (k, v[k]))
        for k, v in d.items():
            if k not in ('bosses', 'schedule') and re.search('reward|loot|drop|chest', k): w('  %s: %s' % (k, str(v)[:1500]))
f = P + '/FinalityBosses/loot.yml'
if os.path.isfile(f): w('\n===== loot.yml'); w('\n'.join(l for l in read(f).split('\n') if not l.strip().startswith('#')))

w('\n########## CHALLENGES + VOUCHERS')
f = P + '/FinalityChallenges/config.yml'; d = load(f) if os.path.isfile(f) else None
if isinstance(d, dict):
    w('daily:', d.get('daily'), 'streaks:', d.get('streaks'))
    for sect, v in (d.get('rewards') or {}).items():
        for pl, r in (v or {}).items():
            w('  %s #%s: %s' % (sect, pl, (r or {}).get('commands')))
    for c, v in (d.get('challenges') or {}).items():
        if isinstance(v, dict) and v.get('rewards'): w('  challenge %s own rewards: %s' % (c, v['rewards']))
    w('  -- vouchers')
    for n, v in (d.get('vouchers') or {}).items():
        if not isinstance(v, dict): continue
        w('  %s (%s) cmds=%s' % (n, v.get('type', 'roll'), v.get('commands')))
        for o, x in (v.get('outcomes') or {}).items(): w('      %s%% %s %s' % ((x or {}).get('chance'), o, (x or {}).get('commands')))
        if v.get('consolation'): w('      miss: %s' % v['consolation'].get('commands'))

w('\n########## SEASON UNLOCKS + FUND')
f = P + '/FinalityUnlocks/config.yml'
if os.path.isfile(f): w('\n'.join(hide(l) for l in read(f)[:24000].split('\n') if l.strip() and not l.strip().startswith('#')))

w('\n########## RECIPES')
f = P + '/FinalityRecipes/config.yml'; d = load(f) if os.path.isfile(f) else None
for n, v in ((d or {}).get('recipes') or {}).items():
    if isinstance(v, dict): w('  %s -> %s | %s | %s' % (n, v.get('result'), v.get('shape'), v.get('ingredients')))

w('\n########## LOOTBOXES')
def jstr(b):
    r, i = [], 0
    while i < len(b) - 3:
        if b[i] == 0x74:
            n = (b[i+1] << 8) + b[i+2]
            if 0 < n < 5000 and i + 3 + n <= len(b):
                try: s = b[i+3:i+3+n].decode('utf-8')
                except Exception: s = None
                if s is not None and s.isprintable(): r.append(s); i += 3 + n; continue
        i += 1
    return r
for f in sorted(glob.glob(P + '/EliteLootbox/lootbox/*.yml')):
    if bad(f): continue
    t = read(f); m = re.search(r'(?m)^  name: (.*(?:\n    .*)*)', t); w('\n===== %s (%s)' % (rel(f), clean(m.group(1)) if m else ''))
    m = re.search(r'(?m)^\s+rewards-slots:\n((?:\s+- .*\n)+)', t); w('  items won per box:', len(m.group(1).strip().split('\n')) if m else '?')
    for sec in re.split(r'(?m)^(?=(?:bonus-)?rewards:)', t)[1:]:
        w('  ' + sec.split('\n')[0])
        for m in re.finditer(r'- \|-\n((?:[ ]+.*\n?)+)', sec):
            x = ''.join(y.strip() for y in m.group(1).split('\n')).split('@;;')
            try: st = jstr(base64.b64decode(x[1] + '=' * (-len(x[1]) % 4)))
            except Exception: st = ['?']
            ids = [s for s in st if s.startswith('minecraft:') and not re.search(r'custom_data|lore|enchantments|custom_name|item_name|item_model|damage|attribute|tooltip|repair|unbreak|rarity|glint|stack', s)]
            nx = sorted({z for s in st for z in re.findall(r'nexo:id["\s:]+([a-z0-9_]+)|nexo:([a-z0-9_]+)', s) for z in z if z and z != 'id'})
            nm = [clean(''.join(re.findall(r'text["\s:]+"([^"]*)"', s)) or s) for a, s in zip(st, st[1:]) if a in ('minecraft:custom_name', 'minecraft:item_name')]
            w('    weight %s | %s | nexo=%s | %s | %s' % (x[0], ids[:2], nx, nm[:1], clean(' '.join(x[2:]))[:200]))

w('\n########## EVERY OTHER PLACE THAT GIVES KEYS / VOUCHERS / CUSTOM ITEMS')
pat = re.compile(r'\b(?:ac|crates?|advancedcrates) (?:key|virtualkey|give)|voucher give|fitems (?:weapon|give|armorset)|challenge give|(?:nexo|\bn) give|(?:lootbox|elitelootbox|elb) give|class (?:roll give|upgradetoken|resettoken|extra)|fboss (?:item|spawnegg)', re.I)
skip = re.compile(r'/(AdvancedCrates|FinalityBosses|FinalityChallenges|FinalityUnlocks|AxKoth|EliteLootbox)/|/logs?/|/data/|/userdata/|/cache/|CoreProtect', re.I)
for root, ds, fs in os.walk(P):
    ds[:] = [x for x in ds if not re.search(r'backup|cache|userdata|playerdata', x, re.I)]
    for n in sorted(fs):
        f = os.path.join(root, n)
        if not n.endswith(('.yml', '.yaml', '.sk', '.json')) or bad(f) or skip.search(f) or os.path.getsize(f) > 3000000: continue
        for i, l in enumerate(read(f).split('\n'), 1):
            if pat.search(l) and not l.strip().startswith('#'): w('  %s:%d: %s' % (rel(f), i, hide(l.strip())[:230]))

w('\n########## WHAT WAS REALLY GIVEN OUT (logs since launch, 19 Dec 13:00 UK)')
gave = collections.Counter(); who = collections.defaultdict(collections.Counter); days = collections.defaultdict(collections.Counter)
tpl = collections.Counter(); tw = collections.defaultdict(collections.Counter); names = set(); boss = collections.defaultdict(list)
L = sorted(glob.glob(V + '/logs/2026-12-*.log.gz'), key=lambda f: (os.path.basename(f)[:10], int(re.search(r'-(\d+)\.log', f).group(1)))) + [V + '/logs/latest.log']
texts = []
for f in L:
    b = os.path.basename(f); m = re.match(r'2026-12-(\d\d)', b)
    if m and int(m.group(1)) < 19: continue
    try: t = (gzip.open(f, 'rt', encoding='utf-8', errors='replace') if f.endswith('.gz') else open(f, encoding='utf-8', errors='replace')).read()
    except Exception as e: w('  unreadable', b); continue
    names |= set(re.findall(r': (\w{3,16}) joined the game', t)) | set(re.findall(r'UUID of player (\w{3,16}) is', t))
    texts.append((m.group(1) + ' Dec' if m else 'latest', t))
w('logs read:', len(texts), '| players:', len(names))
nre = re.compile(r'(?<!\w)(' + '|'.join(sorted(map(re.escape, names), key=len, reverse=True)) + r')(?!\w)') if names else re.compile(r'(?!x)x')
key = re.compile(r'koth|crate|\bkey\b|keys\b|voucher|crafted|lootbox|relic|slain|has fallen|top damager|\bwon\b|roll|jackpot|astral|glaci|demonic|frostfang|marrowfang', re.I)
noise = re.compile(r'Chat Thread|issued server command|WorldGuard|PlaceholderAPI|NBTAPI|Loading |Enabling|Loaded |Initialized|\[Votifier|WARN|ERROR|joined the game|left the game|lost connection|\[/', re.I)
for day, t in texts:
    for l in t.split('\n'):
        m = re.match(r'\[(\d\d:\d\d:\d\d)[^\]]*\](?: \[([^\]]+)\])?:? ?(.*)', l)
        if not m: continue
        if day == '19 Dec' and m.group(1) < '12:55:00': continue
        x = clean(m.group(3))
        g = re.search(r'\[Challenges\] Gave (\d+)x (\S+) to (\w+)', x)
        if g:
            if re.search(r'issued', x): continue
            gave[g[2]] += int(g[1]); who[g[2]][g[3]] += int(g[1]); days[g[2]][day] += int(g[1]); continue
        bk = re.search(r"Named entity .*?\['([^']+)'.*? died: (.*)", x)
        if bk:
            if re.search(r'lord|king|elf|krampus|yeti|nutcracker|witch', bk[1], re.I): boss[bk[1]].append('%s %s %s' % (day, m.group(1)[:5], bk[2][:70]))
            continue
        if noise.search(l) or not key.search(x) or re.match(r'<\w+>', x): continue
        ps = nre.findall(x); k = re.sub(r'\d+(?:[.,]\d+)*', '#', nre.sub('<p>', x))[:170]; tpl[k] += 1
        if ps: tw[k][ps[0]] += 1
w('\n-- boss kills')
for b, v in boss.items():
    w('  %s: %d' % (b, len(v))); [w('     ' + z) for z in v[-40:]]
w('\n-- vouchers and items given by FinalityChallenges (all sources)')
for k, n in gave.most_common(): w('  %5d x %s | %s | %s' % (n, k, dict(days[k]), who[k].most_common(8)))
w('\n-- other reward lines in the log (names and numbers grouped)')
for k, n in tpl.most_common(150): w('  %5d x %s | %s' % (n, k, tw[k].most_common(6)))
w('\nEND')
r = '\n'.join(out); r = re.sub(r'(?<![\d.])\d{1,3}(?:\.\d{1,3}){3}(?![\d.])', '<ip>', r)
open(sys.argv[2], 'w', encoding='utf-8').write(r + '\n'); print('lines:', len(out), '| crates:', len(cs), '| logs:', len(texts))
PY
chown "$(stat -c %u:%g "$D/plugins")" "$OUT" && chmod 640 "$OUT"
echo "Saved $(wc -c < "$OUT") bytes. Panel > Diamond SMP > Files > reward-scan.txt > Download, then attach it to the chat."
