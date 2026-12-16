#!/usr/bin/env bash
# Diamond fix 2 (16 Dec): Unlocks 1.0.7 (only ops skip locks, no mysteries), bold tab-list labels, cleaver lore,
# and the store-sale broadcast removed from CMI on EVERY Finality server.
# Usage: sudo H=<commit> bash master-fix-2.sh
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
JAR=FinalityUnlocks-1.0.7.jar
SHA=a13d770d4352857ce32004235e60c7c88af88fe6a2ba78d730a4310166832315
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
def save(f, s, tag='fix2'):
    shutil.copy2(f, f + '.bak-' + tag); st = os.stat(f)
    open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
# Unlocks: no mysteries
uc = D + '/FinalityUnlocks/config.yml'
if os.path.isfile(uc):
    s = open(uc, encoding='utf-8').read(); n = re.sub(r'(?m)^(    mystery:) true', r'\1 false', s)
    if n != s: save(uc, n); print('Unlocks: no more ??? mysteries in /unlocks')
# Tab list: bold (large) labels for KOTH + bosses
for f in glob.glob(D + '/TAB/config.yml'):
    L = open(f, encoding='utf-8').read().split('\n'); ch = False
    for i, l in enumerate(L):
        if ' &8» ' not in l or not re.search(r'koth|finalityunlocks_boss_|finalitybosses_', l, re.I): continue
        m = re.match(r"^(\s*- ['\"])(&#[0-9a-fA-F]{6})(\S+ )(?!&)(.*)$", l)
        if m:
            L[i] = m.group(1) + m.group(2) + m.group(3) + m.group(2) + '&l' + m.group(4); ch = True
            print('  tab: ' + L[i].strip())
    if ch: save(f, '\n'.join(L)); print('Tab list: KOTH / Grave Lord / Evil Elf / Warzone Regen labels are now large (bold)')
# Demonic Hellfire Cleaver: no attack speed lore line
for f in glob.glob(D + '/Nexo/items/**/*.yml', recursive=True):
    s = open(f, encoding='utf-8').read()
    if '1.6 Attack Speed' in s:
        save(f, re.sub(r"(?m)^  - <#b036ff>1\.6 Attack Speed\n", '', s)); print('Cleaver: removed the "1.6 Attack Speed" lore line')
# Store sale broadcasts: remove from CMI on every server
servers = {'SpearMace':'9b618852-57d9-4326-b2ae-506798142a97','Diamond':'71ff3aec-d103-4466-a9cd-58c06500b906',
           'FFA':'7bf900c2-aa97-4fcf-a0a3-78d93c283de9','Hub':'273057c1-36c0-4367-9a19-cbb3c3d42bb3'}
words = re.compile(r'\bsales?\b|discount|\d+\s?%\s?off|bundle|coupon|promo|last day', re.I)
for name, vid in servers.items():
    f = V + vid + '/plugins/CMI/Settings/Schedules.yml'
    if not os.path.isfile(f): print(name + ': no CMI schedules'); continue
    L = open(f, encoding='utf-8').read().split('\n')
    heads = [i for i, l in enumerate(L) if re.match(r'^  [A-Za-z0-9_\-]+:\s*$', l)]
    cut = []; gone = []
    for n_, i in enumerate(heads):
        end = heads[n_ + 1] if n_ + 1 < len(heads) else len(L)
        key = L[i].strip()[:-1]
        if key == 'StoreSale' or words.search('\n'.join(L[i:end])):
            cut.append((i, end)); gone.append(key)
    for i, end in reversed(cut): del L[i:end]
    if gone: save(f, '\n'.join(L)); print(name + ': removed sale schedules: ' + ', '.join(gone))
    else: print(name + ': no sale schedules left')
    t = V + vid + '/plugins/CMI/CustomText/buy.txt'
    if os.path.isfile(t):
        s = open(t, encoding='utf-8').read()
        n = re.sub(r'&a\$[\d.]+(/£[\d.]+)?\s*&8\(\d+%\s*OFF!?\)\s*', '', s.replace('VIP SALE', 'VIP')).replace('&7➜ &7| ', '&7➜ ')
        if n != s: save(t, n); print(name + ': /buy text - sale wording removed')
PY
echo
echo "Done. Restart Diamond. Type 'cmi reload' in SpearMace, FFA and the Hub."
