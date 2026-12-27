#!/usr/bin/env bash
# Diamond comeback update (27 Dec): reward cuts, balance fixes, Fair Play plugin, and a wipe of every custom weapon, armour piece, shard, crystal and gear voucher.
# Default = PREVIEW, changes nothing. Apply: GO=1 bash comeback.sh (Diamond stopped). Backups: /root/comeback-backup-<date>
JH=e9bed04; JS=ad3aa6b7123289f2256f7e5998e71ef4ff44c90af23bcd1114b5e987a62aa88f
ID=71ff3aec-d103-4466-a9cd-58c06500b906; D=/var/lib/pterodactyl/volumes/$ID; J=FinalityFairPlay-1.0.0.jar
if [ "${GO:-0}" = 1 ] && docker ps --format '{{.Names}}' 2>/dev/null | grep -q "$ID"; then echo "Diamond is still running. Stop it in the panel, then run this again. Nothing was changed."; exit 1; fi
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
cat > "$T/all.py" <<'PYA'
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

RB = 'n give demonic_cleaver' in open(P + '/AdvancedCrates/' + ('Crates' if os.path.isdir(P + '/AdvancedCrates/Crates') else 'crates') + '/koth.yml', encoding='utf-8').read()
t = str
if RB:
    t = str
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
    c = Y(C); v = c['vouchers']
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

else: warn.append('Reward cuts were already applied earlier, so they were skipped')

# ================= balance fixes + fair play hooks
B = 'FinalityBosses/config.yml'; get(B)
g0 = Y(B)['bosses']['grave_lord']
def ranks(X):
    n = next(ind(l) for l in X[1:] if l.strip() and not l.lstrip().startswith('#'))
    return [X[0]] + ["%s'%d': ['coins give {player} %d']" % (' ' * n, a, b) for a, b in ((1, 350), (2, 250), (3, 150))]
edit(B, ['bosses', 'grave_lord', 'rewards', 'rank'], ranks)
def hook(X):
    i = next(i for i, l in enumerate(X) if re.match(r'\s+participation:', l))
    if 'fairplay' not in X[i]: X[i] = re.sub(r"participation: \[", "participation: ['fairplay boss {player}', ", X[i])
    return X
edit(B, ['bosses', 'grave_lord', 'rewards'], hook)
def inline(key, **kv):
    def f(X):
        out = []
        for l in X:
            if re.match(r'\s+%s:\s*\{' % key, l):
                for k, v in kv.items(): l = re.sub(r'(\b%s: )[\d.\-]+' % k, r'\g<1>%s' % v, l)
            out.append(l)
        return out
    return f
ab = g0['abilities'].get('lightning-storm') or {}
def opt(path, pairs, label):
    try: edit(B, path, sub(pairs)); return True
    except KeyError: warn.append(label + ': not in the config, left alone'); return False
num = lambda k, v: (r'(\b%s:\s*)[\d.\-]+' % re.escape(k), r'\g<1>%s' % v)
li = opt(['bosses', 'grave_lord', 'abilities', 'lightning-storm'], [num('weight', min(6, ab.get('weight', 6))), num('strikes', min(3, ab.get('strikes', 3))), num('true-damage', min(1, ab.get('true-damage', 1))), num('armor-wear', min(1, ab.get('armor-wear', 1)))], 'Grave Lord lightning')
edit(B, ['bosses', 'grave_lord', 'apple-sickness'], sub([(r'^(\s+cooldown-seconds:\s*)\d+', r'\g<1>4'), (r'^(\s+enchanted-cooldown-seconds:\s*)\d+', r'\g<1>10')]))
w0 = Y(B).get('web-limit') or {}
edit(B, ['web-limit'], sub([(r'^(\s+max-webs:\s*)\d+', r'\g<1>8'), (r'^(\s+cooldown-seconds:\s*)\d+', r'\g<1>5')]))
f0 = Y(B)['weapon-effects']['frostfang']['freeze']['chance']
edit(B, ['weapon-effects', 'frostfang', 'freeze'], sub([(r'^(\s+chance:\s*)\d+', r'\g<1>10')]))
q = Y(B); g = q['bosses']['grave_lord']; r_ = g['rewards']
need(r_['participation'][0] == 'fairplay boss {player}' and 'voucher' not in t(r_['rank']) and len(r_['rank']) == 3, 'boss hook')
s_ = g['abilities'].get('lightning-storm') or {}; need(not li or (s_.get('strikes', 3) <= 3 and s_.get('armor-wear', 1) <= 1), 'lightning'); need(g['apple-sickness']['cooldown-seconds'] == 4, 'apple'); need(q['web-limit']['max-webs'] == 8, 'webs'); need(q['weapon-effects']['frostfang']['freeze']['chance'] == 10, 'frostfang')
need(list(q['bosses']) == list(yaml.safe_load(open(os.path.join(P, B), encoding='utf-8').read())['bosses']), 'boss list')
done += ['Grave Lord prizes: one per team, and saved if you are offline', 'Grave Lord lightning: %s -> %s strikes, wears armour %s -> %s, comes less often' % (ab.get('strikes'), s_.get('strikes'), ab.get('armor-wear'), s_.get('armor-wear')),
         'Gap cooldown at the Grave Lord: %ss -> 4s (egaps %ss -> 10s)' % (g0['apple-sickness'].get('cooldown-seconds'), g0['apple-sickness'].get('enchanted-cooldown-seconds')), 'Warzone webs: %s -> 8 before the 5s cooldown' % w0.get('max-webs'), 'Frostfang freeze chance: %s%% -> 10%%' % f0]
