#!/usr/bin/env bash
# Hub fixes: CMI kits off, WorldEdit compass wand off, plugin check, and the LuckPerms commands that stop
# Emerald/Obsidian prefixes making the player's name bold (paste those into the SpearMace console).
set -e
PROPS=$(grep -l '^server-port=25582' /var/lib/pterodactyl/volumes/*/server.properties | head -1)
[ -n "$PROPS" ] || { echo "hub not found"; exit 1; }
V=$(dirname "$PROPS"); P="$V/plugins"; TS=$(date +%Y%m%d-%H%M%S)

echo "== CMI kits (hub only)"
found=0
while IFS= read -r f; do
  found=1
  cp -p "$f" "$f.bak-$TS" && printf '{}\n' > "$f"
  echo "  emptied $(basename "$f") (backup: $(basename "$f").bak-$TS)"
done < <(find "$P/CMI" -maxdepth 3 -iname 'kits*.yml' ! -name '*.bak-*' 2>/dev/null)
[ "$found" = 1 ] || echo "  no CMI kit file found"
grep -rniE 'kit' "$P/CMI/config.yml" 2>/dev/null | grep -iE 'join|first|new' | head -5 | sed 's/^/  check: /' || true

echo "== WorldEdit compass (left-click teleport) off"
for f in "$P"/FastAsyncWorldEdit/worldedit-config.yml "$P"/WorldEdit/config.yml; do
  [ -f "$f" ] || continue
  if grep -q 'item: minecraft:compass' "$f"; then
    cp -p "$f" "$f.bak-$TS" && sed -i 's/item: minecraft:compass/item: minecraft:structure_void/' "$f"
    echo "  $(basename "$(dirname "$f")"): navigation wand moved off the compass"
  else echo "  $(basename "$(dirname "$f")"): already off"; fi
done

echo "== Fancy plugins"
ls "$P" | grep -iE '^fancy(npcs|holograms).*\.jar$' | sed 's/^/  installed: /' || echo "  NOT INSTALLED - tell Claude"

chown -R pterodactyl:pterodactyl "$P/CMI" "$P/FastAsyncWorldEdit" 2>/dev/null || true

echo
echo "== Paste these into the SPEARMACE console (fixes bold names after the Emerald/Obsidian prefix on every server):"
python3 - "$P/FinalityRankSync/rank-sync.json" <<'PY'
import json, re, sys
groups = json.load(open(sys.argv[1], encoding='utf-8')).get('groups', {})
col = re.compile(r'(&#[0-9A-Fa-f]{6}|&x(?:&[0-9A-Fa-f]){6}|&[0-9A-Fa-f])')
out = 0
for g in ('emerald', 'obsidian'):
    for w, text in groups.get(g, {}).get('prefixes', []):
        if text.endswith('&r') or re.search(r'&r(&#[0-9A-Fa-f]{6}|&[0-9a-fA-F])?\s*$', text): continue
        last = col.findall(text)
        new = text + '&r' + (last[-1] if last else '')
        q = lambda s: '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'
        print(f'lp group {g} meta removeprefix {w}')
        print(f'lp group {g} meta addprefix {w} {q(new)}')
        out += 1
if not out: print('(nothing to change - those prefixes are already fine, or the groups were not found)')
PY
