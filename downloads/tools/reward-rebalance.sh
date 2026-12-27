#!/usr/bin/env bash
# Diamond reward rebalance (27 Dec). Default = PREVIEW, changes nothing.  Apply: GO=1 bash reward-rebalance.sh (Diamond stopped).
# Every edit is checked first; if any check fails, no file is touched. Backups go to /root/rewards-backup-<date>.
ID=71ff3aec-d103-4466-a9cd-58c06500b906
D=/var/lib/pterodactyl/volumes/$ID
if [ "${GO:-0}" = 1 ] && docker ps --format '{{.Names}}' 2>/dev/null | grep -q "$ID"; then echo "Diamond is still running. Stop it in the panel, then run this again. Nothing was changed."; exit 1; fi
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
cat > "$T/rb.py" <<'PY'
import os, re, sys, time, base64, shutil, yaml
P = sys.argv[1] + '/plugins'; DRY = len(sys.argv) > 2 and sys.argv[2] == 'dry'
new, done, warn = {}, [], []
def get(rel):
    if rel not in new: new[rel] = open(os.path.join(P, rel), encoding='utf-8', newline='').read()
    return new[rel]
def ind(l): return len(l) - len(l.lstrip(' '))
def block(L, path):
    """line range (key line, end) of a nested key"""
    s, e, pi = -1, len(L), -1
    for k in path:
        i = s + 1; hit = None; ci = None
        while i < e:
            l = L[i]
            if l.strip() and not l.lstrip().startswith('#'):
                n = ind(l)
                if ci is None: ci = n
                if n == ci and re.match(r'''\s*(['"]?)''' + re.escape(k) + r'''\1:(\s|$)''', l): hit = i; break
            i += 1
        if hit is None: raise KeyError('/'.join(path))
        j = hit + 1; q = hit + 1
        while j < e:
            l = L[j]
            if l.strip() and not l.lstrip().startswith('#') and (ind(l) < ci or (ind(l) == ci and not l.lstrip().startswith('- '))): break
            if l.strip() and not l.lstrip().startswith('#'): q = j + 1
            j += 1
        s, e = hit, q
    return s, e
def edit(rel, path, fn):
    L = get(rel).split('\n'); s, e = block(L, path); L[s:e] = fn(L[s:e]); new[rel] = '\n'.join(L)
def drop(rx): return lambda B: [l for l in B if not re.search(rx, l)]
def sub(pairs):
    def f(B):
        out = []
        for l in B:
            for a, b in pairs: l = re.sub(a, b, l)
            out.append(l)
        return out
    return f
Y = lambda rel: yaml.safe_load(new[rel])
def need(c, m):
    if not c: raise AssertionError(m)

# ---------------- Grave Lord
B = 'FinalityBosses/config.yml'; get(B)
def times(X):
    out, skip = [], False
    for l in X:
        if re.match(r'\s+times:', l): out.append(' ' * ind(l) + "times: ['20:00']"); skip = True; continue
        if skip and re.match(r'\s*- ', l): continue
        skip = False; out.append(l)
    return out
edit(B, ['bosses', 'grave_lord', 'schedule'], times)
def part(X):
    i = next(i for i, l in enumerate(X) if re.match(r'\s+participation:', l)); n = ind(X[i]); j = i + 1
    while j < len(X) and (X[j].lstrip().startswith('- ') and ind(X[j]) >= n): j += 1
    X[i:j] = [' ' * n + "participation: ['coins give {player} 150', 'minecraft:xp add {player} 5000 points', 'minecraft:give {player} minecraft:golden_apple 8', 'ac key give {player} vote 1']"]
    return X
edit(B, ['bosses', 'grave_lord', 'rewards'], part)
g = Y(B)['bosses']['grave_lord']
need(g['schedule']['times'] == ['20:00'], 'boss times'); need(len(g['rewards']['participation']) == 4 and len(g['rewards']['rank']) == 3, 'boss rewards')
done.append('Grave Lord: once a day at 20:00; everyone with 2%+ damage gets 150 coins, 5,000 XP, 8 gaps and a Vote Key')
LO = 'FinalityBosses/loot.yml'; get(LO)
edit(LO, ['grave_lord'], drop(r'voucher: astral_voucher'))
need('astral_voucher' not in str(Y(LO)['grave_lord']) and len(Y(LO)['grave_lord']['center']['entries']) > 10, 'boss loot'); done.append('Grave Lord chests: no more Astral Vouchers')

