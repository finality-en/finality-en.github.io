#!/bin/bash
# Adds the hub to Velocity.
#   bash velocity-add-hub.sh <hub-port>             -> hub reachable with /server hub only; players still land where they do now
#   bash velocity-add-hub.sh <hub-port> --default   -> also make the hub where players land (try + finalitymc.org)
# Always starts from the original velocity.toml (backed up on the first run) and checks the result is valid.
set -u
PORT=${1:-}; [[ "$PORT" =~ ^[0-9]{4,5}$ ]] || { echo "usage: bash velocity-add-hub.sh <hub-port> [--default]"; exit 1; }
DEFAULT=0; [ "${2:-}" = "--default" ] && DEFAULT=1
T=/var/lib/pterodactyl/volumes/eab5802e-8119-4151-82d7-209c8df36f09/velocity.toml
[ -f "$T" ] || { echo "velocity.toml not found at $T"; exit 1; }
ORIG=$(ls "$T".bak-hub-* 2>/dev/null | sort | head -1)
if [ -n "$ORIG" ]; then cp -p "$ORIG" "$T"; echo "Started again from the original ($(basename "$ORIG"))"; else cp -p "$T" "$T.bak-hub-$(date +%s)"; fi
python3 - "$T" "$PORT" "$DEFAULT" <<'PY'
import re, sys
path, port, make_default = sys.argv[1], sys.argv[2], sys.argv[3] == '1'
raw = open(path, encoding='utf-8').read().split('\n')
# join arrays that span several lines (try = [ ... ]) into one line, so they can be edited safely
lines = []; buf = None
for l in raw:
    if buf is not None:
        buf += ' ' + l.strip()
        if ']' in l: lines.append(buf); buf = None
        continue
    if re.match(r'\s*("[^"]+"|[A-Za-z0-9_-]+)\s*=\s*\[', l) and ']' not in l.split('#')[0]:
        buf = l.rstrip(); continue
    lines.append(l)
if buf is not None: sys.exit('velocity.toml has an unclosed [ list; nothing changed.')
sec = None; servers = {}; host = None
for l in lines:
    m = re.match(r'\s*\[([^\]]+)\]\s*$', l)
    if m: sec = m.group(1).strip(); continue
    if sec == 'servers':
        m = re.match(r'\s*"?([A-Za-z0-9_-]+)"?\s*=\s*"([^"]+):(\d+)"', l)
        if m: servers[m.group(1)] = 1; host = host or m.group(2)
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
    if make_default and sec == 'servers' and re.match(r'\s*try\s*=', l):
        names = [n for n in re.findall(r'"([^"]+)"', l) if n != 'hub']
        l = 'try = [' + ', '.join(f'"{n}"' for n in ['hub'] + names) + ']'
        print('  try ->', l)
    if make_default and sec == 'forced-hosts':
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
print('  players now land on the hub' if make_default else '  players still land where they do now (hub only via /server hub)')
PY
# check the result is valid TOML before Velocity ever reads it; if not, put the original back
if python3 -c 'import tomllib' 2>/dev/null; then
  if python3 -c "import tomllib,sys; tomllib.load(open(sys.argv[1],'rb'))" "$T"; then echo "  velocity.toml checked: valid"
  else B=$(ls "$T".bak-hub-* | sort | head -1); cp -p "$B" "$T"; echo "!! The edited file wasn't valid, so the original was put back. Nothing changed."; exit 1; fi
fi
echo "Backup saved next to velocity.toml. Now run in the proxy console: velocity reload"