K = 'AxKoth/koths/koth.yml'; get(K)
edit(K, ['reward-commands'], sub([(r'- challenge voucher give %player% koth_rewards 1', '- fairplay koth %player%')])); need(Y(K)['reward-commands'] == ['fairplay koth %player%'], 'koth hook'); done.append('KOTH: the winning team sits out the next one')
N = 'FinalityUnlocks/config.yml'; get(N)
edit(N, ['unlocks', 'mega_koth'], sub([(r'\["axkoth start mega"\]', '["fairplay koth clear", "axkoth start mega"]')])); need(Y(N)['unlocks']['mega_koth']['commands'] == ['fairplay koth clear', 'axkoth start mega'], 'mega unlock')
# challenges, second cut (absolute numbers, so it is safe to run on top of the first one)
C = 'FinalityChallenges/config.yml'; get(C); z0 = Y(C)
def prize(place, coins, gone=(), **amt):
    def f(X):
        out = []
        for l in X:
            if any(re.search(x, l) for x in gone): continue
            l = re.sub(r'(coins give \{player\} )\d+', r'\g<1>%d' % coins, l); l = re.sub(r'[\d,]+ Coins', '{:,} Coins'.format(coins), l)
            for k, (label, v) in amt.items():
                l = re.sub(r'(give \{player\} %s )\d+' % k, r'\g<1>%d' % v, l); l = re.sub(r'\d+x ' + label, '%dx %s' % (v, label), l)
            out.append(l)
        return out
    edit(C, place, f)
AS, GS = ('Astral Shard', 1), ('Glacial Shard', 1)
EG = r'enchanted_golden_apple|Enchanted Golden Apple'; EE = r'spawnegg evil_elf|Evil Elf Spawn Egg'
prize(['rewards', 'daily', '1'], 1000, [EG], astral_shard=AS); prize(['rewards', 'daily', '2'], 600, astral_crystal=('Astral Crystal', 1)); prize(['rewards', 'daily', '3'], 300, astral_crystal=('Astral Crystal', 1))
prize(['rewards', 'weekly', '1'], 2000, astral_shard=AS); prize(['rewards', 'weekly', '2'], 1000, [EE], glacial_shard=GS); prize(['rewards', 'weekly', '3'], 500, [EE, r'demonic_voucher|Demonic Voucher'])
for d_, c_ in (('3', 400), ('5', 750), ('7', 1250), ('14', 2500), ('30', 6000)): edit(C, ['streaks', 'milestones', d_], sub([(r'(coins give \{player\} )\d+', r'\g<1>%d' % c_), (r'(relic )\d+', r'\g<1>1')]))
z = Y(C)
for a in ('daily', 'weekly', 'team'):
    for n in '123': need(len(z['rewards'][a][n]['commands']) >= 3 and len(z['rewards'][a][n]['display']) >= 3, 'challenge prizes ' + a + n)
