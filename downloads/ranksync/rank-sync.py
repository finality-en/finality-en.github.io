#!/usr/bin/env python3
"""Exports the SMP's rank looks + rank holders (never permissions) for FinalityRankSync on the FFA, Diamond SMP, the hub and any other server that has the plugin.
Runs from cron every 2 minutes. Reads a COPY of the SMP's LuckPerms H2 (works while the SMP runs)."""
import csv, glob, json, os, re, shutil, subprocess, sys, tempfile
SMP = '/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97'
FFA = '/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9'
DIAMOND = '/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906'
HUB = '/var/lib/pterodactyl/volumes/HUB_VOLUME'
TARGETS = {'FFA': f'{FFA}/plugins/FinalityRankSync/rank-sync.json', 'Diamond': f'{DIAMOND}/plugins/FinalityRankSync/rank-sync.json'}
# any other server with FinalityRankSync installed (the hub, future servers) is synced too
NAMES = {FFA: 'FFA', DIAMOND: 'Diamond', HUB: 'Hub'}
for d in sorted(glob.glob('/var/lib/pterodactyl/volumes/*/plugins/FinalityRankSync')):
    vol = d.rsplit('/plugins/', 1)[0]
    if vol != SMP and f'{d}/rank-sync.json' not in TARGETS.values():
        TARGETS[NAMES.get(vol, os.path.basename(vol)[:8])] = f'{d}/rank-sync.json'
quiet = '-q' in sys.argv

def log(*a):
    if not quiet: print(*a)

lp = f'{SMP}/plugins/LuckPerms'
jar = (glob.glob(f'{lp}/libs/h2*.jar') or [None])[0]
image = subprocess.run(['docker', 'inspect', '-f', '{{.Config.Image}}', os.path.basename(SMP)], capture_output=True, text=True).stdout.strip()
if not jar or not image or not os.path.exists(f'{lp}/luckperms-h2-v2.mv.db'):
    sys.exit('rank-sync: no LuckPerms H2 / java image found')
TARGETS = {k: v for k, v in TARGETS.items() if os.path.isdir(os.path.dirname(v))}

