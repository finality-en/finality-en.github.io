#!/usr/bin/env bash
# Diamond SMP launch Fri 1 Jan 2027 18:00 UK: Finality Unlocks timeline with one unlock a day, Nether 2 hours after launch
# (locator bar on in the Nether for its first hour), whitelist on until launch, old unlock progress cleared.
#   bash season-launch.sh          preview, changes nothing
#   GO=1 bash season-launch.sh     applies (Diamond STOPPED), with a backup and an undo script
set -uo pipefail
SID=71ff3aec-d103-4466-a9cd-58c06500b906; export SID V="${VOLS:-/var/lib/pterodactyl/volumes}/$SID" GO="${GO:-0}" BK="${BK:-/root}"
[ -f "$V/plugins/FinalityUnlocks/config.yml" ] || { echo "❌ Finality Unlocks not found."; exit 1; }
PS=$(docker ps --no-trunc --format '{{.Names}}' 2>/dev/null) || { [ "$GO" = 1 ] && { echo "❌ Can't ask docker what is running. Nothing was changed."; exit 1; }; PS=""; }
if [ "$GO" = 1 ] && grep -q "$SID" <<<"$PS"; then echo "❌ Stop Diamond in the panel first. Nothing was changed."; exit 1; fi
python3 - <<'PY'
import datetime as D, glob, os, re, shutil, sys, time
from zoneinfo import ZoneInfo
import yaml
V, GO, BK, SID = os.environ['V'], os.environ['GO'] == '1', os.environ['BK'], os.environ['SID']; P = V + '/plugins/'
def die(m): print('❌ ' + m + ' Nothing was changed.'); sys.exit(1)
UK = ZoneInfo('Europe/London'); L = D.datetime(2027, 1, 1, 18, 0, tzinfo=UK)
WHEN = [('launch', '+0m'), ('kits', '+90m'), ('nether', '+2h'), ('grave_lord', '+1d1h'), ('glacier', '+2d1h'), ('class_upgrades', '+3d1h'), ('astral', '+4d1h'), ('mega_koth', '+4d23h'), ('the_end', '+6d1h')]
def at(o):
    m = re.fullmatch(r'\+(?:(\d+)d)?(?:(\d+)h)?(?:(\d+)m)?', o); return L + D.timedelta(days=int(m[1] or 0), hours=int(m[2] or 0), minutes=int(m[3] or 0))
new = {}
def rd(f): return open(f, encoding='utf-8').read()
# ---- Unlocks
U = P + 'FinalityUnlocks/config.yml'; s = o = rd(U)
try: y0 = yaml.safe_load(s)
except Exception: die("The Unlocks config can't be read.")
extra = set(y0['unlocks']) ^ {k for k, _ in WHEN}
if extra: die('The Unlocks timeline has different entries than expected: ' + ', '.join(sorted(extra)) + '.')
s = re.sub(r'(?m)^launch:.*$', 'launch: "2027-01-01 18:00"', s, count=1)
s = re.sub(r'(?m)^launch-reset:.*$', 'launch-reset: true', s, count=1) if re.search(r'(?m)^launch-reset:', s) else s.replace('launch: "2027-01-01 18:00"', 'launch: "2027-01-01 18:00"\nlaunch-reset: true', 1)
u0 = s.index('\nunlocks:'); m = re.search(r'\n[a-z_]+:', s[u0 + 9:]); u1 = u0 + 9 + m.start() if m else len(s); u = s[u0:u1]
def part(k):
    m = re.search(r'(?m)^  ' + k + r':[^\n]*\n(?:(?:    [^\n]*|\s*)\n)*', u + '\n'); return m
def edit(k, f):
    global u
    m = part(k); t = m[0]; n = f(t); u = (u + '\n')[:m.start()] + n + (u + '\n')[m.end():]; u = u[:-1] if u.endswith('\n\n') else u
def commands(t, c):
    if re.search(r'(?m)^    commands:', t): return re.sub(r'(?m)^    commands:[^\n]*\n(?:      ?-[^\n]*\n)*', lambda _: f'    commands: {c}\n', t, count=1)
    return re.sub(r'(?m)^(    at:[^\n]*\n)', lambda m: m[1] + f'    commands: {c}\n', t, count=1)