need(set(z['vouchers']) == set(z0['vouchers']) and 'relic 1' in t(z['rewards']['weekly']['1']['commands']) and 'demonic' not in t(z['rewards']['weekly']) and 'coins give {player} 1000' in z['rewards']['daily']['1']['commands'], 'challenge nerf')
done += ['Daily challenges: 1,000 / 600 / 300 coins (was 2,500 / 1,250 / 500), 1 shard or crystal each, no enchanted gap', 'Weekly challenge: 2,000 / 1,000 / 500 coins (was 4,000 / 2,000 / 1,000), no Demonic Voucher, Elf egg for 1st only', 'Streaks: about half the coins, day 30 gives 1 Relic Key (was 2)']
I_ = 'FinalityItems/config.yml'
if 'Glacier Blade or Pickaxe' in get(I_): new[I_] = new[I_].replace('(a Glacier Blade or Pickaxe)', '(a Glacier Pickaxe)'); need(Y(I_)['kits'], 'starter kit'); done.append('Starter Kit text: 4 shards now says Glacier Pickaxe (the Blade needs 8)')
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
print('\nDONE. %d files changed. Backup: %s' % (len(new), bk)); 
PYA
cat > "$T/wipe.py" <<'PYW'
import os, re, sys, glob, gzip, zlib, struct, base64, json, shutil, collections, time, math
from multiprocessing import Pool
import yaml
V = sys.argv[1].rstrip('/'); P = V + '/plugins'; GO = sys.argv[2] == 'go'; BK = sys.argv[3] if GO else None
KEEP = {'glacier_pickaxe_1', 'glacier_pickaxe_2', 'glacier_pickaxe_3'}
GEAR = {'glacial_shard','astral_crystal','astral_shard','glacier_blade','astral_riftblade','astral_dagger','astral_bow','demonic_cleaver','frostfang','elf_candy_cane','marrowfang','hex_wand','krampus_chain','nutcracker_sabre','soulreaper','moon_sword','moon_bow','moon_axe',
 'resin_helmet','resin_chestplate','resin_leggings','resin_boots','resin_sword','resin_axe','demon_wings','yeti_hide','demonedge_helmet','demonedge_chestplate','demonedge_leggings','demonedge_boots','mushroom_elytra','blossom_elytra','oak_elytra',
 'mage_axe','mage_hammer','mage_staff','mage_bow','mage_shield','mage_shield_basic','ferren_sword','ferren_axe','ferren_bow','demon_sword','mage_assortment-mage_dagger','mage_assortment-mage_sword','mage_assortment-bow','mage_assortment-mage_axe','mage_assortment-mage_hammer','mage_assortment-mage_staff','mage_assortment-mage_bow','mage_assortment-shield','mage_assortment-mage_shield'}
FIX = {1: 1, 2: 2, 3: 4, 4: 8, 5: 4, 6: 8}
SC = str.maketrans('ᴀʙᴄᴅᴇꜰɢʜɪᴊᴋʟᴍɴᴏᴘǫʀꜱᴛᴜᴠᴡʏᴢ', 'abcdefghijklmnopqrstuvwyz')
GONE = re.compile(r'(astral|glacier|demonic|elf candy cane|frost ?(?:fang|king)?) voucher|glacier armou?r lootbox')
MORE = [('koth reward voucher','KOTH Reward Vouchers'),('grave lord - ','Grave Lord prize vouchers'),('relic key','Relic Keys'),('koth key','KOTH Keys'),('starter kit','Season Starter Kits')]

