#!/usr/bin/env bash
# Diamond RTP menu: /rtp opens a menu (Overworld / Nether / End). Nether + End show LOCKED with a countdown until Unlocks opens them.
# Installs FinalityUnlocks 1.0.11, the DeluxeMenus menu, and adds the Nether + End to BetterRTP. Then restart Diamond.
set -e
H=${H:?set H to the commit}
V=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906; P=$V/plugins
R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/rtp
B=/root/plugin-backup-diamond-$(date +%Y%m%d-%H%M); mkdir -p "$B"
curl -fsSLo /tmp/FinalityUnlocks-1.0.11.jar $R/FinalityUnlocks-1.0.11.jar && echo "88d7e5454996db2d8aaf39ced11252efae05be81d6d98add5c079ed9fbbc1b05  /tmp/FinalityUnlocks-1.0.11.jar" | sha256sum -c
curl -fsSLo /tmp/finality_rtp.yml $R/finality_rtp.yml && echo "3f66db78f2fce33aeefdddd7b5d7cede4935a298aefed66385d42e00b35f7ba3  /tmp/finality_rtp.yml" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityUnlocks-*.jar; do [ -e "$f" ] && mv "$f" "$B/"; done
cp "$P/BetterRTP/config.yml" "$P/DeluxeMenus/config.yml" "$P/FinalityUnlocks/config.yml" "$B/" 2>/dev/null || true
install -m 644 -o "$U" -g "$G" /tmp/FinalityUnlocks-1.0.11.jar "$P/FinalityUnlocks-1.0.11.jar" && echo "  installed FinalityUnlocks 1.0.11 (backups in $B)"
python3 - "$V" /tmp/finality_rtp.yml <<'PY'
import os, re, sys, gzip, struct, shutil
V = sys.argv[1]; MENU = sys.argv[2]; P = V + '/plugins'
def save(f, s, tag):
    if os.path.exists(f): shutil.copy2(f, f + '.bak-' + tag)
    st = os.stat(P); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
def border(world):
    try:
        b = gzip.open(f'{V}/{world}/level.dat').read()
        i = b.find(b'\x06\x00\x0aBorderSize')
        return struct.unpack('>d', b[i + 13:i + 21])[0] if i >= 0 else None
    except Exception: return None
