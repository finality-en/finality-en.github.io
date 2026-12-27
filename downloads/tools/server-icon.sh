#!/usr/bin/env bash
# New FL server icon on Velocity, Hub, Diamond and SpearMace. FFA is left exactly as it is. Safe while the servers run.
set -uo pipefail
V="${VOLS:-/var/lib/pterodactyl/volumes}"; export B="${BK:-/root}/server-icon-backup-$(date +%Y%m%d-%H%M%S)"; T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
VEL=eab5802e-8119-4151-82d7-209c8df36f09
curl -fsSL "${URL:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/16215b6e98d8a4c0d1467aa5cbd83dda650f9e0e/downloads/server-icon.png}" -o "$T/i.png" && echo "39d4fb0f84d0a31a8dfd006af7b341548007b35ae53351bf7d3f8d7e7ae2e0b8  $T/i.png" | sha256sum -c --quiet - || { echo "❌ Download failed. Nothing was changed."; exit 1; }
mkdir "$B" || exit 1
# the server list plugin first, because it can refuse
python3 - "$V/$VEL/plugins/minimotd-velocity" "$T/i.png" <<'PY' || { echo "Nothing was changed."; exit 1; }
import os, re, shutil, sys
D, new = sys.argv[1:3]; B = os.environ['B']
if not os.path.isdir(D): print('  MiniMOTD not found, using server-icon.png only'); sys.exit()
def stop(m): print('❌ ' + m); sys.exit(1)
IC = os.path.join(D, 'icons'); main = os.path.join(D, 'main.conf'); X = os.path.join(D, 'extra-configs')
if not os.path.isfile(main): stop('main.conf not found.')
old = sorted(f[:-4] for f in os.listdir(IC) if f.lower().endswith('.png') and f != 'finality-2027.png') if os.path.isdir(IC) else []
RX = re.compile(r'(?m)^([ \t]*"?icon"?[ \t]*[=:][ \t]*)("?)([^"\n#,]*?)\2([ \t]*,?[ \t]*(?:#.*|//.*)?)$')
edits = {}
t = open(main, encoding='utf-8').read(); n, c = RX.subn(lambda m: m[1] + '"finality-2027"' + m[4], t)
if not c:      # no icon line: add one to every entry of the motds list
    m = re.search(r'(?m)^[ \t]*"?motds"?\s*[=:]?\s*\[', t) or stop('No motds list in main.conf.')
    e = t.index(']', m.end()); b, c = re.subn(r'\{[ \t]*\n', '{\n        icon="finality-2027"\n', t[m.end():e]); n = t[:m.end()] + b + t[e:]
    if not c: stop('main.conf has an unexpected layout.')
n = re.sub(r'(?m)^([ \t]*"?icon-enabled"?[ \t]*[=:][ \t]*)false', r'\1true', n); edits[main] = n
# other addresses (FFA): "random" would start picking the new icon too, so pin them to the one they show now
for f in sorted(os.listdir(X)) if os.path.isdir(X) else []:
    p = os.path.join(X, f)
    if not f.endswith('.conf'): continue
    s = open(p, encoding='utf-8').read(); r = [m for m in RX.finditer(s) if m[3].strip().lower() == 'random']
    if not r: print(f'  {f}: not touched'); continue
    if len(old) != 1: stop(f'{f} uses a random icon out of {len(old)} ({", ".join(old)}). Send this to Claude.')
    edits[p] = RX.sub(lambda m: m[1] + '"' + old[0] + '"' + m[4] if m[3].strip().lower() == 'random' else m[0], s); print(f'  {f}: keeps its icon ({old[0]})')
for p in edits: shutil.copy2(p, os.path.join(B, os.path.basename(p)))
st = os.stat(D)
if not os.path.isdir(IC): os.mkdir(IC); os.chown(IC, st.st_uid, st.st_gid)
q = os.path.join(IC, 'finality-2027.png'); shutil.copyfile(new, q); os.chown(q, st.st_uid, st.st_gid)
for p, s in edits.items():
    z = os.stat(p); open(p + '.tmp', 'w', encoding='utf-8').write(s); os.chmod(p + '.tmp', z.st_mode & 0o777); os.chown(p + '.tmp', z.st_uid, z.st_gid); os.replace(p + '.tmp', p)
print(f'✅ Server list (MiniMOTD): new icon on {c} message(s)')
PY
for m in "Velocity:$VEL" Hub:273057c1-36c0-4367-9a19-cbb3c3d42bb3 Diamond:71ff3aec-d103-4466-a9cd-58c06500b906 SpearMace:9b618852-57d9-4326-b2ae-506798142a97; do
  N=${m%%:*}; D="$V/${m#*:}"; [ -d "$D" ] || { echo "⚠ $N: folder not found, skipped"; continue; }
  [ -f "$D/server-icon.png" ] && cp -p "$D/server-icon.png" "$B/$N-server-icon.png"
  cp "$T/i.png" "$D/.icon.tmp" && chown --reference="$D" "$D/.icon.tmp" && chmod 644 "$D/.icon.tmp" && mv "$D/.icon.tmp" "$D/server-icon.png" && echo "✅ $N"
done
echo; echo "✅ DONE. Backup: $B"; echo "➡ Now type this in the Velocity console: minimotd reload"