class Cut:
    """walks NBT and collects the byte ranges to cut out. Everything else stays byte for byte the same."""
    def __init__(s, b): s.b = b; s.ed = []; s.n = collections.Counter(); s.other = collections.Counter(); s.wings = 0
    def st(s, p):
        n = struct.unpack_from('>H', s.b, p)[0]; return s.b[p+2:p+2+n].decode('utf-8', 'replace'), p + 2 + n
    def skip(s, t, p):
        if t in FIX: return p + FIX[t]
        if t == 8: return p + 2 + struct.unpack_from('>H', s.b, p)[0]
        if t in (7, 11, 12): return p + 4 + struct.unpack_from('>i', s.b, p)[0] * {7: 1, 11: 4, 12: 8}[t]
        raise ValueError('bad tag %d' % t)
    def gear(s, d):
        """item id if this compound is a custom gear item"""
        c = d.get('components')
        if not isinstance(c, dict): return None
        cd = c.get('minecraft:custom_data'); pb = cd.get('PublicBukkitValues') if isinstance(cd, dict) else None
        i = pb.get('nexo:id') if isinstance(pb, dict) else None
        if i in GEAR: return i
        nm = re.sub(r'\s+', ' ', re.sub(r'§.', '', text(c.get('minecraft:custom_name'))).translate(SC)).strip().lower()
        if d.get('id') == 'minecraft:netherite_sword' and nm == 'koth sword': return 'koth_sword'
        m = GONE.search(nm) if isinstance(cd, dict) and cd else None
        if m: return m.group(0).replace(' ', '_')
        if nm and i not in KEEP:
            for k, lab in MORE:
                if k in nm: s.other[lab] += int(d.get('count') or 1); break
        return None
    def walk(s, t, p, key=None):
        """returns (end, value, kind) kind: gear id if the element must go"""
        if t == 10:
            d, kids, p0, m0, slot = {}, [], p, len(s.ed), b''
            while True:
                q = p; k = s.b[p]; p += 1
                if k == 0: break
                nm, p = s.st(p); m = len(s.ed); p, v, g = s.walk(k, p, nm); d[nm] = v
                if nm == 'Slot': slot = s.b[q:p]
                if g: del s.ed[m:]; kids.append((nm, q, p, g))
            i = s.gear(d)
            if i: s.n[i] += int(d.get('count') or 1); return p, d, i
            o = plain(d)
            if o is not None:
                s.n['demon_wings (attached)'] += 1; del s.ed[m0:]; h = 3 + struct.unpack_from('>H', o, 1)[0]
                if cut(o)[2]: return p, d, 'demon_wings (attached)'
                s.ed.append((p0, p, slot + o[h:])); return p, d, None
            if d.get('id') == 'minecraft:item_display':      # decoration, leave it
                for _, _, _, g in kids: s.n[g] -= 1
                s.n += collections.Counter(); return p, d, None
            for nm, a, z, g in kids:
                if nm == 'item' and 'slot' in d and len(d) <= 2: return p, d, g      # {slot, item} wrapper
                s.ed.append((a, z, b''))
            return p, d, None
        if t == 9:
            e = s.b[p]; n = struct.unpack_from('>i', s.b, p + 1)[0]; h = p + 1; p += 5; out = []; gone = 0
            if n <= 0: return p, [], None
            if e in FIX: return p + FIX[e] * n, None, None
            for _ in range(n):
                q = p; m = len(s.ed); p, v, g = s.walk(e, p); out.append(v)
                if g:
                    del s.ed[m:]
                    if key in ('ArmorItems', 'HandItems'): s.ed.append((q, p, b'\0'))
                    else: s.ed.append((q, p, b'')); gone += 1
            if gone: s.ed.append((h, h + 4, struct.pack('>i', n - gone)))
            return p, out, None
        if t == 8: v, p = s.st(p); return p, v, None
        if t == 7: q = s.skip(t, p); return q, s.b[p+4:q], None
        if t in (1, 2, 3, 4): f = {1: '>b', 2: '>h', 3: '>i', 4: '>q'}[t]; return p + FIX[t], struct.unpack_from(f, s.b, p)[0], None
        return s.skip(t, p), None, None
def plain(d):
    """nbt of the chestplate as it was before Demon Wings were put on it"""
    c = d.get('components'); c = c.get('minecraft:custom_data') if isinstance(c, dict) else None; c = c.get('PublicBukkitValues') if isinstance(c, dict) else None
    b = next((v for k, v in c.items() if k.endswith('wings_chest_original')), None) if isinstance(c, dict) else None
    return gzip.decompress(b) if isinstance(b, bytes) and b[:2] == b'\x1f\x8b' else None

class Snbt:
    """text form of NBT. Scalars keep their exact text, so only removed items change."""
    def __init__(s, x): s.x = x; s.p = 0
    def ws(s):
        while s.p < len(s.x) and s.x[s.p] in ' \n\r\t': s.p += 1
    def word(s, stop):
        a = s.p
        if s.x[a] in '"\'':
            q = s.x[a]; s.p += 1
            while s.x[s.p] != q: s.p += 2 if s.x[s.p] == '\\' else 1
            s.p += 1
        else:
            while s.p < len(s.x) and s.x[s.p] not in stop: s.p += 1
        return s.x[a:s.p].strip()
    def val(s):
        s.ws(); c = s.x[s.p]
        if c == '{':
            s.p += 1; o = []; s.ws()
            if s.x[s.p] == '}': s.p += 1; return ('d', o)
            while True:
                s.ws(); k = s.word(':'); s.ws(); assert s.x[s.p] == ':'; s.p += 1; o.append((k, s.val())); s.ws(); e = s.x[s.p]; s.p += 1
                if e == '}': return ('d', o)
                assert e == ','
        if c == '[':
            if re.match(r'\[[BIL];', s.x[s.p:s.p+3]): e = s.x.index(']', s.p) + 1; a = s.p; s.p = e; return ('s', s.x[a:e])
            s.p += 1; o = []; s.ws()
            if s.x[s.p] == ']': s.p += 1; return ('l', o)
            while True:
                o.append(s.val()); s.ws(); e = s.x[s.p]; s.p += 1
                if e == ']': return ('l', o)
                assert e == ','
        return ('s', s.word(',]}'))
def sread(x):
    q = Snbt(x); v = q.val(); q.ws(); assert q.p == len(x), 'bad snbt'; return v
def swrite(n): return n[1] if n[0] == 's' else '{' + ','.join(k + ':' + swrite(v) for k, v in n[1]) + '}' if n[0] == 'd' else '[' + ','.join(swrite(v) for v in n[1]) + ']'
def unq(t):
    if t[:1] in '"\'' and len(t) > 1: return re.sub(r'\\(.)', r'\1', t[1:-1])
    return t
