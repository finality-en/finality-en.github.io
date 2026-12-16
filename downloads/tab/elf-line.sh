#!/usr/bin/env bash
# Diamond: add an EVIL ELF line to the TAB scoreboard (copied from the Grave Lord line),
# and make locked bosses say "Locked" instead of "Not scheduled".
set -e
V=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$V" <<'PY'
import sys, os, re, glob, shutil
v = sys.argv[1]
# 1) TAB scoreboard line
done = False
for f in sorted(glob.glob(v + '/TAB/**/*.yml', recursive=True)):
    if f.endswith('.bak'): continue
    s = open(f, encoding='utf-8').read()
    if 'next_grave_lord' not in s: continue
    if 'next_evil_elf' in s:
        print('TAB: Evil Elf line already there (' + os.path.relpath(f, v) + ')'); done = True; continue
    lines = s.split('\n'); out = []
    for l in lines:
        out.append(l)
        if 'next_grave_lord' in l:
            n = l.replace('next_grave_lord', 'next_evil_elf')
            n = re.sub(r'GRAVE LORD', 'EVIL ELF', n)
            n = re.sub(r'Grave Lord', 'Evil Elf', n)
            n = re.sub(r'grave lord', 'evil elf', n)
            out.append(n)
            print('TAB: ' + os.path.relpath(f, v))
            print('   grave line: ' + l.strip())
            print('   new line  : ' + n.strip())
    shutil.copy2(f, f + '.bak-elf')
    open(f, 'w', encoding='utf-8').write('\n'.join(out)); done = True
if not done: print('TAB: could not find the Grave Lord line - send me the scoreboard part of TAB/config.yml')
# 2) "Not scheduled" -> "Locked"
f = v + '/FinalityBosses/config.yml'
s = open(f, encoding='utf-8').read()
n = re.sub(r"(?m)^(  none:\s*)['\"]&7Not scheduled['\"]", r"\1'&c&lLocked'", s)
if n != s:
    shutil.copy2(f, f + '.bak-elf'); open(f, 'w', encoding='utf-8').write(n)
    print('FinalityBosses: locked bosses now say Locked')
else:
    print('FinalityBosses: Not scheduled text already changed / not found')
PY
echo
echo "Done. In the Diamond console: fboss reload   then   tab reload"
