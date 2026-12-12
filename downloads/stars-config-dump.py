#!/usr/bin/env python3
"""Read-only: prints every setting on the Stars server that can affect players' ping / network,
   from the server configs and every plugin that touches packets. Secrets (passwords, tokens, keys) are hidden."""
import os, re, glob
V = '/var/lib/pterodactyl/volumes/5e4107df-0a30-4a91-bfa2-40db8084d318'
SECRET = re.compile(r'(pass|token|secret|key|webhook|license|uuid|url|host|address|database|user)', re.I)
NET = re.compile(r'(ping|latency|keep.?alive|transaction|pong|timeout|packet|pps|rate|limit|netty|thread|compression|tracking|range|view|simulation|chunk|send|flush|async|interval|tick|proxy|bandwidth|distance|max-|delay|queue|spoof|update)', re.I)
def show(path, title, only_net=True, max_lines=60):
    if not os.path.exists(path): return
    print(f'\n===== {title}  ({os.path.relpath(path, V)})')
    n = 0; stack = []
    for raw in open(path, errors='ignore'):
        l = raw.rstrip()
        if not l.strip() or l.lstrip().startswith('#'): continue
        ind = len(l) - len(l.lstrip()); key = l.strip().split(':')[0]
        while stack and stack[-1][0] >= ind: stack.pop()
        stack.append((ind, key))
        path_s = '.'.join(k for _, k in stack)
        if only_net and not NET.search(path_s): continue
        if SECRET.search(key) and ':' in l: l = l.split(':')[0] + ': ***'
        print('  ' + path_s + ('' if l.rstrip().endswith(':') else ' = ' + l.split(':', 1)[1].strip() if ':' in l else ' ' + l.strip())[:160])
        n += 1
        if n >= max_lines: print('  ...'); break
C = V + '/config'
show(V + '/server.properties', 'server.properties', True, 40)
show(C + '/paper-global.yml', 'Paper global', True, 80)
show(C + '/paper-world-defaults.yml', 'Paper world defaults', True, 60)
show(V + '/spigot.yml', 'Spigot', True, 50)
show(V + '/bukkit.yml', 'Bukkit', False, 40)
P = V + '/plugins'
for name, pat in [('GrimAC', 'GrimAC/config.yml'), ('TotemGuard', 'TotemGuard/config.yml'), ('ViaVersion', 'ViaVersion/config.yml'),
                  ('ViaBackwards', 'ViaBackwards/config.yml'), ('packetevents', 'packetevents/config.yml'), ('ClearLag', 'ClearLag/config.yml'),
                  ('AntiVPN', 'antivpn/config.yml'), ('AntiHealthIndicator', 'AntiHealthIndicator/config.yml'), ('voicechat', 'voicechat/voicechat-server.properties'),
                  ('TAB', 'TAB/config.yml'), ('Clumps', 'Clumps/config.yml'), ('Chunky', 'Chunky/config.yml'), ('SpellboundFFA', 'SpellboundFFA/config.yml'),
                  ('SSCore', 'SSCore/config.yml'), ('AdminPlus', 'AdminPlusPlugin/config.yml'), ('Vanish', 'Vanish/config.yml')]:
    for f in glob.glob(P + '/' + pat, recursive=False) or glob.glob(P + '/' + pat.split('/')[0] + '*/' + pat.split('/')[-1]):
        show(f, name, True, 50)
print('\n===== Chunky: running a pre-generation right now? (huge CPU / bandwidth while it runs)')
for f in glob.glob(P + '/Chunky/tasks/*'): print('  task file:', os.path.basename(f))
print('\n===== box right now')
try:
    print('  load:', open('/proc/loadavg').read().split()[:3], '| cores:', os.cpu_count())
    m = dict(l.split(':') for l in open('/proc/meminfo') if ':' in l)
    print('  memory available:', int(m['MemAvailable'].split()[0]) // 1024, 'MB of', int(m['MemTotal'].split()[0]) // 1024, 'MB')
except Exception as e: print('  ', e)
