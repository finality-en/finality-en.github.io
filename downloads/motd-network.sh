#!/usr/bin/env bash
# Network MOTDs for MiniMOTD on Velocity: main.conf (finalitymc.org) and extra-configs/ffa.conf (finalityffa.net).
# Keeps each file's icon, backs both up, then: run "minimotd reload" in the proxy console.
set -e
D=/var/lib/pterodactyl/volumes/eab5802e-8119-4151-82d7-209c8df36f09/plugins/minimotd-velocity
python3 - "$D" <<'PY'
import re, sys, shutil, time
d = sys.argv[1]; ts = time.strftime('%Y%m%d-%H%M%S')
MOTDS = {
    'main.conf': (
        '         <aqua><bold>❄</bold></aqua> <gradient:#FFFFFF:#6EE7FF:#4F7BFF><bold>FINALITY NETWORK</bold></gradient> <aqua><bold>❄</bold></aqua>  <gray>1.21.11</gray>',
        '     <yellow><bold>★</bold></yellow> <gradient:#6EE7FF:#2F6BFF><bold>DIAMOND SMP</bold></gradient> <dark_gray>·</dark_gray> <yellow><bold>SAT 19 DEC</bold></yellow> <dark_gray>·</dark_gray> <gray>1PM UK</gray> <yellow><bold>★</bold></yellow>',
    ),
    'extra-configs/ffa.conf': (
        '              <red><bold>⚔</bold></red> <gradient:#FF8A8A:#FF3B3B:#B30000><bold>FINALITY FFA</bold></gradient> <red><bold>⚔</bold></red>  <gray>1.21.11</gray>',
        '     <yellow><bold>★</bold></yellow> <gradient:#6EE7FF:#2F6BFF><bold>DIAMOND SMP</bold></gradient> <dark_gray>·</dark_gray> <yellow><bold>SAT 19 DEC</bold></yellow> <dark_gray>·</dark_gray> <gray>1PM UK</gray> <yellow><bold>★</bold></yellow>',
    ),
}
def block_span(s):
    m = re.search(r'(?m)^motds\s*=\s*\[', s)
    if not m: return None
    i = m.end(); depth = 1
    while i < len(s) and depth:
        if s[i] == '[': depth += 1
        elif s[i] == ']': depth -= 1
        i += 1
    return m.start(), i
for name, (l1, l2) in MOTDS.items():
    f = f'{d}/{name}'
    try: s = open(f, encoding='utf-8').read()
    except FileNotFoundError: print('skip (missing):', name); continue
    span = block_span(s)
    if not span: print('skip (no motds block):', name); continue
    old = s[span[0]:span[1]]
    icon = re.search(r'icon\s*=\s*"?([^"\n]+?)"?\s*$', old, re.M)
    icon_line = f'        icon="{icon.group(1).strip()}"\n' if icon else ''
    q = lambda t: '"' + t.replace('\\', '\\\\').replace('"', '\\"') + '"'
    new = 'motds=[\n    {\n' + icon_line + f'        line1={q(l1)}\n        line2={q(l2)}\n' + '    }\n]'
    shutil.copy(f, f + '.bak-' + ts)
    open(f, 'w', encoding='utf-8').write(s[:span[0]] + new + s[span[1]:])
    print('updated:', name, '(icon kept: ' + (icon.group(1).strip() if icon else 'none') + ')')
PY
chown -R pterodactyl:pterodactyl "$D"
echo "now run in the proxy console: minimotd reload"
