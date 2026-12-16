#!/usr/bin/env bash
# Diamond SMP full player wipe (pre-launch). Default = DRY RUN (shows what would go, changes nothing).
#   sudo bash diamond-wipe.sh            -> dry run
#   sudo GO=1 bash diamond-wipe.sh       -> really wipe (Diamond must be STOPPED). Backs everything up first.
# Keeps: LuckPerms (store + staff ranks), FinalityBans, ChatSentry, SVCMute, CoreProtect, FinalityRankSync, DiscordSRV, builds/worlds.
# Resets: Nether + End. Turns the warzone regen schedule OFF; Finality Unlocks turns it back ON at launch.
V=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906
SID=71ff3aec-d103-4466-a9cd-58c06500b906
if [ "$GO" = "1" ]; then
  if docker ps --format '{{.Names}}' 2>/dev/null | grep -q "$SID"; then echo "Diamond is RUNNING - stop it in the panel first, then run this again."; exit 1; fi
fi
GO="$GO" python3 - "$V" <<'PY'
import os, re, sys, glob, json, shutil, tarfile, time
v = sys.argv[1]; pl = v + '/plugins'; GO = os.environ.get('GO') == '1'
def g(pattern): return sorted(glob.glob(os.path.join(v, pattern)))
wipe = []          # (path, why)
def add(pattern, why):
    for p in g(pattern):
        if os.path.exists(p): wipe.append((p, why))
# ---- worlds: player files in every world, fresh Nether + End
for lvl in g('*/level.dat'):
    w = os.path.dirname(lvl)
    for sub in ('playerdata', 'stats', 'advancements'):
        for f in sorted(glob.glob(os.path.join(w, sub, '*'))): wipe.append((f, 'player file'))