def py(n):
    if n[0] == 'd': return {unq(k): py(v) for k, v in n[1]}
    if n[0] == 'l': return [py(v) for v in n[1]]
    t = n[1]
    if t.startswith('[B;'): return bytes(int(v.strip().rstrip('bB')) & 255 for v in t[3:-1].split(',') if v.strip())
    return unq(t)
def amount(d):
    try: return int(float(str(d.get('count') or d.get('amount') or 1).rstrip('bBsSlLdDfF')))
    except Exception: return 1
def sclean(n, c):
    """drops gear from an SNBT tree -> (node, gear id)"""
    if n[0] == 's': return n, None
    if n[0] == 'l':
        o = []
        for v in n[1]:
            v, g = sclean(v, c)
            if not g: o.append(v)
        return ('l', o), None
    d = py(n); i = c.gear(d)
    if i: c.n[i] += amount(d); return n, i
    if plain(d) is not None: raise ValueError('Demon Wings inside a stored container')
    o = []
    for k, v in n[1]:
        v, g = sclean(v, c)
        if g and unq(k) == 'item' and len(n[1]) <= 2: return n, g
        if not g: o.append((k, v))
    return ('d', o), None
def jclean(o, c):
    """Multiverse-Inventories json -> (new value, drop it?)"""
    if isinstance(o, list): return [v for v, g in (jclean(x, c) for x in o) if not g], False
    if isinstance(o, str) and o[:4] == 'H4sI':
        b = gzip.decompress(base64.b64decode(o))
        if b[:1] != b'\x0a': return o, False
        y, k, root = cut(b); c.n.update(k.n); c.other.update(k.other)
        return (None, True) if root else (base64.b64encode(gzip.compress(y)).decode(), False) if k.n else (o, False)
    if not isinstance(o, dict): return o, False
    if isinstance(o.get('components'), dict) and ('id' in o or '==' in o):
        t = {k: sread(v) if isinstance(v, str) else None for k, v in o['components'].items()}
        d = {'id': o.get('id'), 'count': o.get('count'), 'components': {k: py(v) for k, v in t.items() if v is not None}}; i = c.gear(d)
        if i: c.n[i] += amount(d); return None, True
        w = plain(d)
        if w is not None:
            c.n['demon_wings (attached)'] += 1
            return (None, True) if cut(w)[2] else (base64.b64encode(gzip.compress(w)).decode(), False)
        new = dict(o['components'])
        for k, v in t.items():
            if v is None: continue
            m = sum(c.n.values()); v2, g = sclean(v, c)
            if sum(c.n.values()) != m: new[k] = swrite(v2)
        return {**o, 'components': new}, False
    out = {}
    for k, v in o.items():
        v, g = jclean(v, c)
        if not g: out[k] = v
    return out, False
def mvfile(f):
    raw = open(f, encoding='utf-8').read(); c = Cut(b''); o = json.loads(raw); y, _ = jclean(o, c)
    if not c.n: return None, c
    c2 = Cut(b''); jclean(y, c2)
    if c2.n: raise ValueError('second pass still found gear')
    return json.dumps(y, ensure_ascii=False, separators=(',', ':')), c
QUEUE = re.compile(r'(voucher give \S+ (astral|glacier|demonic|elf|frost)_voucher|challenge give \S+ (' + '|'.join(sorted(GEAR)) + r')|lootbox give \S+ glacier_set)\b')
def queue(f):
    """unclaimed challenge rewards: drop the ones that give gear or shards"""
    raw = open(f, encoding='utf-8').read(); y = yaml.safe_load(raw) or {}; q = y.get('pending-rewards') or {}; n = 0; keep = {}
    for u, l in q.items():
        z = [e for e in (l or []) if not (isinstance(e, dict) and QUEUE.search(str(e.get('c'))))]; n += len(l or []) - len(z)
        if z: keep[u] = z
    if not n: return None, 0
    L = raw.split('\n'); a = next(i for i, l in enumerate(L) if l.startswith('pending-rewards:')); b = next((i for i in range(a + 1, len(L)) if L[i].strip() and not L[i].startswith(' ')), len(L))
    L[a:b] = (yaml.safe_dump({'pending-rewards': keep}, allow_unicode=True, width=10000, default_flow_style=False).rstrip('\n').split('\n') if keep else []) + ([''] if b == len(L) else []); x = '\n'.join(L)
    want = {k: v for k, v in y.items() if k != 'pending-rewards'}; 
    if keep: want['pending-rewards'] = keep
    if yaml.safe_load(x) != want: raise ValueError('challenge rewards file did not come out as expected')
    return x, n
