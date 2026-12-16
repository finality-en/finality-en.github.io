#!/usr/bin/env bash
# Diamond master fix 16 Dec (evening): FinalityUnlocks 1.0.6 + configs (see the end of this file).
# Usage: sudo H=<commit> bash master-fix.sh   then restart Diamond.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
JAR=FinalityUnlocks-1.0.6.jar
SHA=f802acd6d4452dcc0b11f4df48eb45c63b3948fb1a91fdcc57fe5ac3f8e6ed89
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

# ---- 16 Dec evening fixes
python3 - "$P" <<'PY4'
import sys, os, glob, re, shutil
v = sys.argv[1]
def save(f, s, tag):
    shutil.copy2(f, f + '.bak-' + tag); st = os.stat(f)
    open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
def blocks(s):
    keys = list(re.finditer(r'(?m)^([A-Za-z0-9_\-]+):\s*$', s))
    for i, m in enumerate(keys):
        yield m.group(1), m.start(), (keys[i + 1].start() if i + 1 < len(keys) else len(s))
print('===== Unlocks config')
uc = v + '/FinalityUnlocks/config.yml'
fungal = None
for f in sorted(glob.glob(v + '/Nexo/items/**/*.yml', recursive=True)):
    s = open(f, encoding='utf-8', errors='replace').read()
    for k, a, b in blocks(s):
        if re.search(r'fungal', s[a:b], re.I) and re.search(r'elytra|glider', s[a:b], re.I): fungal = fungal or k
if os.path.isfile(uc):
    s = open(uc, encoding='utf-8').read(); o = s
    s = re.sub(r'(?m)^prefix:.*$', 'prefix: ""', s, count=1)
    if 'boss-locked-text' in s: s = re.sub(r'(?m)^boss-locked-text:.*$', 'boss-locked-text: "&cLocked"', s)
    else: s = s.replace('prefix: ""', 'prefix: ""\nboss-locked-text: "&cLocked"', 1)
    s = re.sub(r'(?m)^(    commands: \[kits, kit, kitpreview,)(?! kitopen)', r'\1 kitopen, ckitopen, "cmi kitopen",', s)
    s = re.sub(r'(?m)^(  mega_koth:\n    at: )"[^"]*"', r'\1"+7d8h1m"', s)
    s = re.sub(r'(  mega_koth:\n(?:    .*\n)*?    commands: )\[[^\n]*\]', r'\1["axkoth stop koth", "axkoth start mega"]', s)
    s = s.replace('lore: ["&7The dragon awaits. Top damagers win", "&7the special End elytras."]', 'lore: ["&7The dragon awaits. The top damagers win", "&7the &c&lFungal Drift Elytra&7."]')
    item = fungal or 'fungal_drift_elytra'
    s = re.sub(r'(?m)^(    [123]: )\{commands: \[[^\]]*\], text: "[^"]*"\}', r'\1{commands: ["nexo give {player} ' + item + r'"], text: "&c&lFungal Drift Elytra"}', s)
    if s != o: save(uc, s, 'fix'); print('  prefix off, kitopen locked, Mega KOTH set, dragon gives Fungal Drift Elytra (' + item + ')')
    if not fungal: print('  !! Fungal Drift Elytra not found in Nexo items - tell Claude its Nexo id')
print('===== Nexo: Demonic Hellfire Cleaver')
wf = None
for f in sorted(glob.glob(v + '/Nexo/items/**/*.yml', recursive=True)):
    if 'demonic_cleaver:' in open(f, encoding='utf-8', errors='replace').read(): wf = f