add('world_nether', 'fresh Nether'); add('world_the_end', 'fresh End')
# ---- plugins (player data only)
P = [
 ('plugins/CMI/cmi.sqlite.db*', 'CMI users: balance, homes, playtime, kit cooldowns'),
 ('plugins/CoinsEngine/data.db*', 'coins'),
 ('plugins/EconomyShopGUI-Premium/*.db*', 'shop limits/player data'),
 ('plugins/PvPManager/database.db*', 'PvP toggles / newbie protection'),
 ('plugins/VotingPlugin/Users.db*', 'vote points / streaks'),
 ('plugins/UltraCosmetics/data', 'cosmetics player data'),
 ('plugins/BetterTeams/teamInfo', 'teams'), ('plugins/BetterTeams/teams.yml', 'teams'),
 ('plugins/VeinMiner/veinminer.db*', 'veinminer toggles'),
 ('plugins/AxKoth/data.mv.db', 'KOTH stats'), ('plugins/AxKoth/data.trace.db', 'KOTH stats'),
 ('plugins/ajLeaderboards/cache.mv.db', 'leaderboards'), ('plugins/XLeaderBoards/*.mv.db', 'leaderboards'),
 ('plugins/BetterRTP/data', 'RTP cooldowns'),
 ('plugins/Multiverse-Inventories/players', 'per-world inventories'),
 ('plugins/Multiverse-Inventories/playernames.json', 'per-world inventories'),
 ('plugins/Multiverse-Inventories/groups/*/*.json', 'per-world inventories'),
 ('plugins/Multiverse-Inventories/worlds/*/*.json', 'per-world inventories'),
 ('plugins/FinalityChallenges/data.yml', 'challenges progress'), ('plugins/FinalityChallenges/mined.yml', 'challenges progress'),
 ('plugins/FinalityItems/perks.yml', 'perks'), ('plugins/FinalityItems/coin-drops-today.yml', 'coin drop limits'),
 ('plugins/finality-classes/players.yml', 'classes'),
 ('plugins/FinalityBosses/last-fights.yml', 'boss fight leaderboards'),
 ('plugins/FinalityUnlocks/data.yml', 'unlocks test progress'),
 ('plugins/FinalityPvP/data.yml', 'PvP stats'), ('plugins/FinalityPvP/playtime.yml', 'playtime'),
 ('plugins/PlayerVaults/newvaults', 'player vaults'),
 ('plugins/pvpstats/pvpstats.yml', 'PvP stats'),
 ('plugins/ajLeaderboards/past-resets', 'old leaderboards'),
 ('plugins/Skript/backups', 'old Skript backups'),
 ('plugins/FinalityItems/santa-grants.yml', 'santa hat grants'),
 ('plugins/FinalityPvP/names.yml', 'PvP name cache'),
]
for pat, why in P: add(pat, why)
listed = {os.path.realpath(p) for p, _ in wipe}
# ---- anything else that holds player data? (report only)
keep = {'FinalityAdvent', 'ChristmasMelodies', 'FancyNpcs', 'Vulcan', 'TeamEvents', 'LuckPerms', 'FinalityBans', 'ChatSentry', 'SVCMute', 'CoreProtect', 'FinalityRankSync', 'DiscordSRV', 'CMILib', 'spark', '.paper-remapped', 'bStats', 'FancyAnalytics'}
uuids = {os.path.splitext(f)[0].lower() for f in os.listdir(v + '/world/playerdata') if f.endswith('.dat')} if os.path.isdir(v + '/world/playerdata') else set()
ure = re.compile(r'[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}', re.I)
unknown = []
for name in sorted(os.listdir(pl)):
    if name in keep or not os.path.isdir(os.path.join(pl, name)): continue
    for d, ds, fs in os.walk(os.path.join(pl, name)):
        if any(os.path.realpath(d).startswith(x + os.sep) or os.path.realpath(d) == x for x in listed): continue
        uf = [f for f in fs if ure.fullmatch(os.path.splitext(f)[0] or '')]
        if len(uf) >= 3: unknown.append((d, f'{len(uf)} player files')); continue
        for f in fs:
            fp = os.path.join(d, f)
            if os.path.realpath(fp) in listed or not f.lower().endswith(('.yml', '.yaml', '.json', '.csv', '.txt')): continue
            if '.bak' in f or os.path.getsize(fp) > 20_000_000: continue
            try: found = {m.lower() for m in ure.findall(open(fp, encoding='utf-8', errors='replace').read())} & uuids
            except Exception: continue
            if len(found) >= 2: unknown.append((fp, f'{len(found)} players inside'))
rel = lambda p: os.path.relpath(p, v)
print('===== WILL BE WIPED')
grp = {}
for p, why in wipe: grp.setdefault(why, []).append(p)
for why, ps in grp.items():
    print(f'  {why}: ' + (f'{len(ps)} files' if len(ps) > 3 else ', '.join(rel(p) for p in ps)))
skv = pl + '/Skript/variables.csv'
skrows = []
if os.path.isfile(skv):
    skrows = [l for l in open(skv, encoding='utf-8', errors='replace').read().split('\n') if ure.search(l.split(',')[0] if l else '')]
    print(f'  Skript player variables: {len(skrows)} rows (other Skript variables kept)')
listed.add(os.path.realpath(skv))
for x in ('plugins/CMI/Saves/SkinsCache.yml',):
    listed.add(os.path.realpath(os.path.join(v, x)))
unknown = [(p, w) for p, w in unknown if os.path.realpath(p) not in listed and not any(os.path.realpath(p).startswith(x + os.sep) for x in listed)]
print('===== ALSO HOLDS PLAYER DATA (NOT wiped yet - tell Claude which to add)')
for p, why in unknown: print(f'  {rel(p)}  ({why})')
if not unknown: print('  nothing else found')
print('===== CMI/Saves files (kept - warps etc.)')
print('  ' + ', '.join(sorted(os.listdir(pl + '/CMI/Saves'))) if os.path.isdir(pl + '/CMI/Saves') else '  -')
sch = pl + '/CMI/Settings/Schedules.yml'
if not GO:
    print('\nDRY RUN - nothing changed.'); sys.exit(0)
