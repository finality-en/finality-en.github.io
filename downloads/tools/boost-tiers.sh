#!/usr/bin/env bash
# FinalityBoosters 1.2.0 on Diamond + Hub: 2 keys for every boost, effects + cosmetics at 3, VIP at 5. Booster list and past payouts are kept.
#   Preview (changes nothing):  bash boost-tiers.sh        Apply (Diamond + Hub stopped):  GO=1 bash boost-tiers.sh
set -uo pipefail
JAR_URL="https://raw.githubusercontent.com/finality-en/finality-en.github.io/872cda23f54a504cd7667ebbe5cfa9b127eb39d3/plugins/finality-boosters/dist/FinalityBoosters-1.2.0.jar"; JAR_SHA="${JAR_SHA:-312d15cb9f32d3889409038e6f0c371d06acb9cbe68a6032a62b499b38836c8b}"; NAME=FinalityBoosters-1.2.0.jar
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
import re, sys, zipfile, yaml
cur, jar, out = sys.argv[1:4]
def stop(m): print('❌ ' + m); sys.exit(3)
try: y = yaml.safe_load(open(cur, encoding='utf-8').read()); assert isinstance(y, dict)
except Exception: stop('config.yml is not readable YAML.')
d = zipfile.ZipFile(jar).read('config.yml').decode(); new = yaml.safe_load(d)
if 'tiers' in y: open(out, 'w', encoding='utf-8').write(open(cur, encoding='utf-8').read()); print('      config: already up to date'); sys.exit()
# settings changed by hand would be lost, so say so instead
own = [k for k in ('grant-rank', 'check-seconds', 'misses-to-remove', 'empty-misses', 'rank', 'permissions') if y.get(k) != new.get(k)]
own += ['keys.' + k for k in ('enabled', 'commands') if (y.get('keys') or {}).get(k) != new['keys'][k]] + ['link.' + k for k in ('reminder', 'cooldown-seconds') if (y.get('link') or {}).get(k) != new['link'][k]]
if own: stop('These settings were changed by hand: ' + ', '.join(own))
for k in ('role', 'hub-cosmetics'):
    v = y.get(k); v = str(v).lower() if isinstance(v, bool) else str(v)
    d, c = re.subn(r'(?m)^' + k + r': .*$', k + ': ' + v, d)
    if c != 1: stop(k + ' not found.')
n = yaml.safe_load(d)
if {k for k in new if n[k] != new[k]} - {'role', 'hub-cosmetics'} or any(n[k] != y.get(k) for k in ('role', 'hub-cosmetics')): stop('Safety check failed.')
open(out, 'w', encoding='utf-8').write(d); print(f'      new settings and messages (role {n["role"]} and hub-cosmetics {str(n["hub-cosmetics"]).lower()} kept)')
PY
echo "=== boost tiers update $([ "$GO" = 1 ] && echo APPLY || echo PREVIEW)"
for m in "Diamond:$DIA" "Hub:$HUB"; do id="${m#*:}"; P="$V/$id/plugins"
  echo "  ${m%%:*}: $(cd "$P" && echo FinalityBoosters-*.jar) -> $NAME"
  python3 "$T/conf.py" "$P/FinalityBoosters/config.yml" "$T/$NAME" "$T/c-$id" || die "${m%%:*} config problem."
done
if [ "$GO" != 1 ]; then
  [ -n "$running" ] && echo "  Stop these before applying:${running%,}"
  echo; echo "PREVIEW ONLY - nothing was changed. Run it again with GO=1 in front to apply."; exit 0
fi

B="$BK/boost-tiers-backup-$(date +%Y%m%d-%H%M%S)"; mkdir "$B" && chmod 700 "$B" || die "Can't make the backup folder."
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
