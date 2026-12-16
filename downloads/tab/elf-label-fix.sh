#!/usr/bin/env bash
# Diamond TAB: the Evil Elf line was copied from Grave Lord but kept the "GRAVE LORD" / "THE PIT" text. Fix the label.
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$P" <<'PY'
import sys, os, glob, re, shutil
v = sys.argv[1]
CODE = r'(?:&#[0-9a-fA-F]{6}|&x(?:&[0-9a-fA-F]){6}|[&§][0-9a-fk-orA-FK-OR]|<[^<>]{1,40}>|\{#[0-9a-fA-F]{6}\})*'
SMALL = dict(zip('ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'ᴀʙᴄᴅᴇꜰɢʜɪᴊᴋʟᴍɴᴏᴘǫʀꜱᴛᴜᴠᴡxʏᴢ'))
def styles(word):  # plain caps, small caps, title case
    return [word, ''.join(SMALL.get(c, c) for c in word), word.title()]
def swap(line, old, new):
    for o, n in zip(styles(old), styles(new)):
        pat = ''.join('(' + CODE + ')' + re.escape(ch) for ch in o)
        m = re.search(pat, line)
        if not m: continue
        codes = list(m.groups())
        out = ''.join((codes[i] if i < len(codes) else '') + ch for i, ch in enumerate(n))
        return line[:m.start()] + out + line[m.end():], True
    return line, False
hit = False
for f in sorted(glob.glob(v + '/TAB/**/*.yml', recursive=True)):
    if '.bak' in f: continue
    lines = open(f, encoding='utf-8').read().split('\n'); ch = False
    for i, l in enumerate(lines):
        if 'finalityunlocks_boss_evil_elf' not in l: continue
        hit = True
        n, a = swap(l, 'GRAVE LORD', 'EVIL ELF')
        n, b = swap(n, 'THE PIT', 'WARZONE')
        print('  before:', l.strip()); print('  after :', n.strip())
        if not a: print('  !! could not find the GRAVE LORD text in this line - paste me the "before" line')
        if n != l: lines[i] = n; ch = True
    if ch:
        shutil.copy2(f, f + '.bak-elflabel'); st = os.stat(f)
        open(f, 'w', encoding='utf-8').write('\n'.join(lines)); os.chown(f, st.st_uid, st.st_gid)
        print('saved ' + os.path.relpath(f, v))
if not hit: print('No Evil Elf line found in TAB - run the 1.0.4 update first.')
PY
echo "Then in the Diamond console: tab reload"
