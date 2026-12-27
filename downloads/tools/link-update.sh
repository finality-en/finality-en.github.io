#!/usr/bin/env bash
# FinalityBoosters 1.1.0: adds /link on Diamond + Hub. Settings, booster list and key payouts are kept.
#   Preview (changes nothing):  bash link-update.sh        Apply (Diamond + Hub stopped):  GO=1 bash link-update.sh
set -uo pipefail
JAR_URL="https://raw.githubusercontent.com/finality-en/finality-en.github.io/a3e6dfa8c19a2a7dca29dad9f3b5a6f5dec5acaf/plugins/finality-boosters/dist/FinalityBoosters-1.1.0.jar"; JAR_SHA="${JAR_SHA:-8e033278a5eff1302d73f32c3df2a34090ce11e6ee03195de35bd781ea8c9e74}"; NAME=FinalityBoosters-1.1.0.jar
V="${VOLS:-/var/lib/pterodactyl/volumes}"; BK="${BK:-/root}"; GO="${GO:-0}"      # VOLS, BK, JAR and JAR_SHA are only for testing
DIA=71ff3aec-d103-4466-a9cd-58c06500b906; HUB=273057c1-36c0-4367-9a19-cbb3c3d42bb3
die() { echo "❌ $*"; echo "Nothing was changed."; exit 1; }
python3 -c 'import yaml' 2>/dev/null || die "python3-yaml is missing (apt install python3-yaml)."
for m in "Diamond:$DIA" "Hub:$HUB"; do P="$V/${m#*:}/plugins"
  compgen -G "$P/FinalityBoosters-*.jar" >/dev/null || die "${m%%:*}: FinalityBoosters is not installed. Run boosters-install.sh first."
  [ -f "$P/FinalityBoosters/config.yml" ] || die "${m%%:*}: FinalityBoosters/config.yml not found."
done
running=""; PS=$(docker ps --no-trunc --format '{{.Names}}' 2>/dev/null) || { [ "$GO" = 1 ] && die "Can't ask docker which servers are running."; PS=""; }
for m in "Diamond:$DIA" "Hub:$HUB"; do grep -q -- "${m#*:}" <<<"$PS" && running="$running ${m%%:*},"; done
[ "$GO" != 1 ] || [ -z "$running" ] || die "Stop these in the panel first:${running%,}"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
if [ -n "${JAR:-}" ]; then cp -- "$JAR" "$T/$NAME" || die "JAR not found."; else curl -fsSL "$JAR_URL" -o "$T/$NAME" || die "Plugin download failed."; fi
echo "$JAR_SHA  $T/$NAME" | sha256sum -c --quiet - >/dev/null 2>&1 || die "Plugin checksum is wrong."

cat > "$T/conf.py" <<'PY'
import sys, zipfile, yaml
cur, jar, out = sys.argv[1:4]
def stop(m): print('❌ ' + m); sys.exit(3)
def new(o):          # what the settings should look like afterwards
    if isinstance(o, dict): return {k: new(v) for k, v in o.items()}
    if isinstance(o, list): return [new(v) for v in o]
    return o.replace('/discord link', '/link') if isinstance(o, str) else o
try: t = open(cur, encoding='utf-8', newline='').read(); y = yaml.safe_load(t); assert isinstance(y, dict)
except Exception: stop('config.yml is not readable YAML.')
n = t.replace('/discord link', '/link'); c = t.count('/discord link'); want = new(y); add = 'link' not in y
if add:
    d = zipfile.ZipFile(jar).read('config.yml').decode(); block = d[d.index('\n# /link:') + 1:]
    want['link'] = yaml.safe_load(block)['link']
    if '\r\n' in t: block = block.replace('\n', '\r\n')
    n = n.rstrip() + ('\r\n\r\n' if '\r\n' in t else '\n\n') + block
if yaml.safe_load(n) != want: stop('config.yml safety check failed, more than the /link text would change.')
open(out, 'w', encoding='utf-8', newline='').write(n)
print(f'      text: {c} x "/discord link" -> "/link"' + (', adds the /link messages' if add else ', /link messages already there') if c or add else '      config: already up to date')
PY
cat > "$T/scan.py" <<'PY'
import os, re, sys, zipfile, yaml
P = sys.argv[1]
for f in sorted(os.listdir(P)):
    if not f.endswith('.jar') or f.startswith('FinalityBoosters-'): continue
    try:
        z = zipfile.ZipFile(os.path.join(P, f)); n = [x for x in ('paper-plugin.yml', 'plugin.yml') if x in z.namelist()]
        cs = (yaml.safe_load(z.read(n[-1])) or {}).get('commands') or {} if n else {}
        for k, v in cs.items():
            a = (v or {}).get('aliases') or []; a = [a] if isinstance(a, str) else a
            if 'link' in [str(x).lower() for x in [k, *a]]: print(f'      ⚠ {f} also has a /link command, so the wrong one could answer.')
    except Exception: pass
