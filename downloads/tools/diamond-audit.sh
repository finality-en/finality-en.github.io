#!/usr/bin/env bash
# Diamond SMP pre-launch audit. READ-ONLY: changes nothing, prints no secrets. Each line: OK / WARN / FAIL.
V=/var/lib/pterodactyl/volumes
python3 - "$V" <<'PY'
import os, re, sys, glob, json
V = sys.argv[1]; D = V + '/71ff3aec-d103-4466-a9cd-58c06500b906'; P = D + '/plugins'
SMP = V + '/9b618852-57d9-4326-b2ae-506798142a97/plugins'
res = {'OK': 0, 'WARN': 0, 'FAIL': 0}
def r(level, msg): res[level] += 1; print(f'  {level:4} {msg}')
def rd(f):
    try: return open(f, encoding='utf-8', errors='replace').read()
    except Exception: return None
def chk(cond, ok, bad, level='FAIL'): r('OK', ok) if cond else r(level, bad)
def block(s, key):
    m = re.search(r'(?m)^  ' + re.escape(key) + r':\n((?:    .*\n|\n)*)', s or ''); return m.group(1) if m else ''
print('===== Finality Unlocks')
u = rd(P + '/FinalityUnlocks/config.yml') or ''
import datetime
from zoneinfo import ZoneInfo
_lm = re.search(r'(?m)^launch:\s*"([^"]+)"', u)
try: LAUNCH = datetime.datetime.strptime(_lm.group(1), '%Y-%m-%d %H:%M').replace(tzinfo=ZoneInfo('Europe/London'))
except Exception: LAUNCH = None
def at(off):
    m = re.fullmatch(r'\+(?:(\d+)d)?(?:(\d+)h)?(?:(\d+)m)?', off or '')
    return LAUNCH + datetime.timedelta(days=int(m.group(1) or 0), hours=int(m.group(2) or 0), minutes=int(m.group(3) or 0)) if (m and LAUNCH) else None
fmt = lambda d: d.strftime('%a %d %b %Y %H:%M') if d else '?'
chk(LAUNCH and LAUNCH > datetime.datetime.now(ZoneInfo('Europe/London')), 'launch ' + fmt(LAUNCH), 'launch time is missing or already passed: ' + fmt(LAUNCH))
chk(not re.search(r'(?m)^launch-reset:\s*false', u), 'test progress wiped automatically at launch', 'launch-reset is OFF')
chk(re.search(r'(?m)^  channel-id:\s*"1578837181349503048"', u), 'posts go to the Unlocks Discord channel', 'Unlocks Discord channel not set', 'WARN')
lb = block(u, 'launch')
chk('whitelist off' in lb, 'whitelist turns off at launch', 'launch does NOT turn the whitelist off')
chk('cmi-schedule: WarzoneRegeneration' in lb, 'warzone regen switches on at launch', 'launch does NOT switch warzone regen on (run update-109)')
_mk = re.search(r'(?m)^    at:\s*"([^"]+)"', block(u, 'mega_koth'))
chk(_mk and 'axkoth start mega' in block(u, 'mega_koth'), 'Mega KOTH ' + fmt(at(_mk.group(1) if _mk else '')), 'Mega KOTH not set up in the Unlocks timeline')
chk(not re.search(r'(?m)^\s+mystery:\s*true', u), 'no mystery unlocks', 'some unlocks are still mysteries', 'WARN')
chk('kitopen' in u, '/kitopen locked with kits', '/kitopen not in the kits lock')
chk('boss-schedule: evil_elf' in u and 'boss-schedule: grave_lord' in u, 'Evil Elf + Grave Lord switched by Unlocks', 'boss switches missing (run update-104+)')
m = re.search(r'(?:nexo give \{player\} |\bn give )([A-Za-z0-9_\-]+)', u)
nexo_ids = set()
for f in glob.glob(P + '/Nexo/items/**/*.yml', recursive=True): nexo_ids |= set(re.findall(r'(?m)^([A-Za-z0-9_\-]+):\s*$', rd(f) or ''))
chk(m and m.group(1) in nexo_ids, f'dragon reward item exists in Nexo ({m.group(1) if m else "-"})', f'dragon reward Nexo item NOT found: {m.group(1) if m else "none set"}')
fr = rd(P + '/FinalityRecipes/config.yml') or ''
for g in ('glacier', 'astral'):
    chk(re.search(r'\b' + g + r'\b', fr, re.I), f'FinalityRecipes has group "{g}"', f'FinalityRecipes group "{g}" not found - its lock would do nothing')
dy = rd(P + '/FinalityUnlocks/data.yml') or ''
chk(not re.search(r'(?m)^fired:\s*\n\s*- ', dy), 'nothing unlocked yet', 'some unlocks already fired in data.yml (wipe again)', 'WARN')
print('===== Bosses')
b = rd(P + '/FinalityBosses/config.yml') or ''
chk(re.search(r'(?m)^discord:\n  enabled: true', b), 'boss Discord posts on', 'boss Discord posts are OFF (test mode left on?)', 'WARN')
chk(re.search(r'(?m)^  pre-spawn:\n(?:    .*\n)*?    commands:\s*(?:\[\s*[\'"]?(?:cmi schedule WarzoneRegeneration|saferegen)|\n    - (?:cmi schedule WarzoneRegeneration|saferegen))', b), 'boss spawns regen the warzone first', 'boss pre-spawn warzone regen is off (test mode left on?)', 'WARN')
for boss in ('evil_elf', 'grave_lord'):
    mm = re.search(r'(?m)^  ' + boss + r':\n((?:    .*\n|\n)*)', b)
    sp = re.search(r'(?m)^    spawn:\n      world: (\S+)\n      x: ([-\d.]+)', mm.group(1)) if mm else None
    chk(sp and sp.group(2) not in ('0', '0.0', '0.5'), f'{boss} spawn point set ({sp.group(1)} x={sp.group(2)})' if sp else '', f'{boss} spawn point looks unset - run /fboss setspawn {boss}', 'WARN')
