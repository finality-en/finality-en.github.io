#!/usr/bin/env bash
# Diamond: Mega KOTH moves to Fri 15 Jan 20:00 (after the End fight), lasts at most 55 min (ends before the 21:00 KOTH).
# Usage: sudo bash mega-koth-move.sh   then restart Diamond.
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$P" <<'PY'
import sys, re, os, shutil
p = sys.argv[1]
def save(f, s):
    shutil.copy2(f, f + '.bak-mega'); st = os.stat(f); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
uc = p + '/FinalityUnlocks/config.yml'
s = open(uc, encoding='utf-8').read(); o = s
s = re.sub(r'(\n  mega_koth:\n    at: )"[^"]*"[^\n]*', r'\1"+27d7h"          # Fri 15 Jan, 20:00 - after the End fight', s)
s = re.sub(r'(\n  mega_koth:\n(?:    .*\n)*?    commands: )\[[^\n]*\]', r'\1["axkoth start mega"]', s)
s = re.sub(r'(\n  mega_koth:\n(?:    .*\n)*?    lore: )\[[^\n]*\]', r'\1["&7The season finale KOTH. Even better rewards."]', s)
if s != o: save(uc, s); print('Unlocks: Mega KOTH now Fri 15 Jan 20:00')
else: print('Unlocks: already moved')
mf = p + '/AxKoth/koths/mega.yml'
if os.path.isfile(mf):
    s = open(mf, encoding='utf-8').read(); n = re.sub(r'(?m)^(  max-time-seconds:).*$', r'\1 3300', s, count=1)
    if n != s: save(mf, n); print('Mega KOTH: max 55 min (done before the 21:00 KOTH)')
else: print('!! AxKoth/koths/mega.yml missing - run master-fix first')
PY
