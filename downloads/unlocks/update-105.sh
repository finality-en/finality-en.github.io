#!/usr/bin/env bash
# FinalityUnlocks 1.0.5 for Diamond: cleaner launch announcement, styled Grave Lord / Evil Elf scoreboard lines, + 1.0.2-1.0.4.
# Usage: sudo H=<commit> bash update-105.sh   then restart Diamond.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
JAR=FinalityUnlocks-1.0.5.jar
SHA=c9ba972f41247610f28a969c9d642f5724e140b5cc399da476dfab695fbef8c8
B=/root/plugin-backup-diamond-$(date +%Y%m%d-%H%M)
mkdir -p "$B"
curl -fsSLo /tmp/$JAR "https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/unlocks/$JAR"
echo "$SHA  /tmp/$JAR" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityUnlocks-*.jar; do [ -e "$f" ] && mv "$f" "$B/" && echo "old $(basename "$f") -> $B"; done
install -m 644 -o "$U" -g "$G" /tmp/$JAR "$P/$JAR" && echo "installed $JAR"
C="$P/FinalityUnlocks/config.yml"
if [ -f "$C" ]; then
  cp -p "$C" "$B/config.yml"
  python3 - "$C" <<'PY'
import sys, re
p = sys.argv[1]; s = open(p, encoding='utf-8').read(); o = s
# Grave Lord: find its schedule wherever it lives
s = s.replace('path-ends-with: "grave_lord.schedule.enabled"', 'boss-schedule: grave_lord')
# Evil Elf fund goal: managed switch instead of a one-off command
m = re.search(r'(\n    evil_elf:\n(?:      .*\n)*?)      commands: \["fboss schedule on"\]\n', s)
if m:
    s = s[:m.start()] + m.group(1) + ('      config-set:\n'
        '        - {plugin: FinalityBosses, file: config.yml, boss-schedule: evil_elf, unlocked: true, locked: false}\n'
        '      after-config: ["fboss reload"]\n') + s[m.end():]
elif 'boss-schedule: evil_elf' not in s:
    print('WARNING: Evil Elf fund goal not found - send me the fund part of FinalityUnlocks/config.yml')
if s != o:
    open(p, 'w', encoding='utf-8').write(s); print('config: Evil Elf + Grave Lord now switched by Unlocks')
else:
    print('config: already up to date')
PY
  chown "$U:$G" "$C"
else
  echo "no config yet (first start creates it with the fix)"
fi

# ---- TAB scoreboard: Grave Lord + Evil Elf lines use the Unlocks placeholder (shows Locked until unlocked)
python3 - "$P" <<'PY2'
import sys, os, glob, re, shutil
v = sys.argv[1]; done = False
for f in sorted(glob.glob(v + '/TAB/**/*.yml', recursive=True)):
    if '.bak' in f: continue
    s = open(f, encoding='utf-8').read()
    if 'grave_lord' not in s and 'GRAVE LORD' not in s: continue
    o = s
    s = s.replace('%finalitybosses_next_grave_lord%', '%finalityunlocks_boss_grave_lord%').replace('%finalitybosses_next_evil_elf%', '%finalityunlocks_boss_evil_elf%')
    if 'boss_evil_elf' not in s:
        out = []
        for l in s.split('\n'):
            out.append(l)
            if 'finalityunlocks_boss_grave_lord' in l:
                out.append(l.replace('grave_lord', 'evil_elf').replace('GRAVE LORD', 'EVIL ELF').replace('Grave Lord', 'Evil Elf'))
        s = '\n'.join(out)
    if s != o:
        shutil.copy2(f, f + '.bak-104'); st = os.stat(f); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
        print('TAB: ' + os.path.relpath(f, v) + ' - Grave Lord + Evil Elf lines now show Locked until unlocked'); done = True
    elif 'finalityunlocks_boss_' in s: print('TAB: already done'); done = True
