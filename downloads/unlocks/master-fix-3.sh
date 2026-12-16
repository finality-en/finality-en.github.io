#!/usr/bin/env bash
# Diamond fix 3 (16 Dec): Unlocks 1.0.8 (double coins on bosses, XP + coin hotbar, no beds in Nether/End),
# store sale + Castle Raid schedules removed on every server, kit guide text, Finality-style KOTH.
# Usage: sudo H=<commit> bash master-fix-3.sh
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
JAR=FinalityUnlocks-1.0.8.jar
SHA=26a108f46065b199ed83b508e81423e196720805dc22635ba34771b6d1586b9a
B=/root/plugin-backup-diamond-$(date +%Y%m%d-%H%M)
mkdir -p "$B"
curl -fsSLo /tmp/$JAR "https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/unlocks/$JAR"
echo "$SHA  /tmp/$JAR" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityUnlocks-*.jar; do [ -e "$f" ] && mv "$f" "$B/" && echo "old $(basename "$f") -> $B"; done
install -m 644 -o "$U" -g "$G" /tmp/$JAR "$P/$JAR" && echo "installed $JAR"
python3 - <<'PY'
import os, re, glob, shutil
V = '/var/lib/pterodactyl/volumes/'
D = V + '71ff3aec-d103-4466-a9cd-58c06500b906/plugins'
SERVERS = {'SpearMace':'9b618852-57d9-4326-b2ae-506798142a97','Diamond':'71ff3aec-d103-4466-a9cd-58c06500b906',
           'FFA':'7bf900c2-aa97-4fcf-a0a3-78d93c283de9','Hub':'273057c1-36c0-4367-9a19-cbb3c3d42bb3'}
def save(f, s, tag='fix3'):
    shutil.copy2(f, f + '.bak-' + tag); st = os.stat(f)
    open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
import re
def sched_blocks(L):
    """CMI Schedules.yml blocks: (name, start, end, indent). Works whether schedules are top-level or under 'Schedules:'."""
    out = []
    for i, l in enumerate(L):
        m = re.match(r'^(\s*)([A-Za-z0-9_\-]+):\s*$', l)
        if not m: continue
        ind = len(m.group(1))
        j = i + 1
        while j < len(L) and (not L[j].strip() or L[j].lstrip().startswith('#')): j += 1
        if j >= len(L) or not re.match(r'^' + ' ' * (ind + 2) + r'Enabled:', L[j]): continue
        end = j
        while end < len(L):
            s = L[end]
            if s.strip() and not s.lstrip().startswith('#') and len(s) - len(s.lstrip()) <= ind and end > i: break
            end += 1
        out.append((m.group(2), i, end, ind))
    return out
def set_enabled(L, name, val):
    for n, a, b, ind in sched_blocks(L):
        if n == name:
            for j in range(a, b):
                if re.match(r'^' + ' ' * (ind + 2) + r'Enabled:', L[j]):
                    new = ' ' * (ind + 2) + 'Enabled: ' + ('true' if val else 'false')
                    if L[j] != new: L[j] = new; return True
    return False

print('===== CMI schedules: store sale + castle raid removed (all servers)')
bad = re.compile(r'\bsales?\b|discount|\d+\s?%\s?off|bundle|coupon|promo|last day|castle ?raid', re.I)
for name, vid in SERVERS.items():
    f = V + vid + '/plugins/CMI/Settings/Schedules.yml'
    if not os.path.isfile(f): print(f'  {name}: no CMI schedules'); continue
    L = open(f, encoding='utf-8').read().split('\n'); gone = []
    for n, a, b, ind in reversed(sched_blocks(L)):
        if n in ('StoreSale', 'CastleRaid') or bad.search('\n'.join(L[a:b])):
            del L[a:b]; gone.append(n)
    regen = name == 'Diamond' and set_enabled(L, 'WarzoneRegeneration', False)
    if gone or regen: save(f, '\n'.join(L))
    print(f'  {name}: removed ' + (', '.join(reversed(gone)) or 'nothing') + ('  | warzone regen OFF until launch' if regen else ''))
print('===== Kit guide')
for f in glob.glob(D + '/DeluxeMenus/gui_menus/*.yml'):
    s = open(f, encoding='utf-8').read()
    if 'Kits.yml' not in s: continue
    n = re.sub(r'(?m)^(\s*- ["\']?).*Kits\.yml.*?(["\']?)$', lambda m: m.group(1) + '&#94A3B8Get a higher rank at &#38BDF8/buy' + m.group(2), s)
    if n != s: save(f, n); print('  ' + os.path.basename(f) + ': "Kits are loaded from your CMI Kits.yml" -> "Get a higher rank at /buy"')
