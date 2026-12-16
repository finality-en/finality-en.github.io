#!/usr/bin/env bash
# Diamond fixes from the audit: mysteries off, boss pre-spawn regen back, helper mute 7d, test/debug modes off.
# Also prints CMI's WarzoneRegeneration schedule so Claude can see why the audit couldn't read it.
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
python3 - "$P" <<'PY'
import sys, os, re, shutil
p = sys.argv[1]
def edit(rel, fn, label):
    f = os.path.join(p, rel)
    if not os.path.isfile(f): print('  missing:', rel); return
    s = open(f, encoding='utf-8').read(); n = fn(s)
    if n != s:
        shutil.copy2(f, f + '.bak-fix4'); st = os.stat(f); open(f, 'w', encoding='utf-8').write(n); os.chown(f, st.st_uid, st.st_gid)
        print('  fixed:', label)
    else: print('  (no change)', label)
edit('FinalityUnlocks/config.yml', lambda s: re.sub(r'(?m)^(\s+mystery:)\s*true', r'\1 false', s), 'no mystery unlocks')
def prespawn(s):
    m = re.search(r'(?m)^schedule:\n((?:[ \t].*\n|\n)*)', s)
    if not m or 'cmi schedule WarzoneRegeneration' in m.group(1): return s
    body = m.group(1)
    body2 = re.sub(r'(?m)^(  pre-spawn:\n(?:    .*\n)*?    commands:)\s*\[\][^\n]*\n', r"\1 ['cmi schedule WarzoneRegeneration']\n", body, count=1)
    return s[:m.start(1)] + body2 + s[m.end(1):]
edit('FinalityBosses/config.yml', prespawn, 'boss spawns regen the warzone first again (only after launch - bosses are locked until then)')
def helper(s):
    s = re.sub(r'(helper:\s*\{[^}]*mute-max:\s*)[^,}\s]+', r'\g<1>7d', s)
    return re.sub(r'(?m)^(\s*helper:\n(?:\s+[^\n]*\n)*?\s+mute-max:)\s*\S+', r'\1 7d', s, count=1)
edit('FinalityBans/config.yml', helper, 'helpers can mute up to 7d (menu)')
for rel in ('FinalityPvP/config.yml', 'EconomyShopGUI-Premium/config.yml', 'FinalityItems/config.yml', 'Vulcan/config.yml', 'FastAsyncWorldEdit/config.yml'):
    edit(rel, lambda s: re.sub(r'(?m)^(\s*(?:test-mode|testmode|debug|debug-mode):)\s*true', r'\1 false', s, flags=re.I), rel.split('/')[0] + ' test/debug off')
print('===== CMI WarzoneRegeneration schedule (for Claude)')
L = open(os.path.join(p, 'CMI/Settings/Schedules.yml'), encoding='utf-8', errors='replace').read().split('\n')
for i, l in enumerate(L):
    if 'WarzoneRegeneration' in l:
        for x in L[max(0, i - 2): i + 10]: print('  ' + repr(x))
        break
else: print('  WarzoneRegeneration not found in the file')
PY
echo; echo "Done. Restart Diamond, then run the audit again."
