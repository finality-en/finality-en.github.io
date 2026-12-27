#!/usr/bin/env bash
# Finality boosters: installs FinalityBoosters on Diamond + Hub (and a test server), the list sync service,
# and moves Diamond's Discord posts to the new Discord.
#   Preview (changes nothing):  GAME=<id> KOTH=<id> BOSS=<id> BANS=<id> LOGS=<id> bash boosters-install.sh
#   Apply (servers stopped):    GO=1 GAME=... bash boosters-install.sh        TEST=<volume id> adds a test server
set -uo pipefail
JAR_URL="${JAR_URL:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/2db941e6c39316c7971440144512ce282bb49440/plugins/finality-boosters/dist/FinalityBoosters-1.0.0.jar}"; JAR_SHA="${JAR_SHA:-d40c0f49a9bfc259bca0174c7032e3f6823fbcf9bd13769e09309ecf96946688}"; NAME=FinalityBoosters-1.0.0.jar
V="${VOLS:-/var/lib/pterodactyl/volumes}"; BK="${BK:-/root}"; SYS="${SYS:-}"      # VOLS/BK/SYS are only for testing
DIA=71ff3aec-d103-4466-a9cd-58c06500b906; HUB=273057c1-36c0-4367-9a19-cbb3c3d42bb3
GO="${GO:-0}"; TEST="${TEST:-}"; export GAME="${GAME:-}" KOTH="${KOTH:-}" BOSS="${BOSS:-}" BANS="${BANS:-}" LOGS="${LOGS:-}"
UNIT="$SYS/etc/systemd/system/finality-boosters.service"; BIN="$SYS/usr/local/bin/finality-boosters"
die() { echo "❌ $*"; echo "Nothing was changed."; exit 1; }

# ---- checks
command -v python3 >/dev/null || die "python3 is missing."
python3 -c 'import yaml' 2>/dev/null || die "python3-yaml is missing (apt install python3-yaml)."
for n in GAME KOTH BOSS BANS LOGS; do v="${!n}"; [[ -z "$v" || "$v" =~ ^[0-9]{17,20}$ ]] || die "$n is not a channel ID (17-20 numbers)."; done
if [ -z "$GAME" ] && [ -n "$KOTH$BOSS$BANS$LOGS" ]; then die "GAME is needed too (the in-game-chat channel ID)."; fi
if [ -n "$TEST" ]; then
  [[ "$TEST" =~ ^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$ ]] || die "TEST is not a volume ID."
  if [ "$TEST" = "$DIA" ] || [ "$TEST" = "$HUB" ]; then die "TEST can't be Diamond or the Hub."; fi
fi
for m in "Diamond:$DIA" "Hub:$HUB" ${TEST:+"Test server:$TEST"}; do [ -d "$V/${m#*:}/plugins" ] || die "${m%%:*}: plugins folder not found."; done
compgen -G "$V/$DIA/plugins/[Dd]iscord[Ss][Rr][Vv]*.jar" >/dev/null || die "DiscordSRV is not installed on Diamond."
running=""; PS=$(docker ps --no-trunc --format '{{.Names}}' 2>/dev/null) || { [ "$GO" = 1 ] && die "Can't ask docker which servers are running."; PS=""; }
for m in "Diamond:$DIA" "Hub:$HUB" ${TEST:+"Test server:$TEST"}; do grep -q -- "${m#*:}" <<<"$PS" && running="$running ${m%%:*},"; done

T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
# ---- Discord move: plan first, write only when asked
cat > "$T/move.py" <<'PY'
import os, re, sys, shutil, tempfile, yaml
P, MODE, OUT = sys.argv[1], sys.argv[2], sys.argv[3]          # plugins folder, plan|go, folder for the new files / list
OLD0 = '1578837181349503048'; E = os.environ
def stop(m): print('❌ ' + m); sys.exit(3)
ID = re.compile(r'(?<![\w/.-])(\d{17,20})(?![\w/.-])')
SRV = os.path.join(P, 'DiscordSRV', 'config.yml')
def rd(p): return open(p, encoding='utf-8', newline='').read()
if not os.path.isfile(SRV): stop('DiscordSRV/config.yml not found on Diamond.')
try: c = yaml.safe_load(rd(SRV))
except Exception: stop("DiscordSRV/config.yml isn't valid YAML.")
ch = c.get('Channels') if isinstance(c, dict) else None
if not isinstance(ch, dict) or 'global' not in ch or not all(re.fullmatch(r'\d{17,20}', str(x or '')) for x in ch.values()):
    stop('DiscordSRV\'s Channels line is not in the expected format ({"global": "id", ...}).')