# ---- two-way: rank changes made by hand on other servers (their outbox.log) go to the SMP's inbox/
SMP_INBOX = f'{SMP}/plugins/FinalityRankSync/inbox'
if os.path.isdir(os.path.dirname(SMP_INBOX)):
    import time
    os.makedirs(SMP_INBOX, exist_ok=True)
    st = os.stat(os.path.dirname(SMP_INBOX)); os.chown(SMP_INBOX, st.st_uid, st.st_gid)
    for name, out in TARGETS.items():
        box = os.path.join(os.path.dirname(out), 'outbox.log')
        if not os.path.exists(box) or os.path.getsize(box) == 0: continue
        work = box + '.sending'
        os.replace(box, work)                       # the server starts a fresh outbox.log
        lines = []
        for line in open(work, encoding='utf-8'):
            try:
                o = json.loads(line); o['server'] = name; lines.append(json.dumps(o))
            except Exception: pass
        if lines:
            dest = os.path.join(SMP_INBOX, f'{int(time.time()*1000)}-{re.sub(r"[^A-Za-z0-9]", "", name)}.json')
            open(dest + '.tmp', 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
            os.chown(dest + '.tmp', st.st_uid, st.st_gid); os.replace(dest + '.tmp', dest)
            log(f'rank-sync: {len(lines)} rank change(s) from {name} -> SMP')
        os.remove(work)
elif any(os.path.exists(os.path.join(os.path.dirname(v), 'outbox.log')) for v in TARGETS.values()):
    log('rank-sync: rank changes are waiting on other servers, but FinalityRankSync is not installed on the SMP to receive them')
if not TARGETS:
    sys.exit('rank-sync: FinalityRankSync not installed on any server yet')

t = tempfile.mkdtemp(prefix='ranksync-')
try:
    for f in glob.glob(f'{lp}/luckperms-h2-v2*'): shutil.copy2(f, t)
    shutil.copy2(jar, f'{t}/h2.jar'); os.chmod(t, 0o777)
    # SELECT * - "value" is a reserved word in newer H2, so filter in Python instead
    G = "SELECT * FROM luckperms_group_permissions WHERE permission LIKE 'prefix.%' OR permission LIKE 'suffix.%' OR permission LIKE 'weight.%' OR permission LIKE 'displayname.%'"
    N = "SELECT * FROM luckperms_groups"
    U = "SELECT * FROM luckperms_user_permissions WHERE permission LIKE 'group.%'"
    sql = ';'.join(f"CALL CSVWRITE('/lp/{n}.csv', '{q.replace(chr(39), chr(39)*2)}')" for n, q in (('g', G), ('n', N), ('u', U)))
    r = subprocess.run(['docker', 'run', '--rm', '-u', '0', '--entrypoint', 'java', '-v', f'{t}:/lp', image, '-cp', '/lp/h2.jar',
                        'org.h2.tools.Shell', '-url', 'jdbc:h2:file:/lp/luckperms-h2-v2;IFEXISTS=TRUE', '-user', '', '-password', '', '-sql', sql],
                       capture_output=True, text=True, timeout=120)
    if r.returncode != 0 or not os.path.exists(f'{t}/u.csv'):
        sys.exit('rank-sync: H2 query failed: ' + (r.stderr or r.stdout).strip()[:300])
    def rows(n, filt=True):
        out = []
        for r in csv.DictReader(open(f'{t}/{n}.csv', encoding='utf-8')):
            r = {k.upper(): v for k, v in r.items()}
            if filt and (str(r.get('VALUE', 'TRUE')).upper() not in ('TRUE', '1') or
                         r.get('SERVER', 'global') != 'global' or r.get('WORLD', 'global') != 'global' or
                         r.get('CONTEXTS', '{}') not in ('', '{}', None)): continue
            out.append(r)
        return out
    groups = {row['NAME'].lower(): {} for row in rows('n', False)}
    unesc = lambda s: s.replace('\\.', '.').replace('\\\\', '\\')
    for row in rows('g'):
        g, p = row['NAME'].lower(), row['PERMISSION']
        look = groups.setdefault(g, {})
        kind, _, rest = p.partition('.')
        if kind in ('prefix', 'suffix'):
            w, _, text = rest.partition('.')
            try: look.setdefault(kind + 'es', []).append([int(w), unesc(text)])
            except ValueError: pass
        elif kind == 'weight':
            try: look['weight'] = int(rest)
            except ValueError: pass
        elif kind == 'displayname':
            look['displayname'] = unesc(rest)
    for look in groups.values():
        for k in ('prefixes', 'suffixes'):
            if k in look: look[k].sort()
    users = {}
    for row in rows('u'):
        g = row['PERMISSION'][6:].lower()
        if g == 'default' or g not in groups: continue
        exp = int(row['EXPIRY'] or 0)
        u = users.setdefault(row['UUID'].lower(), {})
        u[g] = 0 if (exp == 0 or u.get(g) == 0) else max(exp, u.get(g, 0))
    # names of ranked players (from the SMP's usercache) so leaderboards can show ranks by name
    names = {}
    try:
        for e in json.load(open(f'{SMP}/usercache.json', encoding='utf-8')):
            u = str(e.get('uuid', '')).lower()
            if u in users and e.get('name'): names[u] = e['name']
    except Exception: pass
    data = json.dumps({'groups': groups, 'users': dict(sorted(users.items())), 'names': dict(sorted(names.items()))}, indent=1, sort_keys=True, ensure_ascii=False)
    for name, OUT in TARGETS.items():
        old = open(OUT, encoding='utf-8').read() if os.path.exists(OUT) else ''
        if data != old:
            tmp = OUT + '.tmp'; open(tmp, 'w', encoding='utf-8').write(data)
            st = os.stat(os.path.dirname(OUT)); os.chown(tmp, st.st_uid, st.st_gid); os.replace(tmp, OUT)
            log(f'✅ rank-sync: {len(groups)} ranks, {len(users)} ranked players -> {name} (changed)')
        else:
            log(f'✅ rank-sync: {len(groups)} ranks, {len(users)} ranked players -> {name} (no change)')

    # ---- constant checker: ranks given/removed by hand on another server (any method, even the web editor).
    # Compares each server's real LuckPerms data with the SMP and with what the sync itself applied there.
    # A difference must show up on two runs in a row (2+ minutes apart) before it's sent to the SMP.
    import time
    PENDING = '/usr/local/lib/finality/ranksync-pending.json'
    try: pending = json.load(open(PENDING))
    except Exception: pending = {}
    seen = {}
    synced = set(groups) - {'default'}
    now = int(time.time())
    for name, OUT in TARGETS.items():
        vol = OUT.rsplit('/plugins/', 1)[0]
        tlp = f'{vol}/plugins/LuckPerms'
        if not os.path.exists(f'{tlp}/luckperms-h2-v2.mv.db'): continue
        tt = tempfile.mkdtemp(prefix='ranksync-t-')
        try:
            for f in glob.glob(f'{tlp}/luckperms-h2-v2*'): shutil.copy2(f, tt)
            shutil.copy2((glob.glob(f'{tlp}/libs/h2*.jar') or [jar])[0], f'{tt}/h2.jar'); os.chmod(tt, 0o777)
            q = U.replace(chr(39), chr(39) * 2)
            r = subprocess.run(['docker', 'run', '--rm', '-u', '0', '--entrypoint', 'java', '-v', f'{tt}:/lp', image, '-cp', '/lp/h2.jar',
                                'org.h2.tools.Shell', '-url', 'jdbc:h2:file:/lp/luckperms-h2-v2;IFEXISTS=TRUE', '-user', '', '-password', '',
                                '-sql', f"CALL CSVWRITE('/lp/u.csv', '{q}')"], capture_output=True, text=True, timeout=120)
            if r.returncode != 0 or not os.path.exists(f'{tt}/u.csv'):
                log(f'rank-sync: could not read {name} LuckPerms'); continue
            tusers = {}
            for row in csv.DictReader(open(f'{tt}/u.csv', encoding='utf-8')):
                row = {k.upper(): v for k, v in row.items()}
                if (str(row.get('VALUE', 'TRUE')).upper() not in ('TRUE', '1') or row.get('SERVER', 'global') != 'global'
                        or row.get('WORLD', 'global') != 'global' or row.get('CONTEXTS', '{}') not in ('', '{}', None)): continue
                g = row['PERMISSION'][6:].lower()
                if g not in synced: continue
                exp = int(row['EXPIRY'] or 0)
                if exp and exp <= now: continue
                tusers.setdefault(row['UUID'].lower(), {})[g] = exp
        finally:
            shutil.rmtree(tt, ignore_errors=True)
        try: applied = json.load(open(os.path.join(os.path.dirname(OUT), 'applied.json'))).get('users', {})
        except Exception: applied = {}
        changes = []
        for u, gs in tusers.items():               # given by hand here: not on the SMP, not put there by the sync
            for g, exp in gs.items():
                if g not in users.get(u, {}) and g not in applied.get(u, {}):
                    changes.append((u, 'addtemp' if exp else 'add', g, f'{exp - now}s' if exp else ''))
        removals = [(u, 'removetemp' if e else 'remove', g, '') for u, gs in applied.items() for g, e in gs.items()
                    if g in users.get(u, {}) and g not in tusers.get(u, {})]   # removed by hand here
        if len(removals) > 5:
            log(f'rank-sync: {name} is missing {len(removals)} synced ranks at once - not copying removals (check that server)'); removals = []
        changes += removals
        out = []
        for c in changes:
            key = f'{name}|' + '|'.join(c[:3])
            seen[key] = 1
            if key in pending: out.append(c)       # seen last run too: it's real
        if out:
            os.makedirs(SMP_INBOX, exist_ok=True)
            st = os.stat(os.path.dirname(SMP_INBOX))
            dest = os.path.join(SMP_INBOX, f'{int(time.time()*1000)}-check-{re.sub(r"[^A-Za-z0-9]", "", name)}.json')
            open(dest + '.tmp', 'w', encoding='utf-8').write(''.join(json.dumps({'who': u, 'action': a, 'group': g, 'extra': x, 'server': name, 'by': 'checker'}) + '\n' for u, a, g, x in out))
            os.chown(dest + '.tmp', st.st_uid, st.st_gid); os.replace(dest + '.tmp', dest)
            log(f'rank-sync: checker found {len(out)} hand-made rank change(s) on {name} -> SMP')
    json.dump(seen, open(PENDING, 'w'))
finally:
    shutil.rmtree(t, ignore_errors=True)
