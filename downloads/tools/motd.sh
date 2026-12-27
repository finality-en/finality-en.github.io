#!/usr/bin/env bash
# finalitymc.org server list text (MiniMOTD on Velocity). FFA and the icon are not touched.
#   bash motd.sh          countdown text for 1 January        MODE=live bash motd.sh   text for after the launch
set -uo pipefail
export MODE="${MODE:-soon}"
python3 - "${VOLS:-/var/lib/pterodactyl/volumes}/eab5802e-8119-4151-82d7-209c8df36f09/plugins/minimotd-velocity/main.conf" <<'PY' || exit 1
import os, re, shutil, sys, time
f = sys.argv[1]
def stop(m): print('❌ ' + m + ' Nothing was changed.'); sys.exit(1)
try: s = open(f, encoding='utf-8').read()
except OSError: stop('main.conf not found.')
# pixel widths of the Minecraft font, to centre the lines
W = {c: 6 for c in 'ABCDEFGHJKLMNOPQRSTUVWXYZabcdeghjmnopqrsuvwxyz0123456789/&+-'}; W.update({' ': 4, 'I': 4, 'i': 2, 'l': 3, 't': 4, 'f': 5, 'k': 5, '.': 2, ':': 2, "'": 2, '•': 5, '»': 7, '«': 7, 'ɪ': 4})
def width(t):
    n = 0; bold = False
    for p in re.split(r'(<[^>]*>)', t):
        if p in ('<bold>', '</bold>'): bold = p == '<bold>'
        elif not p.startswith('<'): n += sum(W.get(c, 6) + bold for c in p)
    return n
def centre(t):
    x = max(0, 130 - width(t) // 2); b = x % 4                       # normal space = 4, bold space = 5
    while x < b * 5: b -= 4
    return ' ' * ((x - b * 5) // 4) + ('<bold>' + ' ' * b + '</bold>' if b > 0 else '') + t
DOT = '  <dark_gray>•</dark_gray>  '
TOP = '<dark_gray>»</dark_gray>  <gradient:#FFFFFF:#8BE9FF:#2F9BFF><bold>FINALITY DIAMOND SMP</bold></gradient>  <dark_gray>«</dark_gray>'
gold = lambda t: f'<gradient:#FFF3B0:#FFB52E><bold>{t}</bold></gradient>'
if os.environ['MODE'] == 'live':
    L = [(TOP, gold('OUT NOW') + DOT + '<white>KOTH</white>' + DOT + '<white>Bosses</white>' + DOT + '<white>Classes</white>'),
         (TOP, gold('PLAY FREE') + DOT + '<#8BE9FF>discord.gg/finalitymc</#8BE9FF>')]
else:
    L = [(TOP, gold('LAUNCHING 1 JANUARY') + DOT + '<white>6PM UK</white> <gray>/</gray> <white>7PM EU</white>'),
         (TOP, gold('1 JANUARY') + DOT + '<#8BE9FF>discord.gg/finalitymc</#8BE9FF>')]
m = re.search(r'(?m)^([ \t]*)"?motds"?\s*[=:]?\s*\[', s) or stop('No motds list found.')
i, d, q = m.end(), 1, False
while i < len(s) and d:
    c = s[i]
    if c == '"' and s[i - 1] != '\\': q = not q
    elif not q: d += (c == '[') - (c == ']')
    i += 1
if d: stop('The motds list has no end.')
ic = re.search(r'(?m)^\s*"?icon"?\s*[=:]\s*"?([^"\n,]+?)"?\s*,?\s*$', s[m.start():i])
icon = f'        icon="{ic[1].strip()}"\n' if ic else ''
new = 'motds=[\n' + ',\n'.join('    {\n' + icon + f'        line1="{centre(a)}"\n        line2="{centre(b)}"\n    }}' for a, b in L) + '\n]'
b = f + '.bak-' + time.strftime('%Y%m%d-%H%M%S'); shutil.copy2(f, b); z = os.stat(f)
open(f + '.tmp', 'w', encoding='utf-8').write(s[:m.start()] + new + s[i:]); os.chmod(f + '.tmp', z.st_mode & 0o777); os.chown(f + '.tmp', z.st_uid, z.st_gid); os.replace(f + '.tmp', f)
for a, c in L: print('  ' + re.sub('<[^>]*>', '', centre(a)) + '\n  ' + re.sub('<[^>]*>', '', centre(c)) + '\n')
print('✅ Server list text changed (icon: ' + (ic[1].strip() if ic else 'none') + ')'); print('Undo: cp ' + b + ' ' + f)
PY
echo "➡ Now type this in the Velocity console: minimotd reload"