GAME = E['GAME']; NEW = {k: E[k] or GAME for k in ('GAME', 'KOTH', 'BOSS', 'BANS', 'LOGS')}; news = {v for v in NEW.values() if v}
con = str(c.get('DiscordConsoleChannelId') or '')
old = {OLD0} | {str(x) for x in ch.values()}
if re.fullmatch(r'\d{17,20}', con): old.add(con)
old = {x for x in old if x not in news and x.strip('0')} if GAME else {OLD0}      # no IDs given: only the known old channel counts
def kind(plugin, path):
    p, k = plugin.lower(), ' '.join(path).lower()
    if 'console' in k: return 'CONSOLE'
    if 'koth' in k or 'koth' in p: return 'KOTH'
    if p == 'finalitybosses' or 'boss' in k: return 'BOSS'
    if p == 'finalitybans' or re.search(r'\bbans?\b|punish', k.replace('-', ' ').replace('_', ' ')): return 'BANS'
    if re.search(r'\b(staff )?logs?\b', k.replace('-', ' ').replace('_', ' ')): return 'LOGS'
    return 'GAME'
SKIPD = {'data','userdata','players','playerdata','logs','cache','coreprotect','multiverse-inventories','playervaults','.paper-remapped'}
edits, hooks, other = [], [], []
def blank(o):       # same YAML with old + new channel IDs neutralised
    if isinstance(o, dict): return [(str(k), 'CONSOLE' if k == 'DiscordConsoleChannelId' else blank(v)) for k, v in o.items()]
    if isinstance(o, list): return [blank(v) for v in o]
    s = str(o); return 'ID' if s in old or s in news else s
def edit(rel, plugin, t, isy):
    L = t.split('\n'); st = []; ch_ = []
    for i, l in enumerate(L):
        s = l.strip()
        if not s or s.startswith('#'): continue
        ind = len(l) - len(l.lstrip()); m = re.match(r'(?:- )?"?\'?([^"\':#]+)"?\'?\s*:(?=\s|$)', s)
        while st and (st[-1][0] > ind or st[-1][0] == ind and m): st.pop()
        path = [k for _, k in st] + ([m.group(1).strip()] if m else [])
        if m and re.search(r':\s*(#.*)?$', s): st.append((ind, m.group(1).strip()))
        if re.search(r'token', s, re.I): continue
        if re.search(r'api/webhooks/', s): hooks.append(f'{rel} line {i+1} ({path[-1] if path else "?"})')
        def r(x):
            if x.group(1) not in old: return x.group(0)
            before = l[:x.start()]; im = re.search(r'["\']?([\w -]+)["\']?\s*:\s*\[?[^:\[\]{}]*$', before)
            pp = path + ([im.group(1).strip()] if im and '{' in before else []); k = kind(plugin, pp)
            if k == 'CONSOLE': n = E['LOGS']; lab = 'LOGS' if n else 'switched off (LOGS not given; console never goes in a public channel)'
            else: n = NEW[k]; lab = k if E[k] else f'GAME ({k} not given)'
            ch_.append((i + 1, pp[-1] if pp else '?', lab)); return n if GAME else x.group(0)
        L[i] = ID.sub(r, l)
    n = '\n'.join(L)
    if ch_ and isy:
        try: a, b = list(yaml.safe_load_all(t)), list(yaml.safe_load_all(n))
        except Exception as e: stop(f'{rel} has a Discord channel in it but is not readable YAML.')
        if blank(a) != blank(b): stop(f'{rel}: safety check failed, more than channel IDs would change.')
    return n, ch_
