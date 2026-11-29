#!/usr/bin/env python3
"""Copies the FFA's lunge-friendly settings to the SMP (backs up every file it changes). Restart the SMP after.
 spigot.yml         moved-too-quickly-multiplier -> 100, moved-wrongly-threshold -> 1.0   (no snap-backs after lunges)
 paper-global.yml   update-equipment-on-player-actions -> false                          (no ghost lunges when swapping)
 server.properties  network-compression-threshold -> -1                                  (Velocity already compresses)
 gale-global.yml    keepalive send-multiple -> true                                      (more accurate ping)
Leaves simulation distance, chunk saving and everything else on the SMP alone."""
import re, shutil, time
S = '/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97'; F = '/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9'
ts = time.strftime('%Y%m%d-%H%M%S')
CHANGES = [
    ('spigot.yml', r'^(\s+moved-too-quickly-multiplier:).*$', r'\1 100.0'),
    ('spigot.yml', r'^(\s+moved-wrongly-threshold:).*$', r'\1 1.0'),
    ('config/paper-global.yml', r'^(\s+update-equipment-on-player-actions:).*$', r'\1 false'),
    ('server.properties', r'^(network-compression-threshold=).*$', r'\g<1>-1'),
    ('config/gale-global.yml', r'^(  keepalive:\n    send-multiple:).*$', r'\1 true'),
]
def val(base, rel, pat):
    try: m = re.search(pat, open(f'{base}/{rel}', encoding='utf-8').read(), re.M)
    except FileNotFoundError: return 'file missing'
    return m.group(0).strip().replace('\n', ' ') if m else 'not set'
print('Before:   SMP  |  FFA')
for rel, pat, _ in CHANGES: print(f'  {rel}: {val(S, rel, pat)}  |  {val(F, rel, pat)}')
for rel in sorted({c[0] for c in CHANGES}):
    f = f'{S}/{rel}'
    try: s = open(f, encoding='utf-8').read()
    except FileNotFoundError: print(f'ℹ️  SMP has no {rel} - skipped'); continue
    o = s
    for r2, pat, rep in CHANGES:
        if r2 == rel: s = re.sub(pat, rep, s, flags=re.M)
    if s != o: shutil.copy2(f, f + '.bak-lunge-' + ts); open(f, 'w', encoding='utf-8').write(s); print(f'✅ SMP {rel} updated')
    else: print(f'ℹ️  SMP {rel} already matches')
print('After (SMP):')
for rel, pat, _ in CHANGES: print(f'  {rel}: {val(S, rel, pat)}')
print('Restart the SMP.')