for k, off in WHEN: edit(k, lambda t: re.sub(r'(?m)^    at:.*$', f'    at: "{off}"          # {at(off):%a %d %b, %H:%M} UK', t, count=1))
if 'whitelist off' not in (y0['unlocks']['launch'].get('commands') or []): edit('launch', lambda t: commands(t, '["whitelist off"]'))
edit('nether', lambda t: commands(t, '["netherlocator start"]'))
edit('nether', lambda t: re.sub(r'(?m)^    lore:.*$', '    lore: ["&7Light your portals. The &flocator bar &7is on", "&7in the Nether for the first hour."]', t, count=1))
edit('mega_koth', lambda t: re.sub(r'(?m)^    lore:.*$', '    lore: ["&7One hill, one hour, even better rewards."]', t, count=1))
s = s[:u0] + u.rstrip('\n') + '\n' + s[u1:]
y = yaml.safe_load(s); a, b = y['unlocks'], y0['unlocks']
if list(a) != list(b) or any(a[k]['at'] != v for k, v in WHEN) or a['nether']['commands'] != ['netherlocator start'] or 'whitelist off' not in a['launch']['commands']: die('The timeline did not come out right.')
for k in b:
    if {x: v for x, v in b[k].items() if x not in ('at', 'lore', 'commands')} != {x: v for x, v in a[k].items() if x not in ('at', 'lore', 'commands')}: die(f'{k} did not come out right.')
if {k: v for k, v in y.items() if k not in ('unlocks', 'launch', 'launch-reset')} != {k: v for k, v in y0.items() if k not in ('unlocks', 'launch', 'launch-reset')}: die('Something else in the Unlocks config changed.')
if s != o: new[U] = s
warn = []
if 'WarzoneRegeneration' not in str(a['launch'].get('config-set')): warn.append('Warzone regen is NOT switched on by the launch entry')
if a['mega_koth'].get('commands') is None or 'axkoth start mega' not in a['mega_koth']['commands'] or not os.path.isfile(P + 'AxKoth/koths/mega.yml'): warn.append('Mega KOTH is not set up')
# ---- boss message: the Grave Lord starts on day 2 now
F = P + 'FinalityBosses/config.yml'; f = rd(F); fb = yaml.safe_load(f); gl = at('+1d1h')
if (fb.get('discord') or {}).get('board-start') != f'{gl:%Y-%m-%dT%H:%M}':
    n = re.sub(r'(?m)^  board-start:.*$', f"  board-start: '{gl:%Y-%m-%dT%H:%M}'", f, count=1) if re.search(r'(?m)^  board-start:', f) else re.sub(r'(?m)^(discord:[^\n]*\n)', lambda m: m[1] + f"  board-start: '{gl:%Y-%m-%dT%H:%M}'\n", f, count=1)
    q = yaml.safe_load(n); q['discord'].pop('board-start', None); fb.get('discord', {}).pop('board-start', None)
    if q != fb: die('The boss config did not come out right.')
    new[F] = n
