#!/usr/bin/env bash
# Writes two CMI holograms into the hub's plugins/CMI/Saves/Holograms.yml:
#   finality_welcome  - above the hub spawn
#   finality_parkour  - parkour top 10, next to the parkour start (or beside spawn if parkour isn't set yet)
# Run with the HUB STOPPED (CMI rewrites the file when it shuts down). Re-running replaces just these two.
set -e
PROPS=$(grep -l '^server-port=25582' /var/lib/pterodactyl/volumes/*/server.properties | head -1)
[ -n "$PROPS" ] || { echo "hub not found"; exit 1; }
V=$(dirname "$PROPS"); P="$V/plugins"
mkdir -p "$P/CMI/Saves"
F=$(ls "$P/CMI/Saves/" 2>/dev/null | grep -i '^holograms\.yml$' | head -1); F="$P/CMI/Saves/${F:-Holograms.yml}"
[ -f "$F" ] && cp -p "$F" "$F.bak-$(date +%Y%m%d-%H%M%S)"
touch "$F"

python3 - "$P/FinalityHub/config.yml" "$F" <<'PY'
import re, sys
cfg_path, holo_path = sys.argv[1:3]
cfg = open(cfg_path, encoding='utf-8').read()

def loc(key):
    # Bukkit-saved location block:  key:\n  ==: org.bukkit.Location\n  world: hub\n  x: ...
    m = re.search(rf'^(\s*){key}:\s*\n((?:\1[ ]+.*\n)+)', cfg, re.M)
    if not m: return None
    body = m.group(2)
    g = lambda k: re.search(rf'^\s*{k}:\s*(\S+)', body, re.M)
    w, x, y, z = (g(k) for k in ('world', 'x', 'y', 'z'))
    if not all((w, x, y, z)): return None
    return w.group(1).strip("'\""), float(x.group(1)), float(y.group(1)), float(z.group(1))

spawn = loc('spawn')
if not spawn: sys.exit('No hub spawn set yet: stand on spawn in game and run /hub setspawn, then run this again.')
parkour = None
m = re.search(r'^parkour:\s*\n((?:[ ]+.*\n)+)', cfg, re.M)
if m:
    sub = re.search(r'^(\s*)start:\s*\n((?:\1[ ]+.*\n)+)', m.group(1), re.M)
    if sub:
        b = sub.group(2); g = lambda k: re.search(rf'^\s*{k}:\s*(\S+)', b, re.M)
        if all(g(k) for k in ('world', 'x', 'y', 'z')):
            parkour = (g('world').group(1).strip("'\""), float(g('x').group(1)), float(g('y').group(1)), float(g('z').group(1)))

w, x, y, z = spawn
welcome_at = (w, x, y + 3.6, z)
if parkour: pw, px, py, pz = parkour; parkour_at = (pw, px + 3, py + 3.5, pz)
else: parkour_at = (w, x + 6, y + 3.6, z)

def q(s): return "'" + s.replace("'", "''") + "'"
def block(name, at, lines):
    out = [f'{name}:', f"  Loc: {at[0]};{at[1]:.2f};{at[2]:.2f};{at[3]:.2f}",
           '  Interval: 1.0', '  Range: 100', '  RangeExtra: 110', '  Spacing: 0.27', '  SpacingIcon: 0.5', '  Lines:']
    out += [f'  - {q(l)}' for l in lines]
    return '\n'.join(out) + '\n'

welcome = block('finality_welcome', welcome_at, [
    '{#6EE7FF>}&lFINALITY NETWORK{#4F7BFF<}',
    '&7Welcome, &f%player_name%&7!',
    '&b%finalityhub_online_total% &7players online',
    ' ',
    '&6SpearMace SMP &8» &7%finalityhub_status_smp%',
    '&bDiamond SMP &8» &7%finalityhub_status_diamond%',
    '&cFinality FFA &8» &7%finalityhub_status_ffa%',
    ' ',
    '&7Walk up to an &fNPC &7or use the &bcompass &7to play',
    '&7Ranks and cosmetics: &bstore.finalitymc.org',
])
rows = ['{#55FF55>}&lPARKOUR LEADERBOARD{#00AA00<}', '&7Endless jumps - how far can you get?', ' ']
medal = {1: '&6', 2: '&7', 3: '{#CD7F32}'}
for n in range(1, 11):
    rows.append(f"{medal.get(n, '&8')}#{n} &f%finalityhub_parkour_top_{n}_name% &8- &a%finalityhub_parkour_top_{n}_score%")
rows += [' ', '&7Your best: &b%finalityhub_parkour_best%', '&eUse the feather to play']
parkour_block = block('finality_parkour', parkour_at, rows)

text = open(holo_path, encoding='utf-8').read()
for name in ('finality_welcome', 'finality_parkour'):   # replace earlier copies of ours only
    text = re.sub(rf'^{name}:\n(?:[ ]+.*\n|\n)*', '', text, flags=re.M)
if text and not text.endswith('\n'): text += '\n'
open(holo_path, 'w', encoding='utf-8').write(text + welcome + parkour_block)
print(f'welcome  -> {welcome_at[0]} {welcome_at[1]:.1f} {welcome_at[2]:.1f} {welcome_at[3]:.1f}')
print(f'parkour  -> {parkour_at[0]} {parkour_at[1]:.1f} {parkour_at[2]:.1f} {parkour_at[3]:.1f}' + ('' if parkour else '  (beside spawn - parkour start not set yet)'))
try:
    import yaml; yaml.safe_load(open(holo_path, encoding='utf-8')); print('yaml check: ok')
except ImportError: pass
PY
chown pterodactyl:pterodactyl "$F"
echo "done: $F - start the hub"
