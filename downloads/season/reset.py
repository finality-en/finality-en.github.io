#!/usr/bin/env python3
"""Finality season reset core. Called by season-reset (bash) - don't run directly.
   reset.py full    <smp> [--ffa <ffa>] [--worlds --keep-radius N]
   reset.py players <smp> [--ffa <ffa>] <uuid:name> ...
Every step prints what it did. The caller makes the backup first and checks the server is stopped."""
import os, re, sys, json, glob, shutil, sqlite3, subprocess

UUID = r'[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}'
G, Y, R, D, B, Z = '\033[32m', '\033[33m', '\033[31m', '\033[2m', '\033[1m', '\033[0m'
def ok(m): print(f'  {G}✔{Z} {m}')
def skip(m): print(f'  {D}- {m}{Z}')
def warn(m): print(f'  {Y}! {m}{Z}')
def head(m): print(f'\n{B}{m}{Z}')

def worlds(root):
    return sorted(os.path.dirname(p) for p in glob.glob(f'{root}/*/level.dat'))

def empty_dir(path, label=None):
    if not os.path.isdir(path): return 0
    n = 0
    for e in os.listdir(path):
        p = os.path.join(path, e)
        if os.path.isdir(p) and not os.path.islink(p): shutil.rmtree(p)
        else: os.remove(p)
        n += 1
    if n: ok(f'{label or path}: {n} removed')
    return n

def rm(path, label=None):
    hit = False
    for p in [path] + [path + s for s in ('-journal', '-wal', '-shm')] + ([path[:-6] + '.trace.db'] if path.endswith('.mv.db') else []):
        if os.path.exists(p): os.remove(p); hit = True
    (ok if hit else skip)(f'{label or os.path.basename(path)}' + ('' if hit else ' (not there)'))

def write(path, text, label):
    if not os.path.exists(os.path.dirname(path)): return skip(f'{label} (plugin not installed)')
    open(path, 'w', encoding='utf-8').write(text); ok(label)

# ---------------------------------------------------------------- LuckPerms (H2) - permissions only, ranks kept
KEEP_PERMS = ("group.%", "killeffects.%")

def luckperms(root, uuids=None, dry=False):
    lp = f'{root}/plugins/LuckPerms'
    db = f'{lp}/luckperms-h2-v2.mv.db'
    if not os.path.exists(db): return skip('LuckPerms: no H2 database')
    jar = (glob.glob(f'{lp}/libs/h2*.jar') or [None])[0]
    image = os.environ.get('FT_JAVA_IMAGE', '')
    if not jar or not image:
        print(f'  {R}✘ LuckPerms: no H2 driver / java image found{Z}'); return False
    where = ' AND '.join(f"permission NOT LIKE '{p}'" for p in KEEP_PERMS)
    if uuids: where += ' AND uuid IN (' + ','.join(f"'{u}'" for u in uuids) + ')'
    sql = f"SELECT COUNT(*) FROM luckperms_user_permissions WHERE {where}" if dry else \
          f"DELETE FROM luckperms_user_permissions WHERE {where}"
    url = 'jdbc:h2:file:/lp/luckperms-h2-v2;MODE=MySQL;DATABASE_TO_LOWER=TRUE;IFEXISTS=TRUE'
    cmd = ['docker', 'run', '--rm', '-u', '0', '--entrypoint', 'java', '-v', f'{lp}:/lp', image,
           '-cp', '/lp/libs/' + os.path.basename(jar), 'org.h2.tools.Shell', '-url', url, '-user', '', '-password', '', '-sql', sql]
    r = subprocess.run(cmd, capture_output=True, text=True)
    st = os.stat(lp)
    for p in glob.glob(f'{lp}/luckperms-h2-v2*'):
        try: os.chown(p, st.st_uid, st.st_gid)
        except Exception: pass
    if r.returncode != 0:
        print(f'  {R}✘ LuckPerms: {(r.stderr or r.stdout).strip()[:300]}{Z}'); return False
    if dry:
        m = re.search(r'\n\s*(\d+)\s*\n', '\n' + r.stdout)
        ok(f'LuckPerms reachable ({m.group(1) if m else "?"} player permissions would be removed, ranks + kill effects kept)')
    else:
        m = re.search(r'Update count: (\d+)', r.stdout)
        ok(f'LuckPerms: {m.group(1) if m else "?"} player permissions removed (ranks + kill effects kept)')
    return True

# ---------------------------------------------------------------- text helpers for per-player edits
def ind(l): return len(l) - len(l.lstrip(' '))