for d, ds, fs in os.walk(P):
    ds[:] = sorted(x for x in ds if x.lower() not in SKIPD and 'backup' not in x.lower() and not os.path.islink(os.path.join(d, x)))
    for f in sorted(fs):
        p = os.path.join(d, f); rel = os.path.relpath(p, P); low = f.lower()
        if os.path.islink(p) or 'account' in low or '.bak' in low or os.path.getsize(p) > 5_000_000 or not low.endswith(('.yml', '.yaml', '.sk', '.json', '.conf', '.toml', '.properties', '.txt')): continue
        try: t = rd(p)
        except (UnicodeDecodeError, OSError): continue
        if not any(o in t for o in old) and 'api/webhooks/' not in t: continue
        if not low.endswith(('.yml', '.yaml', '.sk')):
            if any(o in t for o in old): other.append(rel)
            continue
        n, c_ = edit(rel, rel.split(os.sep)[0], t, not low.endswith('.sk'))
        if c_: edits.append((rel, n, c_))
tot = sum(len(c_) for _, _, c_ in edits)
if not tot: print('  Discord channels: already moved, nothing to change.')
elif not GAME: print(f'  ⚠ {tot} places still post to the old Discord. Give the new channel IDs to move them:')
else: print(f'  {tot} places move to the new Discord:')
for rel, _, c_ in edits:
    print('   ' + rel)
    for i, k, lab in c_: print(f'      line {i}  {k}' + (f'  ->  {lab}' if GAME else ''))
if other: print('  Not touched (old channel ID in another file type):', ', '.join(other))
if hooks: print('  Webhooks (not touched, they still post where they were made):'); [print('      ' + h) for h in hooks]
# saved message IDs belong to the old channel: forget them so fresh messages get posted
MSG = [('FinalityPvP/data.yml', ['team-vote-msg', 'dffb', 'date-msg']), ('FinalityPvP/koth-data.yml', ['info-msg', 'status-msg']), ('FinalityPvP/leaderboard-data.yml', ['message-id']),
       ('FinalityBosses/data.yml', ['timer-message-id']), ('FinalityBosses/data-frost_king.yml', ['timer-message-id']), ('TeamEvents/data.yml', ['team-vote-msg', 'date-msg'])]
msg = []
if tot and GAME:
    for rel, keys in MSG:
        p = os.path.join(P, rel)
        if not os.path.isfile(p) or os.path.islink(p): continue
        t = next((n for r, n, _ in edits if r == rel), None) or rd(p)
        n = re.sub(r'(?m)^[ \t]*(?:' + '|'.join(keys) + r')\s*:\s*["\']?\d{17,20}["\']?[ \t]*\r?\n', '', t)
        if n != t: msg.append((rel, n)); print(f'  Forget the old Discord message in {rel} (a new one gets posted)')
if tot and not GAME and MODE == 'go': stop('GAME=<channel id> is needed to move the Discord posts.')
if MODE == 'go':
    for rel, n in [(a, b) for a, b, _ in edits] + msg:
        q = os.path.join(OUT, 'new', rel); os.makedirs(os.path.dirname(q), exist_ok=True); open(q, 'w', encoding='utf-8', newline='').write(n)
PY
# ---- plugin config: only these keys are set, everything else stays
cat > "$T/conf.py" <<'PY'
import os, re, sys, yaml, zipfile
cur, jar, out = sys.argv[1:4]; kv = [a.split('=', 1) for a in sys.argv[4:]]; t = ''
if os.path.isfile(cur): t = open(cur, encoding='utf-8').read()
else:
    z = zipfile.ZipFile(jar)
    if 'config.yml' in z.namelist(): t = z.read('config.yml').decode()
for k, v in kv:
    n, c = re.subn(r'(?m)^' + re.escape(k) + r':[ \t]*[^\s#]*', lambda m: f'{k}: {v}', t, count=1)
    t = n if c else t.rstrip('\n') + ('\n' if t.strip() else '') + f'{k}: {v}\n'
y = yaml.safe_load(t)
for k, v in kv:
    if str(y.get(k)).lower() != v.lower(): sys.exit(f'could not set {k}')
open(out, 'w', encoding='utf-8').write(t)
PY

