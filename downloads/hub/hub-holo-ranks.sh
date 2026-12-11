#!/usr/bin/env bash
# Hub holograms: ranks next to names on the parkour leaderboard, and a top-supporters hologram.
# Keeps every existing hologram, location and setting; only swaps the parkour name placeholders and
# adds finality_donors (copying finality_parkour's settings) if it isn't there yet. Run with the HUB STOPPED.
set -e
PROPS=$(grep -l '^server-port=25582' /var/lib/pterodactyl/volumes/*/server.properties | head -1)
[ -n "$PROPS" ] || { echo "hub not found"; exit 1; }
V=$(dirname "$PROPS")
F=$(ls "$V/plugins/CMI/Saves/" 2>/dev/null | grep -i '^holograms\.yml$' | head -1)
[ -n "$F" ] || { echo "no CMI Holograms.yml found"; exit 1; }
F="$V/plugins/CMI/Saves/$F"
cp -p "$F" "$F.bak-$(date +%Y%m%d-%H%M%S)"

python3 - "$F" <<'PY'
import re, sys
path = sys.argv[1]
text = open(path, encoding='utf-8').read()

# 1) parkour leaderboard: name -> rank + name
n = len(re.findall(r'%finalityhub_parkour_top_(\d+)_name%', text))
text = re.sub(r'&f%finalityhub_parkour_top_(\d+)_name%', r'%finalityhub_parkour_top_\1_display%', text)
text = re.sub(r'%finalityhub_parkour_top_(\d+)_name%', r'%finalityhub_parkour_top_\1_display%', text)
print(f'parkour: {n} name line(s) now show ranks')

# 2) top supporters hologram (only if missing)
if re.search(r'^finality_donors:', text, re.M):
    print('donors: already there, left as it is')
else:
    m = re.search(r'^finality_parkour:\n((?:[ ]+.*\n)+)', text, re.M)
    if not m: sys.exit('finality_parkour not found - nothing to copy settings from')
    body = m.group(1)
    head = body.split('  Lines:\n')[0]                     # Loc + Text + Settings, exactly as you set them
    w = re.search(r'^finality_welcome:\n  Loc: ([^;\n]+);([-\d.]+);([-\d.]+);([-\d.]+)', text, re.M)
    p = re.search(r'  Loc: ([^;\n]+);([-\d.]+);([-\d.]+);([-\d.]+)', head)
    if w and p:   # mirror the parkour board on the other side of the welcome hologram
        wx, wy, wz = map(float, w.groups()[1:]); px, py, pz = map(float, p.groups()[1:])
        head = head.replace(p.group(0), f'  Loc: {p.group(1)};{2*wx-px:.2f};{py:.2f};{2*wz-pz:.2f}')
    lines = ['{#FFD84D>}&lTOP SUPPORTERS{#FFAA00<}', '&7This month - thank you!', ' ']
    medal = {1: '&6', 2: '&7', 3: '{#CD7F32}'}
    for i in range(1, 11):
        lines.append(f"{medal.get(i, '&8')}#{i} %finalityhub_donor_top_{i}_display%")
    lines += [' ', '&7Support the server: &bstore.finalitymc.org', '&eType &f/store &eto open it']
    q = lambda s: "'" + s.replace("'", "''") + "'"
    block = 'finality_donors:\n' + head + '  Lines:\n' + ''.join(f'  - {q(l)}\n' for l in lines)
    if not text.endswith('\n'): text += '\n'
    text += block
    print('donors: added (move it in game with /cmi hologram if you want it elsewhere)')
open(path, 'w', encoding='utf-8').write(text)
try:
    import yaml; yaml.safe_load(open(path, encoding='utf-8')); print('yaml check: ok')
except ImportError: pass
PY
chown pterodactyl:pterodactyl "$F"
echo "done - start the hub"