# ---- backup then wipe
B = f'/root/diamond-wipe-backup-{time.strftime("%Y%m%d-%H%M")}.tar.gz'
with tarfile.open(B, 'w:gz') as t:
    for p, _ in wipe: t.add(p, arcname=rel(p))
    for extra in (sch, pl + '/FinalityUnlocks/config.yml', pl + '/Skript/variables.csv'):
        if os.path.exists(extra): t.add(extra, arcname=rel(extra))
print(f'\nBackup: {B}')
for p, _ in wipe:
    if os.path.isdir(p) and not os.path.islink(p): shutil.rmtree(p)
    elif os.path.exists(p): os.remove(p)
print(f'Wiped {len(wipe)} items.')
if skrows:
    shutil.copy2(skv, skv + '.bak-wipe')
    keep_rows = [l for l in open(skv, encoding='utf-8', errors='replace').read().split('\n') if not (l and ure.search(l.split(',')[0]))]
    open(skv, 'w', encoding='utf-8').write('\n'.join(keep_rows)); os.chown(skv, os.stat(pl).st_uid, os.stat(pl).st_gid)
    print(f'Skript: removed {len(skrows)} player variables')
# ---- warzone regen off now
import re
def sched_blocks(L):
    """CMI Schedules.yml blocks: (name, start, end, indent). Works whether schedules are top-level or under 'Schedules:'."""
    out = []
    for i, l in enumerate(L):
        m = re.match(r'^(\s*)([A-Za-z0-9_\-]+):\s*$', l)
        if not m: continue
        ind = len(m.group(1))
        j = i + 1
        while j < len(L) and (not L[j].strip() or L[j].lstrip().startswith('#')): j += 1
        if j >= len(L) or not re.match(r'^' + ' ' * (ind + 2) + r'Enabled:', L[j]): continue
        end = j
        while end < len(L):
            s = L[end]
            if s.strip() and not s.lstrip().startswith('#') and len(s) - len(s.lstrip()) <= ind and end > i: break
            end += 1
        out.append((m.group(2), i, end, ind))
    return out
def set_enabled(L, name, val):
    for n, a, b, ind in sched_blocks(L):
        if n == name:
            for j in range(a, b):
                if re.match(r'^' + ' ' * (ind + 2) + r'Enabled:', L[j]):
                    new = ' ' * (ind + 2) + 'Enabled: ' + ('true' if val else 'false')
                    if L[j] != new: L[j] = new; return True
    return False
if os.path.isfile(sch):
    L = open(sch, encoding='utf-8').read().split('\n')
    done = set_enabled(L, 'WarzoneRegeneration', False)
    open(sch, 'w', encoding='utf-8').write('\n'.join(L))
    print('Warzone regen schedule: OFF' if done else 'Warzone regen schedule: already off / not found')
# ---- Unlocks: turn it back on at launch
uc = pl + '/FinalityUnlocks/config.yml'
if os.path.isfile(uc):
    s = open(uc, encoding='utf-8').read()
    if 'WarzoneRegeneration' not in s:
        m = re.search(r'(\n  launch:\n(?:    .*\n)*?    commands: \[[^\n]*\][^\n]*\n)', s)
        if m:
            ins = ('    config-set:   # warzone regen stays off until launch\n'
                   '      - {plugin: CMI, file: Settings/Schedules.yml, path-ends-with: "WarzoneRegeneration.Enabled", unlocked: true, locked: false}\n'
                   '    after-config: ["cmi reload"]\n')
            s = s[:m.end()] + ins + s[m.end():]
            open(uc, 'w', encoding='utf-8').write(s); print('Unlocks: warzone regen switches back ON at launch')
        else: print('WARNING: launch entry not found in Unlocks config - turn warzone regen on by hand at launch')
# ---- file owner back to the server user
st = os.stat(pl)
for p in (sch, uc):
    if os.path.exists(p): os.chown(p, st.st_uid, st.st_gid)
print('\nDone. Start Diamond SMP.')
PY