if not done: print('TAB: Grave Lord line not found - send me the scoreboard part of TAB/config.yml')
PY2

# ---- launch announcement text + scoreboard styling
python3 - "$P" <<'PY3'
import sys, os, glob, re, shutil
v = sys.argv[1]
uc = v + '/FinalityUnlocks/config.yml'
if os.path.isfile(uc):
    s = open(uc, encoding='utf-8').read()
    if 'The season has begun' not in s:
        m = re.search(r'(\n  launch:\n(?:    .*\n)*?    lore: [^\n]*\n)', s)
        if m:
            s = s[:m.end()] + '    header: "&6&l✦ {name} &6&l✦"\n    subtitle: "&f&lThe season has begun!"\n    verb: "starts in"\n' + s[m.end():]
            st = os.stat(uc); open(uc, 'w', encoding='utf-8').write(s); os.chown(uc, st.st_uid, st.st_gid)
            print('Unlocks: launch now says "✦ Diamond SMP Launch ✦" (no "UNLOCKED:")')
CODE = re.compile(r'&#[0-9a-fA-F]{6}|&x(?:&[0-9a-fA-F]){6}|[&§][0-9a-fk-orA-FK-OR]|<[^<>]{1,40}>|\{#[0-9a-fA-F]{6}\}')
SMALL = dict(zip('ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'ᴀʙᴄᴅᴇꜰɢʜɪᴊᴋʟᴍɴᴏᴘǫʀꜱᴛᴜᴠᴡxʏᴢ'))
STYLE = {'grave_lord': ('GRAVE LORD', '&#B57CFF', None, 'THE PIT'), 'evil_elf': ('EVIL ELF', '&#4ADE80', '❄', 'WARZONE')}
for f in sorted(glob.glob(v + '/TAB/**/*.yml', recursive=True)):
    if '.bak' in f: continue
    lines = open(f, encoding='utf-8').read().split('\n'); ch = False
    for i, l in enumerate(lines):
        boss = next((b for b in STYLE if 'finalityunlocks_boss_' + b in l), None)
        if not boss: continue
        q = re.search(r'["\']', l)
        if not q: continue
        k = l.find('»')
        if k < 0: continue
        # start of the "»" part (include colour codes right before it)
        j = k
        while True:
            mm = None
            for m in CODE.finditer(l[:j]):
                if m.end() == j: mm = m
            if mm: j = mm.start()
            else: break
        left = l[q.end():j]
        vis = CODE.sub('', left).strip()
        if not vis: continue
        name, col, icon_override, place = STYLE[boss]
        small = any(c in vis for c in SMALL.values() if c not in 'x')
        icon = icon_override or vis.split()[0]
        label = ''.join(SMALL.get(c, c) for c in name) if small else name
        new_left = f'{col}{icon} {col}&l{label} '
        rest = l[j:]
        # location text after the placeholder: grey, right name
        pl = 'finalityunlocks_boss_' + boss
        a = rest.find(pl) + len(pl) + 1
        tail = rest[a:]
        tq = re.search(r'["\']\s*$', tail)
        tail_body = tail[:tq.start()] if tq else tail
        if CODE.sub('', tail_body).strip():
            pl_label = ''.join(SMALL.get(c, c) for c in place) if small else place
            tail_body = ' &8' + pl_label
        n = l[:q.end()] + new_left + rest[:a] + tail_body + (tail[tq.start():] if tq else '')
        if n != l:
            print('  ' + boss + ': ' + n.strip()); lines[i] = n; ch = True
    if ch:
        shutil.copy2(f, f + '.bak-105'); st = os.stat(f)
        open(f, 'w', encoding='utf-8').write('\n'.join(lines)); os.chown(f, st.st_uid, st.st_gid)
        print('TAB: Grave Lord (purple) + Evil Elf (green) lines restyled in ' + os.path.relpath(f, v))
PY3
echo "Done. Restart Diamond SMP (or start it)."
