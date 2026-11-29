#!/usr/bin/env python3
"""FFA PvP responsiveness tune-up. Backs up every file it changes (*.bak-tune-<time>). Restart the FFA after.
 spigot.yml        moved-too-quickly-multiplier 10 -> 100, moved-wrongly-threshold 0.0625 -> 1.0
                   (stops the server snapping players back after lunges / wind charges / pearls = 'ghosting')
 server.properties network-compression-threshold 256 -> -1 (Velocity already compresses for players; saves a hop of work)
                   sync-chunk-writes true -> false (no lag spikes when chunks save)
                   simulation-distance 10 -> 6 (small arenas; less ticking, same view distance)
 gale-global.yml   keepalive send-multiple -> true (more accurate ping, fewer false timeouts)"""
import re, shutil, time
V = '/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9'; ts = time.strftime('%Y%m%d-%H%M%S')
def edit(rel, subs):
    f = V + '/' + rel
    try: s = open(f, encoding='utf-8').read()
    except FileNotFoundError: print(f'ℹ️  {rel}: not found'); return
    o = s
    for pat, rep, label in subs:
        s2, n = re.subn(pat, rep, s, flags=re.M)
        print(('✅ ' if n else '⚠️  not found: ') + f'{rel}: {label}'); s = s2
    if s != o: shutil.copy2(f, f + '.bak-tune-' + ts); open(f, 'w', encoding='utf-8').write(s)
edit('spigot.yml', [(r'^(\s+moved-too-quickly-multiplier:).*$', r'\1 100.0', 'moved-too-quickly-multiplier 100'),
                    (r'^(\s+moved-wrongly-threshold:).*$', r'\1 1.0', 'moved-wrongly-threshold 1.0')])
edit('server.properties', [(r'^network-compression-threshold=.*$', 'network-compression-threshold=-1', 'network-compression-threshold -1'),
                           (r'^sync-chunk-writes=.*$', 'sync-chunk-writes=false', 'sync-chunk-writes false'),
                           (r'^simulation-distance=.*$', 'simulation-distance=6', 'simulation-distance 6')])
edit('config/gale-global.yml', [(r'^(  keepalive:\n    send-multiple:) false$', r'\1 true', 'keepalive send-multiple true')])
try:
    log = open(V + '/logs/latest.log', encoding='utf-8', errors='ignore').read()
    print(f"ℹ️  'moved too quickly' in today's log: {log.count('moved too quickly')}x, 'moved wrongly': {log.count('moved wrongly')}x")
except FileNotFoundError: pass
print('Restart the FFA.')