print('===== CMI schedules')
sc = rd(P + '/CMI/Settings/Schedules.yml') or ''
L = sc.split('\n'); en = []; regen = None
for i, l in enumerate(L):
    mm = re.match(r'^(\s*)([A-Za-z0-9_\-]+):\s*$', l)
    if not mm: continue
    ind = len(mm.group(1))
    for j in range(i + 1, min(i + 6, len(L))):
        e = re.match(r'^' + ' ' * (ind + 2) + r'Enabled:\s*(\S+)', L[j])
        if e:
            if mm.group(2) == 'WarzoneRegeneration': regen = e.group(1)
            if e.group(1) == 'true': en.append(mm.group(2))
            break
chk(regen == 'false', 'warzone regen OFF until launch', f'warzone regen is {regen}')
chk(not re.search(r'StoreSale|CastleRaid|SALE|% ?OFF|CASTLE RAID', sc), 'no store sale / castle raid schedules', 'sale or castle raid text still in CMI schedules')
r('OK', 'schedules running: ' + (', '.join(en) or 'none'))
az = P + '/ArenaRegen/arenas/warzone.datc'
azs = os.path.getsize(az) if os.path.exists(az) else 0
chk(azs > 100_000_000, f'warzone arena saved ({azs // 1_000_000} MB)', f'warzone arena save is only {azs // 1_000_000} MB - a corner click missed, redo /ar create warzone')
print('===== Server')
sp = rd(D + '/server.properties') or ''
chk(re.search(r'(?m)^white-list=true', sp), 'whitelist ON (until launch)', 'whitelist is OFF')
wl = json.loads(rd(D + '/whitelist.json') or '[]'); r('OK', f'{len(wl)} players whitelisted')
pd = len(glob.glob(D + '/world/playerdata/*.dat')); r('OK' if pd < 30 else 'WARN', f'{pd} player files in the world (staff testing is fine)')
for w in ('world_nether', 'world_the_end'):
    n = len(glob.glob(D + f'/{w}/**/r.*.mca', recursive=True)); r('OK' if n < 20 else 'WARN', f'{w}: {n} region files' + (' (fresh)' if n < 20 else ' - looks explored, was it reset?'))
print('===== Test modes / debug')
for f in glob.glob(P + '/*/config.yml'):
    s = rd(f) or ''
    for k in re.findall(r'(?m)^\s*(test-mode|testmode|debug|debug-mode):\s*true', s, re.I):
        r('WARN', f'{os.path.basename(os.path.dirname(f))}: {k} is ON')
print('===== Store plugin')
def sid(f):
    s = rd(f) or ''; m = re.search(r'(?m)^server-id:\s*["\']?([^"\'\s]+)', s); return m.group(1) if m else None
d_id, s_id = sid(P + '/FinalityStore/config.yml'), sid(SMP + '/FinalityStore/config.yml')
dj = glob.glob(P + '/FinalityStore*.jar')
if dj and d_id and d_id == s_id: r('FAIL', 'Diamond FinalityStore uses the SAME server id as SpearMace - SpearMace purchases could be delivered on Diamond!')
elif dj: r('OK', 'Diamond store plugin has its own server id')
else: r('OK', 'store plugin not on Diamond')
print('===== Moderation')
fb = rd(P + '/FinalityBans/config.yml') or ''
chk(re.search(r'helper:\s*\{[^}]*mute-max:\s*7d', fb) or re.search(r'(?m)^\s*helper:\n(?:\s+[^\n]*\n)*?\s+mute-max:\s*7d', fb), 'helpers mute up to 7d (menu only)', 'helper mute limit not 7d')
chk('custom-mute-level' in fb, 'helpers/mods use the mute menu only', 'custom-mute-level missing (run bans-156)')
print('===== Other fixes')
chk(all('Kits.yml' not in (rd(f) or '') for f in glob.glob(P + '/DeluxeMenus/gui_menus/*.yml')), 'kit guide cleaned', 'kit guide still mentions Kits.yml', 'WARN')
cm = rd(P + '/finality-classes/messages.yml') or ''
chk('locked for {season}' not in cm, 'class message says "this season"', 'class message still says the season id', 'WARN')
print('===== Errors in the latest log (our plugins + anything serious)')
lg = rd(D + '/logs/latest.log') or ''
noise = re.compile(r'minecraft:potion|RaycastedAntiESP\] \[EventListener\] Player joined before|newer version|update|Vault|economy', re.I)
errs = {}
for l in lg.split('\n'):
    if re.search(r'/(ERROR|SEVERE)\]|Exception|Could not pass event|Error occurred', l) and not noise.search(l):
        k = re.sub(r'^\[[\d:]+\] ', '', l)[:180]; errs[k] = errs.get(k, 0) + 1
if errs:
    for k, n in sorted(errs.items(), key=lambda x: -x[1])[:25]: r('WARN', f'{n}x {k}')
else: r('OK', 'no errors in latest.log')
print(f"\nSUMMARY: {res['OK']} OK, {res['WARN']} WARN, {res['FAIL']} FAIL")
PY
