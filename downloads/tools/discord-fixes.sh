#!/usr/bin/env bash
# Diamond Discord fixes: KOTH post, no KOTH before launch, boss chat lines -> in-game-chat, cheating bans -> bans channel, /discord link -> /link.
# Preview by default. GO=1 applies (Diamond stopped).
set -uo pipefail
ID=71ff3aec-d103-4466-a9cd-58c06500b906; export P="${VOLS:-/var/lib/pterodactyl/volumes}/$ID/plugins" GO="${GO:-0}"; export B="${BK:-/root}/discord-fixes-backup-$(date +%Y%m%d-%H%M%S)"
PS=$(docker ps --no-trunc --format '{{.Names}}' 2>/dev/null) || { [ "$GO" = 1 ] && { echo "❌ Can't ask docker what is running. Nothing was changed."; exit 1; }; PS=""; }
if grep -q "$ID" <<<"$PS"; then [ "$GO" = 1 ] && { echo "❌ Stop Diamond first. Nothing was changed."; exit 1; }; echo "  Stop Diamond before applying."; fi
python3 - <<'PY'
import os, re, sys, copy, shutil, yaml
P, GO, B = os.environ['P'], os.environ['GO'] == '1', os.environ['B']
GAME, BANS = '1586787848726642818', '1586787831743779079'
def stop(m): print('❌ ' + m + ' Nothing was changed.'); sys.exit(1)
out = {}
def do(rel, edit, change):
    f = os.path.join(P, rel)
    try: t = open(f, encoding='utf-8', newline='').read(); y = yaml.safe_load(t)
    except Exception: stop(f"{rel} is missing or can't be read.")
    if '\r\n' in t: stop(rel + ' has Windows line endings.')
    want = copy.deepcopy(y); change(want); n = edit(t)
    if yaml.safe_load(n) != want: stop(rel + ': safety check failed.')
    if n == t: print(f'  {rel}: already right'); return
    out[f] = n; print(f'  {rel}: will change' if not GO else f'  {rel}: changed')
def one(pat, rep):
    def e(t):
        n, c = re.subn(pat, rep, t, flags=re.M)
        if c != 1: stop(f'Expected one match, found {c}.')
        return n
    return e
def q(s): return "'" + s.replace("'", "''") + "'"
# rewards come from the live KOTH voucher, so the post always matches what winners get
try: lore = yaml.safe_load(open(P + '/FinalityChallenges/config.yml', encoding='utf-8'))['vouchers']['koth_rewards']['lore']
except Exception: stop("The KOTH reward voucher can't be read.")
clean = lambda s: re.sub(r'&(?:#[0-9A-Fa-f]{6}|[0-9A-Fa-fk-orK-OR])', '', s)
rew = [x.strip() for l in lore if '•' in l for x in re.split(r'\s\+\s|,\s(?=\d)', clean(l).split('•', 1)[1])]
if len(rew) < 5: stop('The KOTH reward list looks wrong.')
rew = [re.sub(r'^(\d+)x ', r'\1× ', x) for x in rew]
WHEN = 'Every day at 18:30 and 21:00 UK (19:30 and 22:00 CET)'
def link(o):
    if isinstance(o, dict): return {k: link(v) for k, v in o.items()}
    if isinstance(o, list): return [link(v) for v in o]
    return o.replace('/discord link', '/link') if isinstance(o, str) else o
def pvp(t):
    t = one(r'^(  schedule-text: ).*$', lambda m: m[1] + q(WHEN))(t)
    t = one(r'^  rewards:\n(?:  +- .*\n)+', lambda m: '  rewards:\n' + ''.join('  - ' + q(r) + '\n' for r in rew))(t)
    return t.replace('/discord link', '/link')
def pvpc(y): y['koth']['schedule-text'] = WHEN; y['koth']['rewards'] = rew; z = link(y); y.clear(); y.update(z)
do('FinalityPvP/config.yml', pvp, pvpc)
def tec(y): z = link(y); y.clear(); y.update(z)
do('TeamEvents/config.yml', lambda t: t.replace('/discord link', '/link'), tec)
# every month except December: starts by itself on 1 January
def axc(y):
    if y['koth']['times'] not in (['30 18 * * *', '0 21 * * *'], ['30 18 * 1-11 *', '0 21 * 1-11 *']): stop('The KOTH times are not 18:30 and 21:00.')
    y['koth']['times'] = ['30 18 * 1-11 *', '0 21 * 1-11 *']
do('AxKoth/schedulers.yml', lambda t: t.replace('30 18 * * *', '30 18 * 1-11 *').replace('0 21 * * *', '0 21 * 1-11 *'), axc)
def bc(y): y['discord']['chat-channel'] = GAME
do('FinalityBosses/config.yml', one(r"""^(  chat-channel: *)['"]?\d+['"]?""", lambda m: m[1] + q(GAME)), bc)
def ba(y): y['discord']['channel-id'] = BANS
do('FinalityBans/config.yml', one(r"""^(  channel-id: *)['"]?\d*['"]?""", lambda m: m[1] + q(BANS)), ba)
print('  KOTH rewards on the post: ' + ', '.join(rew))
if not GO: print('PREVIEW ONLY - nothing was changed. Run it again with GO=1 in front to apply.'); sys.exit()
if not out: print('✅ Nothing to do.'); sys.exit()
for f in out:
    d = os.path.join(B, os.path.relpath(f, P)); os.makedirs(os.path.dirname(d), exist_ok=True); shutil.copy2(f, d)
for f, n in out.items():
    s = os.stat(f); x = f + '.fl-tmp'; open(x, 'w', encoding='utf-8', newline='').write(n); shutil.copymode(f, x); os.chown(x, s.st_uid, s.st_gid); os.replace(x, f)
print('✅ ALL DONE. Start Diamond.'); print(f'Undo (Diamond stopped): cp -r --no-preserve=ownership {B}/. {P}/')
PY
