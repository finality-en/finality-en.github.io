#!/usr/bin/env bash
# Diamond: FinalityUnlocks 1.0.13 - no opening shulkers / brewing stands inside the WorldGuard "spawn" region. Then restart Diamond.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
B=/root/plugin-backup-diamond-$(date +%Y%m%d-%H%M); mkdir -p "$B"
curl -fsSLo /tmp/FinalityUnlocks-1.0.13.jar https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/spawn/FinalityUnlocks-1.0.13.jar && echo "a44d29a904d4eb1a3038b40d69c7d395587d14906e5daddad234da441dd06ad6  /tmp/FinalityUnlocks-1.0.13.jar" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityUnlocks-*.jar; do [ -e "$f" ] && mv "$f" "$B/"; done
install -m 644 -o "$U" -g "$G" /tmp/FinalityUnlocks-1.0.13.jar "$P/FinalityUnlocks-1.0.13.jar" && echo "  installed FinalityUnlocks 1.0.13"
python3 - "$P" <<'PY'
import os, re, sys, shutil
P = sys.argv[1]
wg = P + '/WorldGuard/worlds/world/regions.yml'
t = open(wg, encoding='utf-8').read()
m = re.search(r'(?m)^  spawn:\n((?:    .*\n|      .*\n)*)', t)
if not m: print('  ✖ no "spawn" region found in WorldGuard (world) - nothing changed'); sys.exit(0)
b = m.group(1)
def corner(k):
    mm = re.search(r'(?m)^    ' + k + r':\s*\{([^}]*)\}', b) or re.search(r'(?m)^    ' + k + r':\s*\n((?:      .*\n)+)', b)
    blk = mm.group(1)
    return [int(float(re.search(a + r':\s*(-?[\d.]+)', blk).group(1))) for a in ('x', 'y', 'z')]
lo, hi = corner('min'), corner('max')
uc = P + '/FinalityUnlocks/config.yml'; s = open(uc, encoding='utf-8').read()
s = re.sub(r'(?m)^spawn-blocks:\n(?:  .*\n|\n)*', '', s).rstrip('\n')
s += f'''

# No opening these inside the spawn box (copied from the WorldGuard "spawn" region). Ender chests, crates and NPCs still work.
spawn-blocks:
  enabled: true
  world: world
  min: [{lo[0]}, {lo[1]}, {lo[2]}]
  max: [{hi[0]}, {hi[1]}, {hi[2]}]
  materials: ["*SHULKER_BOX", BREWING_STAND]
  message: "&c&l✖ &cYou can't open that at spawn."
'''
shutil.copy2(uc, uc + '.bak-spawnblocks'); st = os.stat(uc); open(uc, 'w', encoding='utf-8').write(s); os.chown(uc, st.st_uid, st.st_gid)
print(f'  spawn box {lo} -> {hi}: shulkers + brewing stands blocked (ops bypass)')
# ---- read-only: LuckPerms storage, for the cosmetics reset
lp = P + '/LuckPerms/config.yml'
if os.path.exists(lp):
    t = open(lp, encoding='utf-8').read()
    for k in ('server', 'storage-method'):
        mm = re.search(r'(?m)^' + k + r':\s*(.*)$', t); print(f'  LuckPerms {k}: {mm.group(1).strip() if mm else "?"}')
    mm = re.search(r'(?m)^\s+address:\s*(.*)$', t); print('  LuckPerms database host set' if mm and mm.group(1).strip() not in ("localhost", "") else '  LuckPerms database: local')
PY
echo
echo "Done. Restart Diamond."
