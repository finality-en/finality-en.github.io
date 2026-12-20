#!/usr/bin/env bash
# Network voting: every vote is credited on BOTH SpearMace and Diamond.
#
# Before: the 3 vote sites send votes to SpearMace's Votifier (port 8192), so Diamond never got any.
# After:  NuVotifier runs on Velocity on the SAME port 8192 with SpearMace's SAME keys/tokens (nothing changes
#         on the vote sites), and forwards each vote to smp + diamond over plugin messaging. If nobody is on a
#         server at that moment the vote waits in Velocity's file cache and is delivered when someone joins.
#         SpearMace/Diamond stop listening themselves (port -1) and only take votes forwarded by Velocity.
#         Players can't fake votes: Velocity drops any client message on the vote channel.
#
# PANEL STEP (do this too): move the 8192 allocation from Finality SMP to Velocity
#   Admin > Servers > Finality SMP > Build Configuration > remove the :8192 additional allocation > Update
#   Admin > Servers > Velocity     > Build Configuration > add that same :8192 allocation      > Update
# Then restart: Finality SMP, Diamond SMP, and Velocity LAST (Velocity restart reconnects everyone).
#
# Usage: bash votes-network.sh          (checks, then installs; changes nothing if a check fails)
set -e
P=${P:-/var/lib/pterodactyl/volumes}
SMP=$P/9b618852-57d9-4326-b2ae-506798142a97
DIA=$P/71ff3aec-d103-4466-a9cd-58c06500b906
VEL=$P/eab5802e-8119-4151-82d7-209c8df36f09
B=/root/votes-backup-$(date +%Y%m%d-%H%M%S)

python3 - "$SMP" "$DIA" "$VEL" "$B" <<'PY'
import os, re, sys, shutil, zipfile
SMP, DIA, VEL, B = sys.argv[1:5]
def die(m): print("❌ " + m + "\n   Nothing was changed."); sys.exit(1)

# ---------- checks (read-only) ----------
jar = SMP + '/plugins/nuvotifier.jar'
if not os.path.isfile(jar): die("SpearMace has no plugins/nuvotifier.jar")
with zipfile.ZipFile(jar) as z:
    if 'velocity-plugin.json' not in z.namelist(): die("SpearMace's nuvotifier.jar has no Velocity support (not the universal jar)")
cfg = {}
for name, root in (('SpearMace', SMP), ('Diamond', DIA)):
    f = root + '/plugins/Votifier/config.yml'
    if not os.path.isfile(f): die(name + " has no plugins/Votifier/config.yml")
    s = open(f, encoding='utf-8').read()
    if not re.search(r'(?m)^port:\s*-?\d+\s*$', s): die(name + ": no top-level 'port:' line in Votifier config")
    if not re.search(r'(?m)^forwarding:\s*\n(?:[ \t]+.*\n|\s*\n)*?[ \t]+method:\s*\S+', s): die(name + ": no 'forwarding: method:' in Votifier config")
    if 'nuvotifier:votes' not in s: die(name + ": Votifier config has no 'nuvotifier:votes' channel")
    cfg[name] = (f, s)
rsa = SMP + '/plugins/Votifier/rsa'
if not (os.path.isfile(rsa + '/public.key') and os.path.isfile(rsa + '/private.key')): die("SpearMace Votifier has no rsa/public.key + private.key")
# tokens from SpearMace (never printed)
s = cfg['SpearMace'][1]
m = re.search(r'(?m)^tokens:\s*\n((?:[ \t]+[^\n]*\n)+)', s)
if not m: die("SpearMace Votifier config has no 'tokens:' block")
tokens = {}
for line in m.group(1).splitlines():
    t = re.match(r'^[ \t]+([^\s#:][^:]*?)\s*:\s*(.+?)\s*$', line)
    if t: tokens[t.group(1).strip().strip('\'"')] = t.group(2).strip().strip('\'"')
if 'default' not in tokens or not tokens['default']: die("SpearMace has no default vote token")
vt = open(VEL + '/velocity.toml', encoding='utf-8').read()
sec = re.search(r'(?ms)^\[servers\]\s*\n(.*?)(?=^\[)', vt)
names = re.findall(r'(?m)^\s*"?([A-Za-z0-9_-]+)"?\s*=\s*"', sec.group(1)) if sec else []
for need in ('smp', 'diamond'):
    if need not in names: die("velocity.toml [servers] has no '%s' (found: %s)" % (need, ', '.join(names) or 'none'))