print('===== KOTH style')
G = '&#FFC145'
ac = D + '/AxKoth/config.yml'
if os.path.isfile(ac):
    s = open(ac, encoding='utf-8').read(); n = s
    n = re.sub(r"(?m)^prefix:.*$", "prefix: '" + G + "&lKOTH &8» '", n)
    n = re.sub(r"(?m)^capture-broadcast-every-seconds:.*$", "capture-broadcast-every-seconds: 30", n)
    if n != s: save(ac, n); print('  config: Finality prefix, capture updates every 30s instead of 5s')
am = D + '/AxKoth/messages.yml'
B = {'start': G + '⚔ &f%displayName% &7has started! &8(%timeLeft_formatted%)',
     'started-with-starter': G + '⚔ &f%displayName% &7was started by &f%starter%&7! &8(%timeLeft_formatted%)',
     'not-enough-players': '&7Not enough players online for &f%displayName%&7.',
     'stop': G + '⚔ &f%displayName% &7has been stopped. &8(%timeTaken_formatted%)',
     'capture-start': G + '⚔ &f%capturer% &7is capturing &f%displayName%&7! &8(%timeLeft_formatted%)',
     'capture-status': G + '⚔ &f%capturer% &7is still capturing &f%displayName%&7. &8(%timeLeft_formatted% left)',
     'capture-lost': G + '⚔ &f%capturer% &7lost &f%displayName%&7!',
     'captured': G + '&l⚔ &f%capturer% &7captured &f%displayName%&7! &8(%timeTaken_formatted%)',
     'out-of-time': G + '⚔ &f%displayName% &7ended with no winner.'}
if os.path.isfile(am):
    s = open(am, encoding='utf-8').read(); n = s
    for k, val in B.items(): n = re.sub(r"(?m)^(  " + re.escape(k) + r":).*$", lambda m: m.group(1) + " '" + val.replace("'", "''") + "'", n)
    if n != s: save(am, n); print('  messages: clean Finality-style KOTH chat messages')
HOLO = ["'" + G + "&l⚔ %displayName% ⚔'", "'&f%capturer% &8• " + G + "%timeLeft_formatted%'"]
SB = ["'&8&m                    '", "'" + G + "ʟᴏᴄᴀᴛɪᴏɴ'", "' &8▸ &f%x%, %y%, %z%'", "' '", "'" + G + "ᴄᴀᴘᴛᴜʀɪɴɢ'", "' &8▸ &f%capturer%'", "'  '",
      "'" + G + "ᴛɪᴍᴇ ʟᴇꜰᴛ'", "' &8▸ &f%timeLeft_formatted%'", "'&8&m                     '", "'&7ꜰɪɴᴀʟɪᴛʏᴍᴄ.ᴏʀɢ'"]
def set_list(s, section, key, items):
    m = re.search(r'(?m)^' + section + r':\n((?:[ \t].*\n|\n)*)', s)
    if not m: return s
    body = m.group(1)
    k = re.search(r'(?m)^(  ' + key + r':)\n((?:  - .*\n)*)', body)
    if not k: return s
    nb = body[:k.start()] + k.group(1) + '\n' + ''.join('  - ' + i + '\n' for i in items) + body[k.end():]
    return s[:m.start(1)] + nb + s[m.end(1):]
def set_key(s, section, key, val):
    m = re.search(r'(?m)^' + section + r':\n((?:[ \t].*\n|\n)*)', s)
    if not m: return s
    nb = re.sub(r'(?m)^(  ' + key + r':).*$', lambda x: x.group(1) + ' ' + val, m.group(1), count=1)
    return s[:m.start(1)] + nb + s[m.end(1):]
NAMES = {'koth.yml': 'KOTH', 'END.yml': 'End KOTH', 'mega.yml': 'Mega KOTH'}
for f in sorted(glob.glob(D + '/AxKoth/koths/*.yml')):
    s = open(f, encoding='utf-8').read(); n = s
    if os.path.basename(f) in NAMES: n = re.sub(r'(?m)^display-name:.*$', 'display-name: ' + NAMES[os.path.basename(f)], n, count=1)
    n = set_list(n, 'hologram', 'lines', HOLO)
    n = set_key(n, 'bossbar', 'name', "'" + G + "&l%displayName% &8• &f%capturer% &8• &7%timeLeft_formatted%'")
    n = set_key(n, 'bossbar', 'color', 'YELLOW')
    n = set_key(n, 'scoreboard', 'title', "'" + G + "&l⚔ %displayName%'")
    n = set_list(n, 'scoreboard', 'lines', SB)
    if n != s: save(f, n); print('  ' + os.path.basename(f) + ': hologram, boss bar and scoreboard restyled')
PY
echo
echo "Done. Restart Diamond. Type 'cmi reload' in SpearMace and the Hub."
