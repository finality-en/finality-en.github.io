#!/usr/bin/env bash
# Finality hub tab list: branded header/footer with live server counts, LuckPerms rank prefixes, sorted by rank weight.
# Backs up TAB's files first and puts them back if anything doesn't parse. Run, then "tab reload" in the hub console.
set -e
PROPS=$(grep -l '^server-port=25582' /var/lib/pterodactyl/volumes/*/server.properties | head -1)
[ -n "$PROPS" ] || { echo "hub not found (server-port=25582)"; exit 1; }
V=$(dirname "$PROPS")
T="$V/plugins/TAB"
[ -f "$T/config.yml" ] || { echo "TAB config not found in $T - start the hub once with TAB installed"; exit 1; }
B="$T/backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$B" && cp -p "$T"/*.yml "$B"/
echo "backup: $B"

python3 - "$T" "$V" "$B" <<'PY'
import json, os, re, shutil, sys
T, V, B = sys.argv[1:4]

# ---- rank order from the synced ranks (highest weight first)
order = []
rs = f'{V}/plugins/FinalityRankSync/rank-sync.json'
if os.path.exists(rs):
    groups = json.load(open(rs, encoding='utf-8')).get('groups', {})
    order = [g for g, _ in sorted(groups.items(), key=lambda kv: -int(kv[1].get('weight', 0))) if g != 'default']
order.append('default')
print('tab order:', ', '.join(order))

HEADER = [
    "",
    "<#6EE7FF>&lFINALITY NETWORK</#4F7BFF>",
    "&7Welcome, &f%player%&7!",
    "",
    "&7Players online: &b%finalityhub_online_total%",
    "",
]
FOOTER = [
    "",
    "&6&lSpearMace SMP &8» &f%finalityhub_status_smp%",
    "&b&lDiamond SMP &8» &f%finalityhub_status_diamond%",
    "&c&lFinality FFA &8» &f%finalityhub_status_ffa%",
    "",
    "&7Store &bstore.finalitymc.org &8| &7Discord &bdiscord.gg/tmEXFTuJkz",
    "&8Ping: %ping%ms",
    "",
]
def lst(lines, ind):
    return ''.join(f'{ind}- {json.dumps(l, ensure_ascii=False)}\n' for l in lines)

cfg_path = f'{T}/config.yml'
cfg = open(cfg_path, encoding='utf-8').read()

def top_block(text, key):
    m = re.search(rf'^{re.escape(key)}:.*\n(?:(?:[ \t].*|)\n)*', text, re.M)
    return m

m = top_block(cfg, 'header-footer')
if not m: sys.exit('no header-footer section in config.yml')
if 'designs:' in m.group(0):   # TAB 5.x layout
    new = ('header-footer:\n  enabled: true\n  designs:\n    hub:\n      header:\n' + lst(HEADER, '        ')
           + '      footer:\n' + lst(FOOTER, '        '))
else:                          # older layout
    new = 'header-footer:\n  enabled: true\n  header:\n' + lst(HEADER, '  ') + '  footer:\n' + lst(FOOTER, '  ')
cfg = cfg[:m.start()] + new + cfg[m.end():]

# tab names on
m = top_block(cfg, 'tablist-name-formatting')
if m:
    blk = re.sub(r'^(  enabled:)\s*false', r'\1 true', m.group(0), count=1, flags=re.M)
    cfg = cfg[:m.start()] + blk + cfg[m.end():]

# sort by rank, then name
m = top_block(cfg, 'scoreboard-teams')
if m:
    blk = m.group(0)
    s = re.search(r'^([ \t]+)sorting-types:.*\n(?:\1[ \t]*-.*\n|\1[ \t]+.*\n)*', blk, re.M)
    sort = f'GROUPS:{",".join(order)}'
    if s:
        ind = s.group(1)
        blk = blk[:s.start()] + f'{ind}sorting-types:\n{ind}- {json.dumps(sort)}\n{ind}- "PLACEHOLDER_A_TO_Z:%player%"\n' + blk[s.end():]
        blk = re.sub(r'^(  enabled:)\s*false', r'\1 true', blk, count=1, flags=re.M)
        cfg = cfg[:m.start()] + blk + cfg[m.end():]
open(cfg_path, 'w', encoding='utf-8').write(cfg)

# everyone shows their LuckPerms rank prefix (synced from the SMP)
open(f'{T}/groups.yml', 'w', encoding='utf-8').write(
    '_DEFAULT_:\n'
    '  tabprefix: "%luckperms-prefix%"\n'
    '  tagprefix: "%luckperms-prefix%"\n'
    '  tabsuffix: "%luckperms-suffix%"\n'
    '  tagsuffix: "%luckperms-suffix%"\n')

try:
    import yaml
    for f in ('config.yml', 'groups.yml'):
        yaml.safe_load(open(f'{T}/{f}', encoding='utf-8'))
    print('yaml check: ok')
except ImportError:
    print('yaml check: skipped (no PyYAML) - TAB will report any problem on reload')
except Exception as e:
    for f in ('config.yml', 'groups.yml'): shutil.copy2(f'{B}/{f}', f'{T}/{f}')
    sys.exit(f'config did not parse, restored backup: {e}')
PY
chown -R pterodactyl:pterodactyl "$T"
echo "done - now run: tab reload   (in the hub console)"