# ---------------- vouchers + challenges
C = 'FinalityChallenges/config.yml'; old = yaml.safe_load(get(C))
R0 = (r'^.*Relic Key.*\+.*Finality Key.*$', None)
def grave(rel_n, fin_n, shards, cryst):
    def f(X):
        out = []
        for l in X:
            if re.search(r'(key give \{player\} relic )\d+', l):
                if not rel_n: continue
                l = re.sub(r'(relic )\d+', r'\g<1>%d' % rel_n, l)
            l = re.sub(r'(key give \{player\} finality )\d+', r'\g<1>%d' % fin_n, l)
            if 'astral_voucher' in l or 'Astral Voucher' in l: continue
            if 'give {player} glacial_shard' in l and not shards: continue
            l = re.sub(r'(give \{player\} glacial_shard )\d+', r'\g<1>%d' % shards, l)
            if 'Relic Key' in l: l = ' ' * ind(l) + ('- "&8• &d%dx Relic Key &7+ &a%dx Finality Key"' % (rel_n, fin_n) if rel_n else '- "&8• &a%dx Finality Key"' % fin_n)
            elif 'Glacial Shard' in l and '&8•' in l:
                a = (['&#7fdfff%dx Glacial Shard' % shards] if shards else []) + (['&#b36bff%dx Astral Crystal' % cryst] if cryst else [])
                if not a: continue
                l = ' ' * ind(l) + '- "&8• ' + ' &7+ '.join(a) + '"'
            out.append(l)
        return out
    return f
edit(C, ['vouchers', 'grave_first'], grave(1, 1, 1, 2)); edit(C, ['vouchers', 'grave_second'], grave(0, 1, 0, 1)); edit(C, ['vouchers', 'grave_third'], grave(0, 1, 0, 0))
def koth(X):
    out = []
    for l in X:
        if re.search(r'voucher give \{player\} (astral|glacier)_voucher', l) or ('Astral Voucher' in l and 'Glacier Voucher' in l): continue
        l = re.sub(r'(key give \{player\} finality )\d+', r'\g<1>1', l); l = re.sub(r'(give \{player\} glacial_shard )\d+', r'\g<1>1', l)
        l = re.sub(r'\d+x Finality Key', '1x Finality Key', l); l = re.sub(r'\d+x Glacial Shard', '1x Glacial Shard', l); out.append(l)
    return out
edit(C, ['vouchers', 'koth_rewards'], koth)
nov = drop(r'voucher give \{player\} (astral|glacier)_voucher|(Astral|Glacier) Voucher')
for n in '123': edit(C, ['rewards', 'daily', n], nov); edit(C, ['rewards', 'team', n], nov)
edit(C, ['rewards', 'daily', '1'], sub([(r'(give \{player\} glacial_shard )\d+', r'\g<1>1'), (r'\d+x Glacial Shard', '1x Glacial Shard')]))
for n in '23': edit(C, ['rewards', 'daily', n], drop(r'give \{player\} glacial_shard|Glacial Shard'))
half = {'1': (3750, 2000), '2': (2000, 1000), '3': (1000, 500)}
for n, (a, b) in half.items():
    edit(C, ['rewards', 'team', n], sub([(r'(coins give \{player\} )%d\b' % a, r'\g<1>%d' % b), (r'{:,} Coins'.format(a), '{:,} Coins'.format(b)), (r'(astral_shard )\d+', r'\g<1>1'), (r'\d+x Astral Shard', '1x Astral Shard')]))
edit(C, ['streaks', 'milestones', '5'], sub([(r'challenge voucher give \{player\} glacier_voucher \d+', 'challenge give {player} glacial_shard 2')]))
edit(C, ['streaks', 'milestones', '7'], sub([(r'challenge voucher give \{player\} astral_voucher \d+', 'challenge give {player} astral_crystal 4')]))
c = Y(C); v = c['vouchers']; t = str
need(set(v) == set(old['vouchers']) and set(c['rewards']) == set(old['rewards']), 'challenge sections changed')
need('ac key give {player} relic 1' in v['grave_first']['commands'] and 'ac key give {player} finality 1' in v['grave_first']['commands'], 'grave_first')
for k in ('grave_second', 'grave_third'): need('relic' not in t(v[k]['commands']) and 'ac key give {player} finality 1' in v[k]['commands'], k)
kc = v['koth_rewards']['commands']; need('_voucher' not in t(kc) and 'ac key give {player} finality 1' in kc and 'ac key give {player} relic 1' in kc, 'koth voucher')
for a in ('daily', 'team'):
    for n in '123':
        x = c['rewards'][a][n]; need(not re.search(r'(astral|glacier)_voucher', t(x['commands'])) and len(x['commands']) >= 3 and len(x['display']) >= 3, a + n)