def yaml_drop(path, uuid):
    """Remove every YAML key equal to uuid (with its whole block) and list items containing it."""
    if not os.path.exists(path): return 0
    lines = open(path, encoding='utf-8').read().split('\n'); out = []; i = 0; n = 0
    key = re.compile(r"^(\s*)['\"]?" + uuid + r"['\"]?:(\s.*)?$")
    while i < len(lines):
        m = key.match(lines[i])
        if m:
            k = len(m.group(1)); j = i + 1
            while j < len(lines) and (lines[j].strip() == '' or ind(lines[j]) > k): j += 1
            while j > i + 1 and lines[j - 1].strip() == '': j -= 1
            i = j; n += 1; continue
        if re.match(r'^\s*-\s', lines[i]) and uuid in lines[i]: i += 1; n += 1; continue
        out.append(lines[i]); i += 1
    if n: open(path, 'w', encoding='utf-8').write('\n'.join(out))
    return n

def sql_delete(path, table, col, uuid):
    if not os.path.exists(path): return 0
    c = sqlite3.connect(path)
    try:
        n = c.execute(f'DELETE FROM "{table}" WHERE "{col}"=?', (uuid,)).rowcount; c.commit(); return n
    except Exception: return 0
    finally: c.close()

# ---------------------------------------------------------------- full season reset
SMP_FILES = [
    ('plugins/CMI/cmi.sqlite.db', 'CMI: homes, playtime, nicknames, mail, kit cooldowns'),
    ('plugins/CoinsEngine/data.db', 'Coins (everyone back to 0)'),
    ('plugins/VotingPlugin/Users.db', 'Votes + streaks'),
    ('plugins/pvpstats/pvpstats.yml', 'PvP stats (kills, deaths, streaks, ELO)'),
    ('plugins/PvPManager/database.db', 'PvPManager (pvp toggle, newbie protection)'),
    ('plugins/AxKoth/data.mv.db', 'KOTH wins'),
    ('plugins/ajLeaderboards/cache.mv.db', 'Leaderboard cache (holograms)'),
    ('plugins/finality-classes/players.yml', 'Classes, specials, upgrades'),
    ('plugins/finality-classes/berserk.yml', 'Berserker kill counts'),
    ('plugins/FinalityChallenges/data.yml', 'Challenge scores + streaks'),
    ('plugins/FinalityChallenges/mined.yml', 'Blocks mined (all-time board)'),
    ('plugins/FinalityPvP/data.yml', 'FinalityPvP season data'),
    ('plugins/FinalityPvP/koth-data.yml', 'KOTH data'),
    ('plugins/FinalityPvP/playtime.yml', 'Playtime'),
    ('plugins/FinalityPvP/records.yml', 'Records'),
    ('plugins/FinalityPvP/names.yml', 'Name cache'),
    ('plugins/FinalityItems/perks.yml', 'Perks bought with coins'),
    ('plugins/FinalityItems/coin-drops-today.yml', 'Coin drop daily caps'),
    ('plugins/FinalityItems/santa-grants.yml', 'Santa Hat free-grant log'),
    ('plugins/FinalityBans/mining.yml', 'Anti-xray mining stats'),
    ('plugins/FinalityWebStats/players.json', 'Website stats (rebuilt on start)'),
    ('plugins/BetterRTP/data/database.db', 'RTP counts'),
    ('plugins/EconomyShopGUI-Premium/transactions/transactions.db', 'Shop transaction log'),
    ('plugins/TeamEvents/data.yml', 'Team events data'),
    ('plugins/TeamEvents/names.yml', 'Team events names'),
    ('plugins/Multiverse-Inventories/playernames.json', 'Multiverse-Inventories name cache'),
]
SMP_DIRS = [
    ('plugins/Multiverse-Inventories/players', 'Multiverse-Inventories profiles'),
    ('plugins/PlayerVaults/newvaults', 'Player vaults'),
    ('plugins/PlayerVaults/oldVaultsData', 'Old player vaults'),
    ('plugins/UltraCosmetics/data', 'Cosmetics (all unlocks)'),
    ('plugins/BetterTeams/teamInfo', 'Teams'),
    ('plugins/ajLeaderboards/past-resets', 'Leaderboard history'),
    ('plugins/VotingPlugin/TopVoter', 'Top voter history'),
]

