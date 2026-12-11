#!/bin/bash
# Hub extras, run with the hub STOPPED:
#   1. every PlaceholderAPI expansion + its config from the SpearMace SMP
#   2. CMI + CMILib and CMI's settings/translations from the SpearMace SMP (not its player data, homes, holograms)
#   3. ajParkour (latest build for 1.21.11), downloaded from Modrinth and checked against Modrinth's SHA-512
set -u
S=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins
HUB=/var/lib/pterodactyl/volumes/273057c1-36c0-4367-9a19-cbb3c3d42bb3; H=$HUB/plugins
[ -d "$H" ] || { echo "Hub plugins folder not found"; exit 1; }
if docker ps --format '{{.Names}}' | grep -qx "$(basename $HUB)"; then echo "Stop the hub in the panel first."; exit 1; fi

echo "== PlaceholderAPI"
mkdir -p "$H/PlaceholderAPI/expansions"
cp -p "$S"/PlaceholderAPI/expansions/*.jar "$H/PlaceholderAPI/expansions/" 2>/dev/null
[ -f "$S/PlaceholderAPI/config.yml" ] && cp -p "$S/PlaceholderAPI/config.yml" "$H/PlaceholderAPI/"
echo "  $(ls "$H/PlaceholderAPI/expansions" | wc -l) expansions: $(ls "$H/PlaceholderAPI/expansions" | sed 's/^Expansion-//; s/\.jar$//' | tr '\n' ' ')"

echo "== CMI"
n=0; for j in "$S"/CMI*.jar; do [ -f "$j" ] && cp -p "$j" "$H/" && n=$((n+1)) && echo "  + $(basename "$j")"; done
[ $n -gt 0 ] || echo "  !! no CMI jars found on SpearMace"
if [ -d "$S/CMI" ]; then
  (cd "$S" && tar cf - --exclude='CMI/Saves' --exclude='CMI/*.db' --exclude='CMI/*.db-*' --exclude='CMI/*.sqlite*' \
     --exclude='CMI/backups' --exclude='CMI/Backups' --exclude='CMI/logs' --exclude='CMI/Logs' CMI) | (cd "$H" && tar xf -)
  echo "  + CMI settings and translations (no player data, homes or holograms)"
fi

echo "== ajParkour"
cd /tmp && python3 - "$H" <<'PY' || echo "  !! ajParkour download failed (nothing installed)"
import hashlib, json, os, sys, urllib.request, urllib.parse
dest = sys.argv[1]
q = urllib.parse.urlencode({'game_versions': '["1.21.11"]', 'loaders': '["paper","spigot","bukkit"]'})
req = urllib.request.Request(f'https://api.modrinth.com/v2/project/ajparkour/version?{q}', headers={'User-Agent': 'finality-hub-setup'})
vers = json.load(urllib.request.urlopen(req, timeout=30))
vers = [v for v in vers if v.get('version_type') == 'release'] or vers
if not vers: sys.exit('  no ajParkour build for 1.21.11 on Modrinth')
v = vers[0]; f = next((x for x in v['files'] if x.get('primary')), v['files'][0])
data = urllib.request.urlopen(urllib.request.Request(f['url'], headers={'User-Agent': 'finality-hub-setup'}), timeout=60).read()
if hashlib.sha512(data).hexdigest() != f['hashes']['sha512']: sys.exit('  SHA-512 mismatch: not installed')
for old in os.listdir(dest):
    if old.lower().startswith('ajparkour') and old.endswith('.jar'): os.remove(os.path.join(dest, old))
open(os.path.join(dest, f['filename']), 'wb').write(data)
print(f"  + {f['filename']} (version {v['version_number']}, SHA-512 matches Modrinth)")
PY

chown -R "$(stat -c %u:%g "$HUB")" "$H"
echo; echo "DONE. Start the hub, then in its console: papi ecloud download Bungee  and  papi reload"