need('_voucher' not in t(c['streaks']['milestones']['5']) + t(c['streaks']['milestones']['7']), 'streaks')
done += ['Grave Lord 1st: 1 Relic + 1 Finality Key; 2nd and 3rd: 1 Finality Key each; no Astral Voucher', 'KOTH: 1 Relic, 1 Finality, 1 KOTH Key; no vouchers', 'Daily challenges + streaks: no vouchers, fewer Glacial Shards', 'Team challenge: no vouchers, about half the coins and shards per member']

# ---------------- crates
cd = 'AdvancedCrates/' + ('Crates' if os.path.isdir(P + '/AdvancedCrates/Crates') else 'crates') + '/'
RL, KC = cd + 'relic.yml', cd + 'koth.yml'
W = dict(glacier_blade=3, astral_bow=2, demonic_cleaver=1, astral_riftblade=1, astral_dagger=1, netherite_sword=.75, netherite_sword1=.75, hex_wand=.5)
A = {k: 1.25 for k in ('resin_helmet', 'resin_chestplate', 'resin_leggings', 'resin_boots')}
U = dict(glacial_shard=18, astral_crystal=17, special_class_roll=14.5)
get(RL)
for k, ch in {**W, **A, **U}.items(): edit(RL, ['Prizes', k], sub([(r'^(    Chance:).*$', r'\g<1> %s' % float(ch))]))
edit(RL, ['Prizes', 'glacial_shard'], sub([(r'^(    Amount:).*$', r'\g<1> 2'), (r'(give glacial_shard )\d+', r'\g<1>2'), (r'count:6\b', 'count:2')]))
r = Y(RL)['Prizes']; tot = sum(float(x['Chance']) for x in r.values())
need(abs(tot - 100) < .01, 'relic total is %.2f' % tot); need(sum(float(r[k]['Chance']) for k in W) == 10 and sum(float(r[k]['Chance']) for k in A) == 5, 'relic odds')
for k, m in (('netherite_sword', 'elf_candy_cane'), ('netherite_sword1', 'frostfang')): need(m in t(r[k]), 'relic ' + k)
done.append('Relic crate: custom weapons 22.5% -> 10%, Glacier armour 10% -> 5%, Glacial Shards 6 -> 2 per win')
rl = get(RL).split('\n'); get(KC)
def body(src, amt, item, chance):
    s, e = block(rl, ['Prizes', src]); X = rl[s + 1:e]
    return sub([(r'^(    Amount:).*$', r'\g<1> %d' % amt), (r'(give %s )\d+' % item, r'\g<1>%d' % amt), (r'^(    Chance:).*$', r'\g<1> %s' % chance), (r'\bcount:\d+', 'count:%d' % amt)])(X)
k0 = Y(KC)['Prizes']; need('demonic_cleaver' in t(k0['netherite_sword']) and 'glacier_blade' in t(k0['netherite_sword1']) and 'astral_bow' in t(k0['bow']), 'koth crate prizes are not what the scan showed')
for key, a in (('netherite_sword', ('glacial_shard', 2, 'glacial_shard')), ('netherite_sword1', ('astral_crystal', 4, 'astral_crystal')), ('bow', ('astral_shard', 1, 'astral_shard'))):
    edit(KC, ['Prizes', key], lambda X, a=a, ch=k0[key]['Chance']: [X[0]] + body(*a, ch))
k = Y(KC)['Prizes']; need(list(k) == list(k0) and not re.search('demonic_cleaver|glacier_blade|astral_bow', t(k)), 'koth crate')
done.append('KOTH crate: the 3 custom weapons are now 2 Glacial Shards, 4 Astral Crystals or 1 Astral Shard')

