#!/bin/bash
# Swaps the old Discord invite for discord.gg/finalitymc in every config on Diamond, SpearMace, FFA, Hub and Velocity.
# Preview by default; GO=1 applies. Backs up every file it changes and prints an undo command.
V=${VOLS:-/var/lib/pterodactyl/volumes} GO=${GO:-0} BK=${BK:-/root} python3 - <<'PY'
import os, sys, shutil, time, zipfile
V, GO, OLD, NEW = os.environ['V'], os.environ['GO'] == '1', b'tmEXFTuJkz', b'finalitymc'
S = {'Diamond':'71ff3aec-d103-4466-a9cd-58c06500b906','SpearMace':'9b618852-57d9-4326-b2ae-506798142a97','FFA':'7bf900c2-aa97-4fcf-a0a3-78d93c283de9','Hub':'273057c1-36c0-4367-9a19-cbb3c3d42bb3','Velocity':'eab5802e-8119-4151-82d7-209c8df36f09'}
TXT = ('.yml','.yaml','.json','.json5','.toml','.txt','.conf','.properties','.sk','.md','.lang','.cfg','.ini','.hocon','.html')
SKIP = {'logs','cache','libraries','versions','region','entities','poi','playerdata','stats','advancements','backups','.paper-remapped','old-jars','dumps','crash-reports'}
B = os.path.join(os.environ['BK'], 'discord-link-backup-' + time.strftime('%Y%m%d-%H%M%S')); tot = 0; jars = []; dbs = []
for name, sid in S.items():
    root = os.path.join(V, sid); hits = []
    if not os.path.isdir(root): print(f'{name}: folder not found, skipped'); continue
    for d, ds, fs in os.walk(root):
        ds[:] = [x for x in ds if x not in SKIP and 'backup' not in x.lower() and not os.path.islink(os.path.join(d, x))]
        for f in fs:
            p = os.path.join(d, f); low = f.lower()
            if os.path.islink(p) or '.bak' in low: continue
            try:
                if low.endswith('.jar') and os.path.basename(d) == 'plugins':
                    with zipfile.ZipFile(p) as z:
                        if any(OLD in z.read(i) for i in z.infolist() if i.file_size < 3_000_000 and i.filename.endswith(('.yml', '.class', '.json', '.txt')) and ('inality' in low)): jars.append(f'{name}: {f}')
                    continue
                if low.endswith(('.db', '.sqlite')) and os.path.getsize(p) < 200_000_000:
                    if OLD in open(p, 'rb').read(): dbs.append(f'{name}: {os.path.relpath(p, root)}')
                    continue
                if not low.endswith(TXT) or os.path.getsize(p) > 20_000_000: continue
                b = open(p, 'rb').read()
            except Exception as e: print(f'  ! could not read {os.path.relpath(p, root)}: {type(e).__name__}'); continue
            n = b.count(OLD)
            if not n: continue
            rel = os.path.relpath(p, root); hits.append((rel, n)); tot += n
            if GO:
                q = os.path.join(B, sid, rel); os.makedirs(os.path.dirname(q), exist_ok=True); os.chmod(B, 0o700); shutil.copy2(p, q); st = os.stat(p); os.chown(q, st.st_uid, st.st_gid)
                t = p + '.fl-tmp'; open(t, 'wb').write(b.replace(OLD, NEW)); shutil.copystat(p, t); os.chown(t, st.st_uid, st.st_gid); os.replace(t, p)
    print(f'{name}: {sum(n for _, n in hits)} links in {len(hits)} files'); [print(f'   {n} x {r}') for r, n in hits]
if jars: print('\nInside plugin jars (paste this to Claude, config files usually override these):'); [print('   ' + j) for j in jars]
if dbs: print('\nInside databases (not changed, mostly old chat or logs):'); [print('   ' + j) for j in dbs]
print(f'\n✅ Changed {tot} links. Restart each server that had some.\nBackup: {B}\nUndo (servers stopped): cp -a {B}/. {V}/' if GO and tot else '\nNothing to change.' if not tot else f'\nPREVIEW ONLY - {tot} links would change. Run again with GO=1.')
PY