echo "=== Finality boosters $([ "$GO" = 1 ] && echo APPLY || echo PREVIEW)"
echo "  Plugin: $NAME on Diamond (main), Hub (follower)${TEST:+, test server (gate)}"
echo "  Sync service: finality-boosters (Diamond's booster list -> Hub${TEST:+ + test server}, every 5s)"
if [ "$GO" != 1 ]; then
  python3 "$T/move.py" "$V/$DIA/plugins" plan "$T" || { echo "Nothing was changed."; exit 1; }
  [ -n "$running" ] && echo "  Stop these before applying:${running%,}"
  echo; echo "PREVIEW ONLY - nothing was changed. Run it again with GO=1 in front to apply."; exit 0
fi
[ -z "$running" ] || die "Stop these in the panel first:${running%,}"
python3 "$T/move.py" "$V/$DIA/plugins" go "$T" || { echo "Nothing was changed."; exit 1; }
if [ -n "${JAR:-}" ]; then cp "$JAR" "$T/$NAME" || die "JAR not found."; else curl -fsSL "$JAR_URL" -o "$T/$NAME" || die "Plugin download failed."; fi
echo "$JAR_SHA  $T/$NAME" | sha256sum -c --quiet - >/dev/null 2>&1 || die "Plugin checksum is wrong."
python3 "$T/conf.py" "$V/$DIA/plugins/FinalityBoosters/config.yml" "$T/$NAME" "$T/c-$DIA" role=main grant-rank=true || die "Diamond config problem."
python3 "$T/conf.py" "$V/$HUB/plugins/FinalityBoosters/config.yml" "$T/$NAME" "$T/c-$HUB" role=follower grant-rank=false hub-cosmetics=true || die "Hub config problem."
[ -z "$TEST" ] || python3 "$T/conf.py" "$V/$TEST/plugins/FinalityBoosters/config.yml" "$T/$NAME" "$T/c-$TEST" role=gate grant-rank=false hub-cosmetics=false || die "Test server config problem."

# ---- backup of everything that changes, + undo script
B="$BK/boosters-backup-$(date +%Y%m%d-%H%M%S)"; mkdir -p "$B/files" && chmod 700 "$B" || die "Can't make the backup folder."
LIST=(); NEWF=()
note() { if [ -e "$V/$1" ]; then LIST+=("$1"); else NEWF+=("$1"); fi; }
for id in "$DIA" "$HUB" ${TEST:+"$TEST"}; do
  for j in "$V/$id"/plugins/FinalityBoosters-*.jar; do [ -e "$j" ] && [ "${j##*/}" != "$NAME" ] && LIST+=("${j#"$V"/}"); done
  note "$id/plugins/$NAME"; note "$id/plugins/FinalityBoosters/config.yml"