def text(o):
    if isinstance(o, str):
        return ' '.join(re.findall(r'"?text"?\s*:\s*"([^"]*)"', o)) if o[:1] in '{[' else o
    if isinstance(o, list): return ''.join(text(x) for x in o)
    if isinstance(o, dict): return str(o.get('text') or o.get('') or '') + text(o.get('extra') or '')
    return ''
def cut(b):
    """nbt bytes -> (new bytes, Cut, root was gear)"""
    c = Cut(b); _, p = c.st(1); e, _, g = c.walk(b[0], p)
    if e != len(b): raise ValueError('trailing data')
    if g: return None, c, True
    out, q = [], 0
    for a, z, r in sorted(c.ed): out.append(b[q:a]); out.append(r); q = z
    out.append(b[q:]); return b''.join(out), c, False
HIT = re.compile(rb'nexo:id|KOTH|\xe1\xb4\x8b|oucher|Key|\xe1\xb4\x87\xca\x8f|ootbox')
def region(f):
    n, oth, ch, er, w = collections.Counter(), collections.Counter(), [], [], 0
    try: d = open(f, 'rb').read()
    except Exception as e: return f, n, oth, ch, [str(e)], 0
    for i in range(0, min(4096, len(d)), 4):
        o = int.from_bytes(d[i:i+3], 'big') * 4096
        if not o or o + 5 > len(d): continue
        ln = int.from_bytes(d[o:o+4], 'big'); k = d[o+4]; r = d[o+5:o+4+ln]
        try:
            x = zlib.decompress(r) if k == 2 else gzip.decompress(r) if k == 1 else r if k == 3 else None
            if x is None: er.append('compression type %d' % k); continue
            if not HIT.search(x): continue
            y, c, _ = cut(x); oth.update(c.other); w += c.wings
            if c.n:
                y2, c2, _ = cut(y)
                if c2.n: raise ValueError('second pass still found gear')
                n.update(c.n); ch.append((i, k, y))
        except Exception as e: er.append('chunk %d: %s' % (i // 4, e))
    return f, n, oth, ch, er, w
def save_region(f, ch):
    d = bytearray(open(f, 'rb').read())
    for i, k, y in ch:
        z = zlib.compress(y, 6) if k == 2 else gzip.compress(y) if k == 1 else y
        o = int.from_bytes(d[i:i+3], 'big'); have = d[i+3]; need = math.ceil((len(z) + 5) / 4096)
        if need > 255: raise ValueError('chunk too big')
        if need > have:
            d += b'\0' * (-len(d) % 4096); o = len(d) // 4096; d += b'\0' * need * 4096; d[i:i+3] = o.to_bytes(3, 'big'); d[i+3] = need
        s = o * 4096; d[s:s+len(z)+5] = struct.pack('>i', len(z) + 1) + bytes([k]) + z
    return bytes(d)
def write(f, b):
    q = os.path.join(BK, os.path.relpath(f, V)); os.makedirs(os.path.dirname(q), exist_ok=True); shutil.copy2(f, q)
    st = os.stat(f); os.chown(q, st.st_uid, st.st_gid); t = f + '.tmp-wipe'
    with open(t, 'wb') as h: h.write(b)
    os.chown(t, st.st_uid, st.st_gid); os.chmod(t, st.st_mode & 0o777); os.replace(t, f)
def vault(f, empty):
    y = yaml.safe_load(open(f, encoding='utf-8')) or {}; n, oth, ch, w = collections.Counter(), collections.Counter(), False, 0
    for key, v in y.items():
        if not isinstance(v, str) or not re.fullmatch(r'vault\d+', str(key)): continue
        b = base64.b64decode(re.sub(r'\s', '', v)); q = 4; cnt = struct.unpack_from('>i', b, 0)[0]; it = []
        if not 0 < cnt <= 54: raise ValueError('unknown vault format')
        for _ in range(cnt):
            l = struct.unpack_from('>i', b, q)[0]; it.append(b[q+4:q+4+l]); q += 4 + l
        if q != len(b): raise ValueError('unknown vault format')
        hit = False
        for j, x in enumerate(it):
            if x[:2] != b'\x1f\x8b':
                if len(x) <= 8: empty[x] += 1
                continue
            r, c, root = cut(gzip.decompress(x)); oth.update(c.other); w += c.wings
            if c.n: n.update(c.n); hit = True; it[j] = None if root else gzip.compress(r)
        if hit: ch = True; y[key] = it
    return y, n, oth, ch, w
GP = re.compile(('nexo:id[^a-z0-9]{1,12}(' + '|'.join(sorted(GEAR)) + ')').encode())
def deep(b, pat):
    """plain text, plus base64 blobs (raw, gzip or zlib inside)"""
    c = len(pat.findall(b))
    for m in re.finditer(rb'[A-Za-z0-9+/\r\n ]{80,}={0,2}', b):
        try: x = base64.b64decode(re.sub(rb'\s', b'', m.group(0)) + b'==')
        except Exception: continue
        c += len(pat.findall(x)); i = x.find(b'\x1f\x8b\x08')
        while i >= 0:
            try: c += len(pat.findall(zlib.decompressobj(31).decompress(x[i:])))
            except Exception: pass
            i = x.find(b'\x1f\x8b\x08', i + 3)
    return c
def main():
    names = {}
    try: names = {e['uuid']: e['name'] for e in json.load(open(V + '/usercache.json'))}
    except Exception: pass
    tot, oth, errs, jobs, where, wings = collections.Counter(), collections.Counter(), [], [], collections.Counter(), 0
    for f in glob.glob(V + '/*/playerdata/*.dat') + glob.glob(V + '/*/players/data/*.dat'):
        try:
            r = open(f, 'rb').read(); z = r[:2] == b'\x1f\x8b'; x = gzip.decompress(r) if z else r
            y, c, _ = cut(x); oth.update(c.other); wings += c.wings
            if c.n: tot.update(c.n); where['player inventories and ender chests'] += sum(c.n.values()); jobs.append((f, gzip.compress(y) if z else y))
        except Exception as e: errs.append('%s: %s' % (os.path.basename(f), e))
    empty, vs = collections.Counter(), []
    for f in glob.glob(P + '/PlayerVaults/newvaults/*.yml'):
        try:
            y, n, o, ch, w = vault(f, empty); oth.update(o); wings += w
            if ch: tot.update(n); where['player vaults'] += sum(n.values()); vs.append((f, y))
        except Exception as e: errs.append('vault %s: %s' % (names.get(os.path.basename(f)[:-4], os.path.basename(f)), e))
    mv = [os.path.join(d, x) for d, _, fs in os.walk(P + '/Multiverse-Inventories') for x in fs if x.endswith('.json') and x != 'playernames.json']; mvn = collections.Counter()
    for f in mv:
        try:
            x, c = mvfile(f)
            if x is not None: mvn.update(c.n); jobs.append((f, x.encode()))
            left = deep((x if x is not None else open(f, encoding='utf-8').read()).encode(), GP)
            if left: raise ValueError('%d items in a format I do not know' % left)
        except Exception as e: errs.append('%s: %s' % (os.path.relpath(f, P), e))
    qf = P + '/FinalityChallenges/data.yml'; qn = 0
    if os.path.isfile(qf):
        try:
            x, qn = queue(qf)
            if x is not None: jobs.append((qf, x.encode()))
        except Exception as e: errs.append('FinalityChallenges/data.yml: %s' % e)
    e0 = empty.most_common(1)[0][0] if empty else None
    if vs and e0 is None: errs.append('no empty vault slot found to copy')
    elif vs:
        for f, y in vs:
            for k, it in y.items():
                if isinstance(it, list):
                    b = struct.pack('>i', len(it)) + b''.join(struct.pack('>i', len(x)) + x for x in ((e0 if x is None else x) for x in it)); s = base64.b64encode(b).decode()
                    y[k] = '\n'.join(s[i:i+76] for i in range(0, len(s), 76)) + '\n'
            jobs.append((f, yaml.safe_dump(y, default_flow_style=False, allow_unicode=True, width=200).encode()))
    rf = [os.path.join(d, x) for d, _, fs in os.walk(V) if os.path.basename(d) in ('region', 'entities') and '/plugins' not in d and 'backup' not in d.lower() for x in fs if x.endswith('.mca')]
    rj = []
    with Pool(6) as pool:
        for f, n, o, ch, er, w in pool.imap_unordered(region, rf, 4):
            oth.update(o); wings += w; errs += ['%s %s' % (os.path.relpath(f, V), e) for e in er]
            if ch: tot.update(n); where['frames, dropped items, minecarts' if '/entities/' in f else 'chests, barrels, shulkers, pots'] += sum(n.values()); rj.append((f, ch))
    print('Custom weapons, armour, shards, crystals and gear vouchers found: %d' % sum(tot.values()))
    for k, n in tot.most_common(): print('   %3d x %s' % (n, k))
    print('Where: ' + (', '.join('%s %d' % z for z in where.most_common()) or 'nowhere'))
    print('Files to clean: %d' % (len(jobs) + len(rj)))
    print('\nNOT removed (keys may have been bought, and these now pay the new smaller prizes):'); [print('   %5d x %s' % (n, k)) for k, n in oth.most_common()] or print('   none')
    pat = GP; found = []
    for d, ds, fs in os.walk(P):
        ds[:] = [x for x in ds if x not in ('CoreProtect', 'PlayerVaults', 'Multiverse-Inventories', 'FancyNpcs', 'Vulcan', 'Nexo', 'logs', 'AdvancedCrates', 'EliteLootbox', '.paper-remapped') and 'backup' not in x.lower()]
        for x in fs:
            f = os.path.join(d, x)
            if '.bak' in x or x.endswith(('.jar', '.gz', '.zip')) or os.path.getsize(f) > 400_000_000: continue
            try: c = deep(open(f, 'rb').read(), pat)
            except Exception: c = 0
            if c: found.append('%s (%d)' % (os.path.relpath(f, P), c))
    pv = len(glob.glob(P + '/PlayerVaults/newvaults/*.yml')); pd = len(glob.glob(V + '/*/playerdata/*.dat')); print('Checked: %d players (inventory, worn armour, ender chest), %d player vault files, %d map files' % (pd, pv, len(rf)))
    print('Team chests and other plugin files with gear inside: ' + (', '.join(found) + '   <-- NOT cleaned, paste this to Claude' if found else 'none'))
    print('Multiverse-Inventories copies: %d items in %d files' % (sum(mvn.values()), sum('/Multiverse-Inventories/' in f for f, _ in jobs)) + ' (the same gear saved again, cleaned too)')
    print('Unclaimed challenge rewards that give gear or shards: %d' % qn)
    if errs:
        print('\n!! %d files could not be read safely:' % len(errs)); [print('   ' + e) for e in errs[:12]]; print('NOTHING WAS CHANGED. Paste this to Claude.'); sys.exit(1)
    if not GO: print('\nPREVIEW ONLY - nothing was changed.'); return
    if shutil.disk_usage(BK).free < 2 * sum(os.path.getsize(f) for f, _ in jobs + rj) + 10**9: print('Not enough disk space for the backup. Nothing was changed.'); sys.exit(1)
    for f, b in jobs: write(f, b)
    for f, ch in rj: write(f, save_region(f, ch))
    left = collections.Counter()
    for f, _ in jobs:
        if f.endswith('.json'): left.update(mvfile(f)[1].n)
        elif f == qf: left.update({'reward': queue(f)[1]})
        elif f.endswith('.dat'): r = open(f, 'rb').read(); left.update(cut(gzip.decompress(r) if r[:2] == b'\x1f\x8b' else r)[1].n)
        else: left.update(vault(f, collections.Counter())[1])
    for f, _ in rj:
        z = region(f); left.update(z[1])
        if z[4]: print('!! check %s: %s' % (f, z[4][:2]))
    print('\nDONE. Removed %d items from %d files. Left over: %d' % (sum(tot.values()), len(jobs) + len(rj), sum(left.values()))); print('Backup: ' + BK)
if __name__ == '__main__': main()
PYW
curl -fsSLo "$T/$J" "https://raw.githubusercontent.com/finality-en/finality-en.github.io/$JH/plugins/finality-fairplay/dist/$J" && echo "$JS  $T/$J" | sha256sum -c --quiet - || { echo "Plugin download failed. Nothing was changed."; exit 1; }
if [ "${GO:-0}" != 1 ]; then
  echo "=== 1. SETTINGS"; python3 "$T/all.py" "$D" dry || { echo "A check failed, nothing was changed. Paste this to Claude."; exit 1; }
  echo; echo "=== 2. GEAR WIPE (reading the whole map, about 4 minutes)"; nice -n 10 python3 "$T/wipe.py" "$D" dry
  exit
fi
B=/root/comeback-backup-$(date +%F-%H%M%S); mkdir -p "$B/plugins" "$B/files"
echo "=== 1. SETTINGS"; python3 "$T/all.py" "$D" go "$B/plugins" || { echo "STOPPED - a check failed, nothing was changed. Paste this to Claude."; exit 1; }
echo; echo "=== 2. FAIR PLAY PLUGIN"; mv "$D"/plugins/FinalityFairPlay-*.jar "$B/" 2>/dev/null; cp "$T/$J" "$D/plugins/$J" && chown --reference="$D/plugins" "$D/plugins/$J" && echo "  ✔ $J installed"
echo; echo "=== 3. GEAR WIPE (about 5 minutes, don't start the server yet)"; python3 "$T/wipe.py" "$D" go "$B/files" || { echo "The settings and plugin are in, but NO gear was removed. Paste this to Claude before starting Diamond."; exit 1; }
echo; echo "ALL DONE. Start Diamond in the panel, then type in its console:  fairplay status"
echo "To undo the gear wipe: stop Diamond, then run:  cp -a $B/files/. $D/"
