#!/bin/bash
# READ-ONLY. Lists where each server's plugins post to Discord (channel IDs + whether a webhook is set).
# Never prints bot tokens, webhook links or player accounts.
V=${VOLS:-/var/lib/pterodactyl/volumes} python3 - <<'PY'
import os, re
V = os.environ['V']; S = {'Diamond':'71ff3aec-d103-4466-a9cd-58c06500b906','Hub':'273057c1-36c0-4367-9a19-cbb3c3d42bb3'}
ID = re.compile(r'(?<![\w/.-])(\d{17,20})(?![\w/.-])'); HOOK = re.compile(r'discord(?:app)?\.com/api/webhooks/')
for name, sid in S.items():
    root = os.path.join(V, sid, 'plugins'); print(f'===== {name}')
    if not os.path.isdir(root): print('  not found'); continue
    jar = [j for j in os.listdir(root) if j.lower().startswith('discordsrv') and j.endswith('.jar')]; print('  DiscordSRV:', ', '.join(jar) or 'NOT INSTALLED')
    for d, ds, fs in os.walk(root):
        ds[:] = sorted(x for x in ds if x.lower() not in ('data','userdata','players','playerdata','logs','cache','coreprotect','multiverse-inventories','playervaults','messages') and 'backup' not in x.lower())
        for f in sorted(fs):
            low = f.lower(); p = os.path.join(d, f)
            if not low.endswith(('.yml','.yaml','.sk')) or 'account' in low or os.path.getsize(p) > 3_000_000: continue
            try: L = open(p, encoding='utf-8', errors='replace').read().split('\n')
            except OSError: continue
            T = '\n'.join(L).lower(); out = []
            if 'discord' not in T and 'webhook' not in T: continue
            for i, l in enumerate(L, 1):
                s = l.strip()
                if not s or s.startswith('#') or 'token' in s.lower(): continue
                key = re.split(r'[:=]', s, maxsplit=1)[0].strip('-" \'')[:40]
                if HOOK.search(s): out.append(f'    line {i}  {key}: webhook set')
                elif ID.search(s): out.append(f'    line {i}  {key}: ' + ', '.join(re.findall(r'"?([\w-]+)"?\s*:\s*"?(?=\d{17,20})', s)[:6]) + ' -> ' + ', '.join(ID.findall(s)[:6]))
            if out: print('  ' + os.path.relpath(p, root)); print('\n'.join(out[:25]))
PY