# ---------------- Mega KOTH
M = 'AxKoth/koths/mega.yml'; get(M)
edit(M, ['reward-commands'], sub([(r'(koth_rewards )\d+', r'\g<1>1'), (r'(finality )\d+', r'\g<1>1'), (r'(relic )\d+', r'\g<1>1')]))
need(sorted(Y(M)['reward-commands']) == sorted(['challenge voucher give %player% koth_rewards 1', 'ac key give %player% finality 1', 'ac key give %player% relic 1', 'coins give %player% 2500']), 'mega koth'); done.append('Mega KOTH: 1 KOTH voucher + 1 Relic + 1 Finality Key (was 3 + 2 + 3)')

# ---------------- Glacier Blade recipe
F = 'FinalityRecipes/config.yml'; get(F)
def blade(X):
    out = []
    for l in X:
        if re.match(r'\s+shape:', l): l = ' ' * ind(l) + 'shape: ["GGG", "GSG", "GGG"]'
        if re.match(r'\s+W:', l): continue
        out.append(l)
    return out
edit(F, ['recipes', 'glacier_blade'], blade); b = Y(F)['recipes']['glacier_blade']; need(b['shape'] == ['GGG', 'GSG', 'GGG'] and set(b['ingredients']) == {'G', 'S'}, 'blade recipe')
done.append('Glacier Blade recipe: 8 Glacial Shards (was 4)')

# ---------------- mace in the Challenger Lootbox
E = 'EliteLootbox/lootbox/challenge.yml'; s0 = get(E); hits = []
def mace(m):
    try: raw = base64.b64decode(''.join(x.strip() for x in m.group(1).split('\n')).split('@;;')[1] + '==')
    except Exception: return m.group(0)
    if b'minecraft:mace' in raw: hits.append(1); return ''
    return m.group(0)
s1 = re.sub(r'(?m)^- \|-\n((?:[ ]+.*\n)+)', mace, s0)
if hits:
    new[E] = s1; need(len(Y(E)['rewards']) == len(yaml.safe_load(s0)['rewards']) - len(hits), 'mace'); done.append('Challenger Lootbox: mace removed')
else: warn.append('no mace found in the Challenger Lootbox (nothing to do)')

# ---------------- unlock dates
N = 'FinalityUnlocks/config.yml'; get(N)
if time.time() < 1798398000:   # 27 Dec 2026 19:00 UK
    edit(N, ['unlocks', 'astral'], sub([(r'^(\s+at:).*$', r'\g<1> "+22d6h"          # Sun 10 Jan, 19:00')])); need(Y(N)['unlocks']['astral']['at'] == '+22d6h', 'astral date'); done.append('Astral recipes: moved from tonight to Sun 10 Jan, 19:00')
else: warn.append('Astral recipes already unlocked at 19:00, so that date was left alone')
edit(N, ['unlocks', 'grave_lord'], sub([(r'every 4 hours', 'every night at 8pm')]))
need(len(Y(N)['unlocks']) == len(yaml.safe_load(open(os.path.join(P, N), encoding='utf-8').read())['unlocks']), 'unlocks')

for z in done: print('  ✔ ' + z)
for z in warn: print('  - ' + z)
if DRY: print('\nPREVIEW ONLY - nothing was changed.'); sys.exit()
bk = sys.argv[3]
for rel, tx in new.items():
    f = os.path.join(P, rel); q = os.path.join(bk, rel); os.makedirs(os.path.dirname(q), exist_ok=True); shutil.copy2(f, q)
for rel, tx in new.items():
    f = os.path.join(P, rel); st = os.stat(f); tmp = f + '.tmp-rb'
    with open(tmp, 'w', encoding='utf-8', newline='') as h: h.write(tx)
    os.chown(tmp, st.st_uid, st.st_gid); os.chmod(tmp, st.st_mode & 0o777); os.replace(tmp, f)
print('\nDONE. %d files changed. Backup: %s' % (len(new), bk)); print('Start Diamond in the panel.')
PY
if [ "${GO:-0}" = 1 ]; then
  B=/root/rewards-backup-$(date +%F-%H%M%S); mkdir -p "$B"
  python3 "$T/rb.py" "$D" go "$B" || { echo; echo "STOPPED - a check failed. Paste this output to Claude."; exit 1; }
else
  python3 "$T/rb.py" "$D" dry || { echo; echo "A check failed, nothing was changed. Paste this output to Claude."; exit 1; }
  echo; echo "== Team and ally settings (for the ally limit, not changed here)"
  grep -niE "ally|allies|teamlimit|team-?limit|max" "$D/plugins/BetterTeams/config.yml" | grep -vE "^[0-9]+:\s*#" | cut -c1-140 | head -40
fi