# ---- world sizes
ow = border('world')
ow_r = int(ow / 2) if ow and ow < 1_000_000 else 5000
neth_max = max(300, ow_r // 8); neth_min = min(150, neth_max // 3)
print(f'  overworld border: {int(ow) if ow else "?"} blocks wide (radius {ow_r}) -> Nether RTP {neth_min}-{neth_max} from 0,0, End RTP on the main island')
# ---- 1) DeluxeMenus menu + register it
gm = P + '/DeluxeMenus/gui_menus/finality_rtp.yml'
shutil.copy2(MENU, gm); os.chown(gm, os.stat(P).st_uid, os.stat(P).st_gid)
dc = P + '/DeluxeMenus/config.yml'; s = open(dc, encoding='utf-8').read()
if 'finality_rtp:' not in s:
    m = re.search(r'(?m)^gui_menus:\n((?:[ \t]+.*\n|\n)*)', s)
    ins = '  finality_rtp:\n    file: finality_rtp.yml\n'
    s = s[:m.end()] + ins + s[m.end():] if m else s.rstrip('\n') + '\ngui_menus:\n' + ins
    save(dc, s, 'rtp'); print('  DeluxeMenus: finality_rtp menu added')
else: print('  DeluxeMenus: finality_rtp menu updated')
# ---- 2) BetterRTP: Nether + End sized like the overworld
bc = P + '/BetterRTP/config.yml'; s = open(bc, encoding='utf-8').read(); o = s
cw = f"""CustomWorlds:
- world_nether:
    UseWorldBorder: false
    MaxRadius: {neth_max}
    MinRadius: {neth_min}
    CenterX: 0
    CenterZ: 0
    Shape: square
    MinY: 32
    MaxY: 120
- world_the_end:
    UseWorldBorder: false
    MaxRadius: 110
    MinRadius: 25
    CenterX: 0
    CenterZ: 0
    Shape: square
    MinY: 40
    MaxY: 100
"""
m = re.search(r'(?m)^CustomWorlds:.*\n((?:[ \t-].*\n|\s*#.*\n|\n)*)', s)
s = s[:m.start()] + cw + s[m.end():] if m else s.rstrip('\n') + '\n' + cw
m = re.search(r'(?m)^WorldType:.*\n((?:[ \t-].*\n|\s*#.*\n|\n)*)', s)
if m:
    blk = m.group(0); lst = re.search(r'(?m)^\s*-\s', m.group(1)) is not None
    for w, t in (('world', 'NORMAL'), ('world_nether', 'NETHER'), ('world_the_end', 'NORMAL')):
        if re.search(r'(?m)^\s*-?\s*' + w + r':', blk): blk = re.sub(r'(?m)^(\s*-?\s*' + w + r':).*$', r'\1 ' + t, blk)
        else: blk = blk.rstrip('\n') + '\n' + (f'  - {w}: {t}' if lst else f'  {w}: {t}') + '\n'
    s = s[:m.start()] + blk + s[m.end():]
else:
    s = s.rstrip('\n') + '\nWorldType:\n  - world: NORMAL\n  - world_nether: NETHER\n  - world_the_end: NORMAL\n'
if s != o: save(bc, s, 'rtp'); print(f'  BetterRTP: Nether + End added (Nether is NETHER type, lands between Y 32-120)')
# ---- 3) Unlocks: RTP locks + /rtp opens the menu
uc = P + '/FinalityUnlocks/config.yml'; s = open(uc, encoding='utf-8').read(); o = s
if 'nether_rtp:' not in s:
    m = re.search(r'(?m)^  end:\n    type: portal\n(?:    .*\n)*', s)
    s = s[:m.end()] + '''  nether_rtp:
    type: commands
    commands: ["rtp world world_nether", "rtp world_nether", "wild world world_nether", "betterrtp world world_nether"]
    message: "&c&l✖ &cThe Nether is still locked. It opens {in}. &7See &f/unlocks&7."
  end_rtp:
    type: commands
    commands: ["rtp world world_the_end", "rtp world_the_end", "wild world world_the_end", "betterrtp world world_the_end"]
    message: "&c&l✖ &cThe End is still locked. It opens {in}. &7See &f/unlocks&7."
''' + s[m.end():]
s = re.sub(r'(?m)^(    release: \[nether)\]', r'\1, nether_rtp]', s)
s = re.sub(r'(?m)^(    release: \[end)\]', r'\1, end_rtp]', s)
if 'rtp-menu:' not in s:
    s = s.rstrip('\n') + '''

# /rtp and /wild with nothing after them open the RTP menu (DeluxeMenus). /rtpmenu does the same (for NPCs).
rtp-menu:
  open-command: "dm open finality_rtp {player}"
  commands: [rtp, wild, betterrtp, randomtp]
'''
if s != o: save(uc, s, 'rtp'); print('  Unlocks: /rtp opens the menu, Nether/End RTP locked until they open')
for k in ('nether_rtp]', 'end_rtp]'): print('   ', 'OK' if k in s else 'MISSING', k)
# ---- 4) spawn NPCs that run rtp
nf = P + '/FancyNpcs/npcs.yml'
if os.path.exists(nf):
    t = open(nf, encoding='utf-8').read(); name = None
    for line in t.split('\n'):
        mm = re.match(r'^\s+name:\s*(\S+)', line)
        if mm: name = mm.group(1)
        if re.search(r'value:\s*[\'"]?/?(rtp|wild|betterrtp)\b', line, re.I): print(f'  NPC "{name}" runs: {line.strip()}')
PY
echo
echo "Done. Restart Diamond."