def full(root, ffa, reset_worlds, keep_radius):
    head('Players')
    for w in worlds(root):
        n = sum(empty_dir(f'{w}/{d}', f'{os.path.basename(w)}/{d}') for d in ('playerdata', 'advancements', 'stats'))
        if not n: skip(f'{os.path.basename(w)}: no player files')
    for d in glob.glob(f'{root}/plugins/Multiverse-Inventories/groups/*') + glob.glob(f'{root}/plugins/Multiverse-Inventories/worlds/*'):
        empty_dir(d, 'Multiverse-Inventories ' + os.path.relpath(d, f'{root}/plugins/Multiverse-Inventories'))
    for d, label in SMP_DIRS: empty_dir(f'{root}/{d}', label)
    head('Plugin data')
    for f, label in SMP_FILES: rm(f'{root}/{f}', label)
    write(f'{root}/plugins/BetterTeams/teams.yml', '# This file should not need modification by the user\nteam:\nteams:\n', 'BetterTeams team list emptied')
    if os.path.exists(f'{root}/plugins/BetterTeams/chestpermissions.yml'):
        write(f'{root}/plugins/BetterTeams/chestpermissions.yml', '', 'BetterTeams chest claims emptied')
    if os.path.exists(f'{root}/plugins/AdvancedCrates/virtualKeys.yml'):
        write(f'{root}/plugins/AdvancedCrates/virtualKeys.yml', 'virtualKeys: {}\n', 'Crate virtual keys emptied')
    sk = f'{root}/plugins/Skript/variables.csv'
    if os.path.exists(sk):
        lines = open(sk, encoding='utf-8').read().split('\n')
        keep = [l for l in lines if not re.search(UUID, l)]
        open(sk, 'w', encoding='utf-8').write('\n'.join(keep)); ok(f'Skript: {len(lines) - len(keep)} per-player variables removed')
    head('Permissions')
    luckperms(root)
    if reset_worlds: world_reset(root, keep_radius)
    if ffa: ffa_reset(ffa)

def ffa_reset(ffa):
    head('FFA server')
    for w in worlds(ffa):
        for d in ('playerdata', 'advancements', 'stats'): empty_dir(f'{w}/{d}', f'FFA {os.path.basename(w)}/{d}')
    empty_dir(f'{ffa}/plugins/Multiverse-Inventories/players', 'FFA Multiverse-Inventories profiles')
    for f, label in [('plugins/pvpstats/pvpstats.yml', 'FFA PvP stats'), ('plugins/FinalityFFA/stats/FFA.yml', 'FFA ELO + stats'),
                     ('plugins/FinalityFFA/web/ffa.json', 'FFA website stats'), ('plugins/CMI/cmi.sqlite.db', 'FFA CMI data')]:
        rm(f'{ffa}/{f}', label)
    skip('FFA kit layouts kept')

def world_reset(root, keep_radius):
    head(f'Worlds (keeping everything within {keep_radius} blocks of 0,0 - spawn, warzone, End island)')
    lim = keep_radius // 512 + 1
    for w in worlds(root):
        name = os.path.basename(w)
        if name not in ('world', 'world_nether', 'world_the_end'): continue
        dims = {'world': '', 'world_nether': 'DIM-1', 'world_the_end': 'DIM1'}
        base = os.path.join(w, dims[name])
        n = 0
        for sub in ('region', 'entities', 'poi'):
            for f in glob.glob(os.path.join(base, sub, 'r.*.*.mca')):
                m = re.match(r'r\.(-?\d+)\.(-?\d+)\.mca$', os.path.basename(f))
                x, z = int(m.group(1)), int(m.group(2))
                # region covers blocks [x*512, x*512+511]; keep it if it touches the keep square
                if (x * 512 + 511) >= -keep_radius and x * 512 <= keep_radius and (z * 512 + 511) >= -keep_radius and z * 512 <= keep_radius: continue
                os.remove(f); n += 1
        ok(f'{name}: {n} region files removed (regenerate on next visit)')

