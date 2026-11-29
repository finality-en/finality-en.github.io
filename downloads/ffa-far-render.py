#!/usr/bin/env python3
"""FFA: see players from as far as the client allows. Player tracking range -> 512 blocks (spigot.yml, every world),
server view-distance -> 32 chunks (server.properties; simulation-distance untouched so mobs/redstone stay cheap).
Backs up both files. Restart the FFA after."""
import re, shutil, time
V = '/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9'; ts = time.strftime('%Y%m%d-%H%M%S')
f = V + '/spigot.yml'; s = open(f, encoding='utf-8').read(); shutil.copy2(f, f + '.bak-' + ts)
s, n = re.subn(r'(?m)^(\s+players:\s*)\d+\s*$', r'\g<1>512', s)
if n == 0:   # no players line yet: add it under default
    s = re.sub(r'(?m)^(\s+)entity-tracking-range:\s*\n', lambda m: m.group(0) + m.group(1) + '  players: 512\n', s, count=1)
open(f, 'w', encoding='utf-8').write(s)
print('✅ spigot.yml player tracking range:', re.findall(r'(?m)^\s+players:\s*\d+', s))
p = V + '/server.properties'; t = open(p, encoding='utf-8').read(); shutil.copy2(p, p + '.bak-' + ts)
t = re.sub(r'(?m)^view-distance=.*$', 'view-distance=32', t) if re.search(r'(?m)^view-distance=', t) else t + 'view-distance=32\n'
open(p, 'w', encoding='utf-8').write(t)
print('✅ server.properties:', re.search(r'(?m)^view-distance=.*$', t).group(0), '|', (re.search(r'(?m)^simulation-distance=.*$', t) or [''])[0])
for c in ('/config/paper-world-defaults.yml', '/leaf_config/leaf-global.yml', '/config/leaf-global.yml', '/purpur.yml'):
    try:
        x = open(V + c, encoding='utf-8').read()
        for m in re.finditer(r'(?m)^.*(tracking|view-distance|track-range|player-max).*$', x): print(f'   note {c}: {m.group(0).strip()}')
    except FileNotFoundError: pass
print('Restart the FFA.')