done
if [ -d "$T/new" ]; then while IFS= read -r f; do LIST+=("$DIA/plugins/$f"); done < <(cd "$T/new" && find . -type f | sed 's|^\./||'); fi
if [ ${#LIST[@]} -gt 0 ]; then printf '%s\n' "${LIST[@]}" > "$B/list"; tar -C "$V" -czpf "$B/files.tgz" -T "$B/list" && tar -tzf "$B/files.tgz" >/dev/null || die "Backup failed."; fi
SVC=new; if [ -f "$UNIT" ]; then SVC=old; cp -p "$UNIT" "$B/unit"; cp -p "$BIN" "$B/bin"; fi
{ echo '#!/usr/bin/env bash'; echo '# Puts everything back as it was before this run. Stop the servers first.'
  for id in "$DIA" "$HUB" ${TEST:+"$TEST"}; do printf 'docker ps --no-trunc --format "{{.Names}}" | grep -q %q && { echo "Stop the servers first. Nothing was changed."; exit 1; }\n' "$id"; done
  printf 'systemctl stop finality-boosters 2>/dev/null\n'
  for f in ${NEWF[@]+"${NEWF[@]}"}; do printf 'rm -f -- %q\n' "$V/$f"; done
  [ -f "$B/files.tgz" ] && printf 'tar -C %q -xzpf %q || exit 1\n' "$V" "$B/files.tgz"
  if [ $SVC = old ]; then printf 'cp -p %q %q; cp -p %q %q; systemctl daemon-reload; systemctl restart finality-boosters\n' "$B/unit" "$UNIT" "$B/bin" "$BIN"
  else printf 'systemctl disable finality-boosters >/dev/null 2>&1; rm -f -- %q %q; systemctl daemon-reload\n' "$UNIT" "$BIN"; fi
  echo 'echo "✅ Undone. Start the servers."'; } > "$B/undo.sh"; rm -rf "$B/files" "$B/list"
oops() { echo "❌ $* Put everything back with: bash $B/undo.sh"; exit 1; }

# ---- apply
if [ -d "$T/new" ]; then
  while IFS= read -r f; do D="$V/$DIA/plugins/$f"
    cp -- "$T/new/$f" "$D.fl-tmp" && chown --reference="$D" "$D.fl-tmp" && chmod --reference="$D" "$D.fl-tmp" && mv -- "$D.fl-tmp" "$D" || oops "Could not write $f."
  done < <(cd "$T/new" && find . -type f | sed 's|^\./||'); echo "✅ Diamond's Discord posts moved"
fi
for id in "$DIA" "$HUB" ${TEST:+"$TEST"}; do P="$V/$id/plugins"; F="$P/FinalityBoosters"
  rm -f -- "$P"/FinalityBoosters-*.jar; cp "$T/$NAME" "$P/$NAME" && chown --reference="$P" "$P/$NAME" && chmod 644 "$P/$NAME" || oops "Could not install the plugin."
  mkdir -p "$F" && chown --reference="$P" "$F" && chmod --reference="$P" "$F" && cp "$T/c-$id" "$F/config.yml" && chown --reference="$P" "$F/config.yml" && chmod 644 "$F/config.yml" || oops "Could not write the plugin config."
done; echo "✅ $NAME installed"
mkdir -p "$(dirname "$BIN")" "$(dirname "$UNIT")"
# a later run without TEST keeps the test server that was already synced
DEST="$V/$HUB/plugins/FinalityBoosters"
if [ -n "$TEST" ]; then DEST="$DEST $V/$TEST/plugins/FinalityBoosters"; elif [ $SVC = old ]; then o=$(sed -n 's/^DST="\(.*\)"$/\1/p' "$BIN"); [ -n "$o" ] && DEST="$o"; fi
{ cat <<SH
#!/usr/bin/env bash
# Every 5s: Diamond's booster list -> the hub (and test server) as synced.txt. Skips empty or half-written files.
SRC="$V/$DIA/plugins/FinalityBoosters/boosters.txt"
DST="$DEST"
SH
cat <<'SH'
once() {
  [ -f "$SRC" ] && [ ! -L "$SRC" ] && [ -s "$SRC" ] || return 0
  t=$(mktemp) || return 0; cp -- "$SRC" "$t" 2>/dev/null || { rm -f "$t"; return 0; }
  # needs the header, a final new line, and only "uuid discordId" lines
  if head -n1 "$t" | grep -qE '^# updated [0-9]+$' && [ -z "$(tail -c1 "$t")" ] && ! tail -n +2 "$t" | grep -qvE '^[0-9a-f-]{36} [0-9]{17,20}$'; then
    for D in $DST; do
      [ -d "$D" ] && [ ! -L "$D" ] || continue; O=$D/synced.txt
      cmp -s "$t" "$O" || { rm -f "$O.tmp"; cp "$t" "$O.tmp" && chmod 644 "$O.tmp" && chown --reference="$D" "$O.tmp" && mv -f "$O.tmp" "$O"; }
    done
  fi; rm -f "$t"
}
[ "${1:-}" = once ] && { once; exit; }
while true; do once; sleep 5; done
SH
} > "$BIN" && chmod 755 "$BIN" || oops "Could not write the sync service."
cat > "$UNIT" <<'U'
[Unit]
Description=Sync Discord boosters from Diamond to the Finality hub
After=network.target
[Service]
ExecStart=/usr/local/bin/finality-boosters
Restart=always
RestartSec=5
[Install]
WantedBy=multi-user.target
U
systemctl daemon-reload && systemctl enable finality-boosters >/dev/null 2>&1 && systemctl restart finality-boosters || oops "The sync service did not start."
echo "✅ Sync service: $(systemctl is-active finality-boosters)"
echo; echo "✅ ALL DONE. Start Diamond, the Hub${TEST:+ and the test server}."
echo "Undo (servers stopped): bash $B/undo.sh"
