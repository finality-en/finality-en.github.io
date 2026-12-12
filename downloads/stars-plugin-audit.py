#!/usr/bin/env python3
"""Read-only audit of every plugin on the Stars server for things that can make players' ping jump:
   packet interception (keep-alive / ping / transaction packets), heavy Skript timers, TAB ping spoofing,
   anticheat transaction settings, and recent time-outs. Changes nothing."""
import os, re, glob, zipfile, collections
V = '/var/lib/pterodactyl/volumes/5e4107df-0a30-4a91-bfa2-40db8084d318'
P = V + '/plugins'
PKT = re.compile(rb'(KeepAlive|KEEP_ALIVE|WrapperPlayClientPong|WrapperPlayServerPing|PacketPlayInKeepAlive|ClientboundKeepAlive|ServerboundKeepAlive|Transaction|PING|setPing|getPing)')
print('== 1. plugins that hook into network packets (can delay / add packets per player)')
rows = []
for j in sorted(glob.glob(P + '/*.jar')):
    name = os.path.basename(j)
    try:
        z = zipfile.ZipFile(j)
        meta = b''
        for m in ('plugin.yml', 'paper-plugin.yml'):
            if m in z.namelist(): meta = z.read(m); break
        deps = re.findall(rb'(packetevents|ProtocolLib|PacketEvents)', meta, re.I)
        hits = collections.Counter()
        for n in z.namelist():
            if not n.endswith('.class'): continue
            if n.startswith(('com/github/retrooper/', 'io/github/retrooper/', 'net/kyori/', 'org/bstats/')): continue  # bundled libraries
            for h in PKT.findall(z.read(n)): hits[h.decode()] += 1
        ka = sum(v for k, v in hits.items() if 'eep' in k or 'EEP' in k)
        tr = hits.get('Transaction', 0) + hits.get('WrapperPlayClientPong', 0) + hits.get('WrapperPlayServerPing', 0)
        sp = hits.get('setPing', 0)
        if deps or ka or tr or sp:
            rows.append((name, ', '.join(sorted({d.decode() for d in deps})) or '-', ka, tr, sp))
    except Exception as e:
        rows.append((name, f'(unreadable: {e})', 0, 0, 0))
print(f"  {'plugin':48} {'packet lib':14} keepalive  ping/transaction  setPing")
for r in rows: print(f'  {r[0][:48]:48} {r[1][:14]:14} {r[2]:>9}  {r[3]:>16}  {r[4]:>7}')
print('  (keepalive / setPing > 0 = the plugin touches the packets the tablist ping is measured from)')
print('\n== 2. Skript scripts running often (every tick / every second, loops over all players)')
for s in glob.glob(P + '/Skript/scripts/**/*.sk', recursive=True):
    if '/-' in s or os.path.basename(s).startswith('-'): continue
    t = open(s, errors='ignore').read()
    hot = re.findall(r'^\s*every (?:1 tick|tick|\d+ ticks?|1 second|0\.\d+ seconds?|second)', t, re.M | re.I)
    loops = len(re.findall(r'loop all players|loop players', t, re.I))
    if hot or loops > 3: print(f"  {os.path.relpath(s, P)}: timers {hot[:4]} | player loops: {loops}")
print('\n== 3. TAB ping settings')
for f in glob.glob(P + '/TAB/*.yml'):
    for i, l in enumerate(open(f, errors='ignore')):
        if re.search(r'ping-spoof|ping|latency', l, re.I) and not l.strip().startswith('#'):
            print(f'  {os.path.basename(f)}:{i+1}: {l.rstrip()[:120]}')
print('\n== 4. anticheat (Grim / TotemGuard) transaction & ping settings')
for f in glob.glob(P + '/GrimAC/*.yml') + glob.glob(P + '/TotemGuard/*.yml'):
    for i, l in enumerate(open(f, errors='ignore')):
        if re.search(r'transaction|ping|keepalive|pong|max-ping|timeout', l, re.I) and not l.strip().startswith('#'):
            print(f'  {os.path.relpath(f, P)}:{i+1}: {l.rstrip()[:120]}')
print('\n== 5. today: time-outs / keep-alive kicks / lag')
L = V + '/logs/latest.log'
if os.path.exists(L):
    t = open(L, errors='ignore').read().split('\n')
    c = collections.Counter()
    for l in t:
        if 'lost connection' in l:
            r = l.split('lost connection:', 1)[1].strip()[:50]; c[r] += 1
    for r, n in c.most_common(8): print(f'  {n:4}  {r}')
    print('  lag warnings (Can\'t keep up):', sum("Can't keep up" in l for l in t))