if os.path.exists(VEL + '/plugins/nuvotifier/config.toml'): die("Velocity already has plugins/nuvotifier/config.toml - send it to Claude before re-running")
print("✅ checks passed: universal NuVotifier jar, keys + %d token(s) found (not shown), servers smp + diamond exist" % len(tokens))

# ---------- backup ----------
os.makedirs(B)
for name, (f, _) in cfg.items(): shutil.copy2(f, B + '/' + name + '-Votifier-config.yml')
print("✅ backups in " + B)

def own(path, ref):
    st = os.stat(ref)
    if os.path.isdir(path):
        for r, ds, fs in os.walk(path):
            os.chown(r, st.st_uid, st.st_gid)
            for x in fs: os.chown(os.path.join(r, x), st.st_uid, st.st_gid)
    else:
        os.chown(path, st.st_uid, st.st_gid)

# ---------- Velocity: NuVotifier on 8192 with SpearMace's keys + tokens, forwarding to smp + diamond ----------
vp = VEL + '/plugins'
shutil.copy2(jar, vp + '/nuvotifier.jar'); own(vp + '/nuvotifier.jar', vp)
nd = vp + '/nuvotifier'; os.makedirs(nd + '/rsa', exist_ok=True)
for k in ('public.key', 'private.key'): shutil.copy2(rsa + '/' + k, nd + '/rsa/' + k)
q = lambda v: '"' + v.replace('\\', '\\\\').replace('"', '\\"') + '"'
# Velocity's TOML reader keeps quotes in key names, so write plain keys wherever TOML allows it
bare = lambda k: k if re.fullmatch(r'[A-Za-z0-9_-]+', k) else q(k)
tok = '\n'.join('%s = %s' % (bare(k), q(v)) for k, v in tokens.items())
toml = '''# NuVotifier on Velocity (Finality). Receives every vote on 8192 and forwards it to smp AND diamond.
host = "0.0.0.0"
port = 8192
disable-v1-protocol = false

[tokens]
%s

[forwarding]
method = "pluginMessaging"

[forwarding.pluginMessaging]
channel = "nuvotifier:votes"
# whitelist = true turns excludedServers into "only these servers"
excludedServers = ["smp", "diamond"]
whitelist = true
cache = "file"
onlySendToJoinedServer = false
joinedServerFallback = ""
dumpRate = 5

[forwarding.file-cache]
name = "cached-votes.json"
cacheTime = 10

[forwarding.memory-cache]
name = "cached-votes.json"
cacheTime = 10
''' % tok
open(nd + '/config.toml', 'w', encoding='utf-8').write(toml)
os.chmod(nd + '/config.toml', 0o600); os.chmod(nd + '/rsa/private.key', 0o600)
own(nd, vp)
print("✅ Velocity: NuVotifier installed (port 8192, SpearMace's keys + tokens, forwards to smp + diamond)")

# ---------- SpearMace + Diamond: stop listening, take forwarded votes only ----------
for name, (f, s) in cfg.items():
    s2 = re.sub(r'(?m)^port:\s*-?\d+\s*$', 'port: -1', s, count=1)
    s2 = re.sub(r'(?m)^(forwarding:\s*\n(?:[ \t]+.*\n|\s*\n)*?[ \t]+method:)\s*\S+', r'\1 pluginMessaging', s2, count=1)
    open(f, 'w', encoding='utf-8').write(s2)
    port = re.search(r'(?m)^port:.*$', s2).group(0)
    meth = re.search(r'(?m)^forwarding:\s*\n(?:[ \t]+.*\n|\s*\n)*?[ \t]+method:\s*(\S+)', s2).group(1)
    print("✅ %s Votifier: %s, forwarding method: %s" % (name, port, meth))
PY
echo
echo "NEXT:"
echo " 1. Panel: move the :8192 allocation from Finality SMP to Velocity (see top of this script)."
echo " 2. Restart Finality SMP, then Diamond SMP, then Velocity LAST."
echo " 3. Velocity console should say NuVotifier is listening on 8192 and using plugin messaging."
echo "Undo: copy the two files from the backup folder back to plugins/Votifier/config.yml, delete"
echo "      Velocity plugins/nuvotifier.jar + plugins/nuvotifier/, move the allocation back, restart."