if wf:
    s = open(wf, encoding='utf-8').read()
    others = re.findall(r'attribute:\s*([A-Za-z_:.]+)', s)
    spd = 'ATTACK_SPEED'; dmg = 'ATTACK_DAMAGE'
    if any(x.lower() in ('minecraft:attack_speed', 'attack_speed') for x in others if 'GENERIC' not in x.upper()):
        sample = next(x for x in others if x.lower().endswith('attack_speed') and 'GENERIC' not in x.upper())
        spd = sample; dmg = sample[: -len('attack_speed')] + ('ATTACK_DAMAGE' if sample.isupper() else 'attack_damage')
    for k, a, b in blocks(s):
        if k != 'demonic_cleaver': continue
        blk = s[a:b]; n = blk
        n = re.sub(r'attribute:\s*GENERIC_ATTACK_DAMAGE', 'attribute: ' + dmg, n)
        n = re.sub(r'attribute:\s*GENERIC_ATTACK_SPEED', 'attribute: ' + spd, n)
        n = re.sub(r'(attribute: ' + re.escape(spd) + r'\n\s*amount:)\s*[-0-9.]+', r'\1 -2.4', n)
        n = re.sub(r'(?m)^  - <red><bold>⚔ PASSIVE:.*\n', '', n)
        n = re.sub(r'(?m)^  - <yellow><bold>⚡ PASSIVE:.*\n', '', n)
        n = re.sub(r"(?m)^(  - '')\n  - ''\n", r"\1\n", n)
        n = re.sub(r'(?m)^(  - <#ff3c7e>11 Attack Damage)\n', r'\1\n  - <#b036ff>1.6 Attack Speed\n', n) if '1.6 Attack Speed' not in n else n
        if n != blk:
            s = s[:a] + n + s[b:]; save(wf, s, 'fix'); print('  attack speed 1.6 (same as other swords), lore fixed (' + spd + ')')
        else: print('  already fixed')
print('===== Classes message')
for mf in glob.glob(v + '/finality-classes/messages.yml'):
    s = open(mf, encoding='utf-8').read(); n = s.replace('locked for {season}', 'locked for this season').replace('for {season}.', 'for this season.').replace('for {season}!', 'for this season!')
    if n != s: save(mf, n, 'fix'); print('  "This is locked for this season."')
print('===== CMI schedules: store sale off')
sc = v + '/CMI/Settings/Schedules.yml'
if os.path.isfile(sc):
    L = open(sc, encoding='utf-8').read().split('\n'); cur = None; out = []; changed = []
    words = re.compile(r'\bsale\b|discount|% ?off|bundle|coupon|promo', re.I)
    heads = [i for i, l in enumerate(L) if re.match(r'^  [A-Za-z0-9_\-]+:\s*$', l)]
    for n_, i in enumerate(heads):
        end = heads[n_ + 1] if n_ + 1 < len(heads) else len(L)
        name = L[i].strip()[:-1]; blk = '\n'.join(L[i:end])
        if name == 'StoreSale' or words.search(blk):
            for j in range(i, end):
                if re.match(r'^    Enabled:\s*true\s*$', L[j]): L[j] = '    Enabled: false'; changed.append(name)
    if changed: save(sc, '\n'.join(L), 'fix')
    print('  turned off:', ', '.join(changed) or 'nothing (already off)')
print('===== AxKoth Mega KOTH')
kf = v + '/AxKoth/koths/koth.yml'; mf = v + '/AxKoth/koths/mega.yml'
if os.path.isfile(kf) and not os.path.isfile(mf):
    s = open(kf, encoding='utf-8').read()
    s = re.sub(r'(?m)^display-name:.*$', 'display-name: Mega KOTH', s, count=1)
    s = re.sub(r'(?m)^(  capture-time-seconds:).*$', r'\1 180', s, count=1)
    s = re.sub(r'(?m)^reward-commands:\n(?:- .*\n)+', 'reward-commands:\n- challenge voucher give %player% koth_rewards 3\n- ac key give %player% finality 3\n- ac key give %player% relic 2\n- coins give %player% 2500\n', s, count=1)
    s = re.sub(r'(?m)^minimum-players:.*$', 'minimum-players: 0', s, count=1)
    open(mf, 'w', encoding='utf-8').write(s); st = os.stat(kf); os.chown(mf, st.st_uid, st.st_gid)
    print('  created koths/mega.yml (same zone as koth, 3 min capture, bigger rewards)')