# ---------------------------------------------------------------- specific players
def players(root, ffa, pairs):
    uuids = [u for u, _ in pairs]
    for u, name in pairs:
        head(f'{name}  {D}{u}{Z}')
        n = 0
        for w in worlds(root) + (worlds(ffa) if ffa else []):
            for d in ('playerdata', 'advancements', 'stats'):
                for f in glob.glob(f'{w}/{d}/{u}.*'): os.remove(f); n += 1
        for base in [root] + ([ffa] if ffa else []):
            mv = f'{base}/plugins/Multiverse-Inventories'
            for f in glob.glob(f'{mv}/players/{u}.json') + glob.glob(f'{mv}/*/*/{name}.json'): os.remove(f); n += 1
        for f in glob.glob(f'{root}/plugins/PlayerVaults/newvaults/{u}*') + glob.glob(f'{root}/plugins/PlayerVaults/newvaults/backups/{u}*') + \
                 glob.glob(f'{root}/plugins/UltraCosmetics/data/{u}.yml'):
            os.remove(f); n += 1
        (ok if n else skip)(f'inventory, ender chest, stats, vaults, cosmetics: {n} files')
        P = f'{root}/plugins'
        rows = 0
        for db, t, c in [(f'{P}/CMI/cmi.sqlite.db', 'users', 'player_uuid'), (f'{P}/CoinsEngine/data.db', 'coinsengine_users', 'uuid'),
                         (f'{P}/VotingPlugin/Users.db', 'Users', 'uuid'), (f'{P}/PvPManager/database.db', 'pmr_users', 'uuid'),
                         (f'{P}/BetterRTP/data/database.db', 'Players', 'uuid')]:
            rows += sql_delete(db, t, c, u)
        (ok if rows else skip)(f'homes, coins, votes, pvp toggle, rtp: {rows} rows')
        ent = 0
        for f in ['pvpstats/pvpstats.yml', 'finality-classes/players.yml', 'finality-classes/berserk.yml', 'FinalityChallenges/data.yml',
                  'FinalityChallenges/mined.yml', 'FinalityPvP/playtime.yml', 'FinalityPvP/data.yml', 'FinalityPvP/records.yml',
                  'FinalityItems/perks.yml', 'FinalityItems/santa-grants.yml', 'FinalityBans/mining.yml', 'AdvancedCrates/virtualKeys.yml']:
            ent += yaml_drop(f'{P}/{f}', u)
        if ffa:
            for f in ['pvpstats/pvpstats.yml', 'FinalityFFA/stats/FFA.yml']: ent += yaml_drop(f'{ffa}/plugins/{f}', u)
        (ok if ent else skip)(f'class, challenges, PvP stats, playtime, perks, keys: {ent} entries')
        team = None
        for f in glob.glob(f'{P}/BetterTeams/teamInfo/*.yml'):
            if u in open(f, encoding='utf-8').read(): team = f
        if team:
            txt = open(team, encoding='utf-8').read()
            if re.search(u + r'[^\n]*OWNER', txt): warn(f'owns a team ({os.path.basename(team)}) - disband or transfer it in game: /teama disband')
            else:
                yaml_drop(team, u); yaml_drop(f'{P}/BetterTeams/teams.yml', u); ok('removed from their team')
        else: skip('not in a team')
        sk = f'{P}/Skript/variables.csv'
        if os.path.exists(sk):
            lines = open(sk, encoding='utf-8').read().split('\n'); keep = [l for l in lines if u not in l]
            if len(keep) != len(lines): open(sk, 'w', encoding='utf-8').write('\n'.join(keep)); ok(f'Skript: {len(lines) - len(keep)} variables')
    head('Permissions')
    luckperms(root, uuids)

if __name__ == '__main__':
    a = sys.argv[1:]
    mode, root = a[0], a[1]
    ffa = a[a.index('--ffa') + 1] if '--ffa' in a else None
    if mode == 'check': sys.exit(0 if luckperms(root, dry=True) else 1)
    if mode == 'paths':   # everything a reset can change, for the backup
        out = []
        for w in worlds(root) + (worlds(ffa) if ffa else []):
            out += [f'{w}/{d}' for d in ('playerdata', 'advancements', 'stats')]
            if '--worlds' in a and os.path.basename(w) in ('world', 'world_nether', 'world_the_end') and not w.startswith(ffa or '//'):
                for dim in ('', 'DIM-1', 'DIM1'):
                    out += [os.path.join(w, dim, s) for s in ('region', 'entities', 'poi')]
        out += [f'{root}/{d}' for d, _ in SMP_DIRS] + [f'{root}/{f}' for f, _ in SMP_FILES]
        out += [f'{root}/plugins/{p}' for p in ('Multiverse-Inventories', 'BetterTeams', 'AdvancedCrates/virtualKeys.yml',
                'Skript/variables.csv', 'FinalityItems', 'FinalityBans/mining.yml', 'FinalityPvP', 'finality-classes/players.yml')]
        out += glob.glob(f'{root}/plugins/LuckPerms/luckperms-h2-v2*')
        if ffa: out += [f'{ffa}/plugins/{p}' for p in ('Multiverse-Inventories/players', 'pvpstats/pvpstats.yml', 'FinalityFFA/stats', 'FinalityFFA/web', 'CMI/cmi.sqlite.db')]
        print('\n'.join(sorted(set(p for p in out if os.path.exists(p)))))
        sys.exit(0)
    if mode == 'full':
        kr = int(a[a.index('--keep-radius') + 1]) if '--keep-radius' in a else 1024
        full(root, ffa, '--worlds' in a, kr)
    elif mode == 'players':
        pairs = [p.split(':', 1) for p in a[2:] if re.match(UUID + ':', p)]
        players(root, ffa, pairs)
    # every file back to the server's owner
    for base in [root] + ([ffa] if ffa else []):
        st = os.stat(base)
        subprocess.run(['chown', '-R', f'{st.st_uid}:{st.st_gid}', base])
