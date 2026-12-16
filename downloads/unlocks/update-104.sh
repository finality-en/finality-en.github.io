#!/usr/bin/env bash
# FinalityUnlocks 1.0.4 for Diamond: /unlocks admin unlock|lock <id|all>, bosses show Locked on the scoreboard, + everything from 1.0.2/1.0.3.
# Usage: sudo H=<commit> bash update-104.sh   then restart Diamond.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
JAR=FinalityUnlocks-1.0.4.jar
SHA=e9ad8be9cfefd6bf038dde2a97dfeb8ef71c412d7a3569d446d08c7c07091d2c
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
echo "Done. Restart Diamond SMP (or start it)."