elif os.path.isfile(mf): print('  koths/mega.yml already exists')
print('===== TAB header: KOTH / Grave Lord / Evil Elf / Warzone regen in one style')
CODE = r'(?:&#[0-9a-fA-F]{6}|&x(?:&[0-9a-fA-F]){6}|[&§][0-9a-fk-orA-FK-OR]|<#[0-9a-fA-F]{6}>|\{#[0-9a-fA-F]{6}\})'
TAG = r'(?:<[^<>]{1,60}>)'
SMALL = dict(zip('ABCDEFGHIJKLMNOPQRSTUVWXYZ', 'ᴀʙᴄᴅᴇꜰɢʜɪᴊᴋʟᴍɴᴏᴘǫʀꜱᴛᴜᴠᴡxʏᴢ'))
def forms(w): return [w, ''.join(SMALL.get(c, c) for c in w), w.title()]
def find_word(text, w):
    for i, f in enumerate(forms(w)):
        pat = (CODE + '*').join(re.escape(c) for c in f)
        m = re.search(pat, text)
        if m: return m, i
    return None, None
LINES = {'koth': ('KOTH', '&#FFC145', 'SPAWN'), 'grave': ('GRAVE LORD', '&#B57CFF', 'THE PIT'),
         'elf': ('EVIL ELF', '&#4ADE80', 'WARZONE'), 'regen': ('WARZONE REGEN', '&#FF6B6B', None)}
def kind(l):
    if '»' not in l: return None
    if 'boss_grave_lord' in l: return 'grave'
    if 'boss_evil_elf' in l: return 'elf'
    if re.search(r'regen', l, re.I): return 'regen'
    if re.search(r'koth', l, re.I) and 'boss_' not in l: return 'koth'
    return None
for f in sorted(glob.glob(v + '/TAB/**/*.yml', recursive=True)):
    if '.bak' in f: continue
    L = open(f, encoding='utf-8').read().split('\n')
    K = next((l for l in L if kind(l) == 'koth'), None)
    if not K or not any(kind(l) in ('grave', 'elf', 'regen') for l in L): continue
    km, kstyle = find_word(K, 'KOTH')
    if not km: print('  could not read the KOTH line:', K.strip()); continue
    kq = re.search(r'["\']', K)
    k_left = K[kq.end():km.start()]                 # colours / font tags / icon before the label
    k_right = K[km.end():]
    kph = re.search(r'%[^%\s]+%', k_right)
    pm, _ = find_word(k_right, 'SPAWN')
    ch = False
    for i, l in enumerate(L):
        t = kind(l)
        if not t: continue
        label, col, place = LINES[t]
        ph = re.search(r'%[^%\s]+%', l[l.find('»'):])
        if not ph or not kph: continue
        # own icon
        q = re.search(r'["\']', l); lm = l[q.end():l.find('»')]
        vis = re.sub(CODE + '|' + TAG, '', lm).strip()
        icon = '❄' if t == 'elf' else (vis.split()[0] if vis else '•')
        left = re.sub(CODE, col, k_left)
        masked = re.sub(CODE + '|' + TAG, lambda m: '\0' * len(m.group(0)), left)
        im = re.search(r'[^\s\0]', masked)
        if im: left = left[:im.start()] + icon + left[im.end():]
        lab = forms(label)[kstyle]
        right = k_right[:kph.start()] + ph.group(0) + k_right[kph.end():]
        if pm:
            off = len(ph.group(0)) - len(kph.group(0))
            a, b = pm.start() + off, pm.end() + off
            if place: right = right[:a] + forms(place)[kstyle] + right[b:]
            else:
                pre = re.search(r'\s*' + CODE + r'*\s*$', right[:a]); right = right[:pre.start()] + right[b:]
        new = K[:kq.end()] + left + lab + right
        if new != l: L[i] = new; ch = True; print('  ' + t + ': ' + new.strip())
    if ch: save(f, '\n'.join(L), 'fix'); print('  saved ' + os.path.relpath(f, v))
PY4
echo
echo "Done. Start (or restart) Diamond SMP."