# ---- Nether locator bar
if not os.path.isdir(P + 'Skript/scripts'): die('Skript was not found.')
new[P + 'Skript/scripts/nether-locator.sk'] = '''# Nether locator bar: ON for the first hour after the Nether opens, then OFF by itself (also after a restart).
# Finality Unlocks runs "netherlocator start". By hand (console or op): netherlocator start | stop
command /netherlocator [<text>]:
    permission: finalityunlocks.admin
    trigger:
        if arg-1 is "start":
            set {netherlocator::until} to 1 hour from now
            execute console command "minecraft:execute in minecraft:the_nether run minecraft:gamerule locator_bar true"
            broadcast "&c&lNETHER RUSH &8» &fThe &clocator bar &fis on in the Nether for &c1 hour&f. Everyone can see everyone!"
        else if arg-1 is "stop":
            delete {netherlocator::until}
            execute console command "minecraft:execute in minecraft:the_nether run minecraft:gamerule locator_bar false"
            send "Nether locator bar is off." to sender
        else:
            send "Use: netherlocator start | stop" to sender

every 10 seconds:
    {netherlocator::until} is set
    {netherlocator::until} is less than now
    delete {netherlocator::until}
    execute console command "minecraft:execute in minecraft:the_nether run minecraft:gamerule locator_bar false"
    broadcast "&c&lNETHER RUSH &8» &fThe locator bar in the Nether is now &coff&f. You're on your own!"
'''
if os.path.isfile(P + 'Skript/scripts/nether-locator.sk') and rd(P + 'Skript/scripts/nether-locator.sk') == new[P + 'Skript/scripts/nether-locator.sk']: del new[P + 'Skript/scripts/nether-locator.sk']
# ---- whitelist on until launch
S = V + '/server.properties'; t = rd(S); n = re.sub(r'(?m)^white-list=.*$', 'white-list=true', t); n = n if re.search(r'(?m)^white-list=', n) else n.rstrip('\n') + '\nwhite-list=true\n'
wl = 'on already' if n == t else 'switched ON'
if n != t: new[S] = n
data = P + 'FinalityUnlocks/data.yml'
print('=== DIAMOND LAUNCH SETUP ' + ('APPLY' if GO else 'PREVIEW')); print(f'\n🗓  Timeline (UK time)')
names = dict(launch='Launch: whitelist off, warzone regen on', kits='Kits', nether='The Nether, locator bar on until 21:00', grave_lord='Grave Lord (first fight 20:00)', glacier='Glacier gear', class_upgrades='Class upgrades', astral='Astral gear', mega_koth='Mega KOTH', the_end='The End')
for k, v in WHEN: print(f'  {at(v):%a %d %b %H:%M}  {names[k]}')
print(f'\n  Whitelist until launch: {wl}\n  Old unlock progress, fund and firsts: ' + ('cleared' if os.path.isfile(data) else 'already clear'))
print('  Unlocks posts to Discord channel: ' + (str((y.get('discord') or {}).get('channel-id') or '') or 'none') + (' (webhook also set)' if (y.get('discord') or {}).get('webhook') else ''))
print('  Files that change: ' + (', '.join(os.path.relpath(x, V) for x in new) or 'none'))
for w in warn: print('  ⚠ ' + w)
if not GO: print('\nPREVIEW ONLY - nothing was changed.'); sys.exit()
B = f'{BK}/season-launch-backup-{time.strftime("%Y%m%d-%H%M%S")}'; os.mkdir(B, 0o700); undo = []
for x in list(new) + [data]:
    r = os.path.relpath(x, V)
    if os.path.isfile(x): os.makedirs(os.path.dirname(f'{B}/{r}'), exist_ok=True); shutil.copy2(x, f'{B}/{r}'); st = os.stat(x); os.chown(f'{B}/{r}', st.st_uid, st.st_gid); undo.append(f"cp -p '{B}/{r}' '{x}'")
    elif x != data: undo.append(f"rm -f '{x}'")
open(B + '/undo.sh', 'w').write(f'''#!/usr/bin/env bash
PS=$(docker ps --no-trunc --format '{{{{.Names}}}}') || {{ echo "Can't ask docker. Nothing was changed."; exit 1; }}
grep -q {SID} <<<"$PS" && {{ echo "Stop Diamond first. Nothing was changed."; exit 1; }}
''' + ' &&\n'.join(undo) + ' && echo "✅ Undone. Start Diamond."\n')
for x, tx in new.items():
    st = os.stat(x if os.path.exists(x) else os.path.dirname(x)); open(x + '.tmp', 'w', encoding='utf-8').write(tx); os.chown(x + '.tmp', st.st_uid, st.st_gid); os.chmod(x + '.tmp', st.st_mode & 0o666); os.replace(x + '.tmp', x)
if os.path.isfile(data): os.remove(data)
print(f'\n✅ Done. Undo (Diamond stopped): bash {B}/undo.sh\n➡ Start Diamond, then type in its console: unlocks admin status')
PY
