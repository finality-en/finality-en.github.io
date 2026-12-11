#!/bin/bash
# Adds the hub to Velocity and makes it where players land.
# Usage: bash velocity-add-hub.sh <hub-port>      (shows the change and backs up velocity.toml first)
set -u
PORT=${1:-}; [[ "$PORT" =~ ^[0-9]{4,5}$ ]] || { echo "usage: bash velocity-add-hub.sh <hub-port>"; exit 1; }
T=/var/lib/pterodactyl/volumes/eab5802e-8119-4151-82d7-209c8df36f09/velocity.toml
[ -f "$T" ] || { echo "velocity.toml not found at $T"; exit 1; }
cp -p "$T" "$T.bak-hub-$(date +%s)"
python3 - "$T" "$PORT" <<'PY'
import re, sys
path, port = sys.argv[1], sys.argv[2]
lines = open(path, encoding='utf-8').read().split('\n')
sec = None; servers = {}; host = None
for i, l in enumerate(lines):
    m = re.match(r'\s*\[([^\]]+)\]\s*$', l)
    if m: sec = m.group(1).strip(); continue
    if sec == 'servers':
        m = re.match(r'\s*"?([A-Za-z0-9_-]+)"?\s*=\s*"([^"]+):(\d+)"', l)
        if m: servers[m.group(1)] = i; host = host or m.group(2)
print('Current servers:', ', '.join(servers) or 'none found')
if not host: sys.exit('Could not read the [servers] section; nothing changed.')
out = []; sec = None; added = False
for l in lines:
    m = re.match(r'\s*\[([^\]]+)\]\s*$', l)
    if m:
        sec = m.group(1).strip(); out.append(l)
        if sec == 'servers' and 'hub' not in servers:
            out.append(f'hub = "{host}:{port}"'); added = True
        continue
    if sec == 'servers' and re.match(r'\s*"?hub"?\s*=', l):
        l = f'hub = "{host}:{port}"'
    if sec == 'servers' and re.match(r'\s*try\s*=', l):
        names = [n for n in re.findall(r'"([^"]+)"', l) if n != 'hub']
        l = 'try = [' + ', '.join(f'"{n}"' for n in ['hub'] + names) + ']'
        print('  try ->', l)
    if sec == 'forced-hosts':
        m = re.match(r'\s*"([^"]+)"\s*=\s*\[(.*)\]', l)
        if m and m.group(1).lower() in ('finalitymc.org', 'play.finalitymc.org', 'mc.finalitymc.org'):
            names = [n for n in re.findall(r'"([^"]+)"', m.group(2)) if n != 'hub']
            l = f'"{m.group(1)}" = [' + ', '.join(f'"{n}"' for n in ['hub'] + names) + ']'
            print('  forced host ->', l)
    if re.match(r'\s*bungee-plugin-message-channel\s*=', l):
        l = 'bungee-plugin-message-channel = true'  # lets hub NPCs send players to a server
    out.append(l)
open(path, 'w', encoding='utf-8').write('\n'.join(out))
print(f'  hub = "{host}:{port}"', '(added)' if added else '(updated)')
PY
echo "Backup saved next to velocity.toml. Restart the proxy at a quiet time (it disconnects everyone briefly)."
