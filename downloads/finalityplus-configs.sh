#!/usr/bin/env bash
# Finality+ display on all 4 servers: TAB name colour + a CMI chat format, then prints the exact LuckPerms
# console commands for each server. Safe while servers run; backups next to each file (.bak-fplus).
set -u
V=/var/lib/pterodactyl/volumes
for s in 9b618852-57d9-4326-b2ae-506798142a97:SpearMace 71ff3aec-d103-4466-a9cd-58c06500b906:Diamond 7bf900c2-aa97-4fcf-a0a3-78d93c283de9:FFA 273057c1-36c0-4367-9a19-cbb3c3d42bb3:Hub; do
  P=$V/${s%%:*}/plugins; NAME=${s##*:}
  echo "=================== $NAME"
  python3 -I - "$P" "$NAME" <<'PY'
import os, re, sys, shutil
P, NAME = sys.argv[1:3]
PINK = '&#FF55FF'
# ---- TAB groups.yml: finalityplus = copy of finality with a pink name
t = os.path.join(P, 'TAB/groups.yml')
if os.path.exists(t):
    L = open(t, encoding='utf-8').read().split('\n')
    if 'finalityplus:' in L: print('✅ TAB: finalityplus already there')
    elif 'finality:' in L:
        s = L.index('finality:'); e = s + 1
        while e < len(L) and (L[e].strip() == '' or L[e].startswith(' ') or L[e].lstrip().startswith('#')): e += 1
        while e > s + 1 and L[e - 1].strip() == '': e -= 1
        blk = ['finalityplus:'] + [l.replace('&#00FFFF', PINK) for l in L[s + 1:e]]
        shutil.copy2(t, t + '.bak-fplus'); L[e:e] = blk
        open(t, 'w', encoding='utf-8').write('\n'.join(L)); print('✅ TAB: finalityplus added (pink name)')
    else: print('   TAB: no per-rank groups here (uses the LuckPerms prefix only) - nothing to add')
# ---- CMI chat: new chat group for Finality+ (copy of Finality's format with a pink name)
c = os.path.join(P, 'CMI/Settings/Chat.yml')
N = None
if os.path.exists(c):
    L = open(c, encoding='utf-8').read().split('\n')
    four = next((i for i, l in enumerate(L) if re.match(r"^\s+'?4'?:\s*'", l)), None)
    if four is None: print('❌ CMI chat: could not find chat group 4 (Finality)')
    else:
        ind = len(L[four]) - len(L[four].lstrip())
        ids, i = {}, four
        while i > 0 and (re.match(r"^\s{%d}'?\d+'?:" % ind, L[i - 1]) or L[i - 1].strip().startswith('#')): i -= 1
        j = i
        while j < len(L) and (re.match(r"^\s{%d}'?\d+'?:" % ind, L[j]) or L[j].strip().startswith('#')):
            m = re.match(r"^\s{%d}'?(\d+)'?:\s*(.*)$" % ind, L[j])
            if m: ids[int(m.group(1))] = (j, m.group(2))
            j += 1
        mine = [k for k, (_, v) in ids.items() if 'FINALITY+' in v or (PINK + '{displayName}') in v]
        if mine: N = mine[0]; print(f'✅ CMI chat: Finality+ already uses chat group {N}')
        else:
            N = max(ids) + 1
            fmt = L[four].split(':', 1)[1].strip().replace('&#00FFFF{displayName}', PINK + '{displayName}')
            shutil.copy2(c, c + '.bak-fplus')
            L.insert(ids[max(ids)][0] + 1, ' ' * ind + f"'{N}': {fmt}")
            open(c, 'w', encoding='utf-8').write('\n'.join(L)); print(f'✅ CMI chat: Finality+ = chat group {N} (pink name)')
# ---- the LuckPerms commands for this server's console
print(f'\n--- paste into the {NAME} console:')
cmds = ['lp creategroup finalityplus', 'lp group finalityplus setdisplayname Finality+', 'lp group finalityplus parent add finality',
        'lp group media setweight 8', 'lp group obsidian setweight 7', 'lp group emerald setweight 6', 'lp group finalityplus setweight 5',
        'lp group finalityplus meta setprefix 5 "&d&lFINALITY&f&l+ "',
        'lp group finalityplus permission set cmi.command.sethome.27 true', 'lp group finalityplus permission set playervaults.amount.6 true',
        'lp group finalityplus permission set cmi.fullserver.bypass true']
if N is not None: cmds += ['lp group finalityplus permission set cmi.chatgroup.4 false', f'lp group finalityplus permission set cmi.chatgroup.{N} true']
cmds += ['cmi reload', 'tab reload']
print('\n'.join(cmds))
PY
done