for d, ds, fs in os.walk(P):
    ds[:] = [x for x in ds if x.lower() not in ('data', 'userdata', 'players', 'playerdata', 'logs', 'cache', 'finalityboosters', '.paper-remapped') and 'backup' not in x.lower()]
    for f in sorted(fs):
        p = os.path.join(d, f)
        if os.path.islink(p) or not f.lower().endswith(('.yml', '.yaml')) or os.path.getsize(p) > 2_000_000: continue
        try: s = open(p, encoding='utf-8').read()
        except Exception: continue
        c = sum('/discord link' in l for l in s.split('\n') if not l.lstrip().startswith('#'))
        if c: print(f'      ℹ {os.path.relpath(p, P)} still says /discord link {c}x (not touched, that command keeps working)')
PY

echo "=== /link update $([ "$GO" = 1 ] && echo APPLY || echo PREVIEW)"
for m in "Diamond:$DIA" "Hub:$HUB"; do id="${m#*:}"; P="$V/$id/plugins"
  echo "  ${m%%:*}: $(cd "$P" && echo FinalityBoosters-*.jar) -> $NAME"
  python3 "$T/conf.py" "$P/FinalityBoosters/config.yml" "$T/$NAME" "$T/c-$id" || die "${m%%:*} config problem."
  python3 "$T/scan.py" "$P"
done
if [ "$GO" != 1 ]; then
  [ -n "$running" ] && echo "  Stop these before applying:${running%,}"
  echo; echo "PREVIEW ONLY - nothing was changed. Run it again with GO=1 in front to apply."; exit 0
fi

B="$BK/link-backup-$(date +%Y%m%d-%H%M%S)"; mkdir "$B" && chmod 700 "$B" || die "Can't make the backup folder."
LIST=(); for id in "$DIA" "$HUB"; do for j in "$V/$id"/plugins/FinalityBoosters-*.jar "$V/$id/plugins/FinalityBoosters/config.yml"; do LIST+=("${j#"$V"/}"); done; done
tar -C "$V" -czpf "$B/files.tgz" -- "${LIST[@]}" && tar -tzf "$B/files.tgz" >/dev/null || die "Backup failed."
{ echo '#!/usr/bin/env bash'; echo '# Puts the old version back. Stop Diamond and Hub first.'
  echo 'PS=$(docker ps --no-trunc --format "{{.Names}}") || { echo "Cannot ask docker. Nothing was changed."; exit 1; }'
  for id in "$DIA" "$HUB"; do printf 'grep -q %q <<<"$PS" && { echo "Stop Diamond and Hub first. Nothing was changed."; exit 1; }\n' "$id"; done
  for id in "$DIA" "$HUB"; do printf 'rm -f -- %q/FinalityBoosters-*.jar\n' "$V/$id/plugins"; done
  printf 'tar -C %q -xzpf %q || exit 1\n' "$V" "$B/files.tgz"; echo 'echo "✅ Undone. Start the servers."'; } > "$B/undo.sh"
oops() { echo "❌ $* Put everything back with: bash $B/undo.sh"; exit 1; }
for id in "$DIA" "$HUB"; do P="$V/$id/plugins"; C="$P/FinalityBoosters/config.yml"
  cp -- "$T/$NAME" "$P/.fl-link.tmp" && chown --reference="$P" "$P/.fl-link.tmp" && chmod 644 "$P/.fl-link.tmp" || oops "Could not copy the plugin."
  rm -f -- "$P"/FinalityBoosters-*.jar && mv -- "$P/.fl-link.tmp" "$P/$NAME" || oops "Could not install the plugin."
  cp -- "$T/c-$id" "$C.fl-tmp" && chown --reference="$C" "$C.fl-tmp" && chmod --reference="$C" "$C.fl-tmp" && mv -- "$C.fl-tmp" "$C" || oops "Could not write the config."
done
echo; echo "✅ ALL DONE. Start Diamond, then Hub."; echo "Undo (both stopped): bash $B/undo.sh"
