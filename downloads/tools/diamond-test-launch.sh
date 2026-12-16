#!/usr/bin/env bash
# Diamond SMP TEST launch (Finality Unlocks) - run while Diamond is STOPPED, then start it.
#   sudo T=19:12 bash diamond-test-launch.sh   -> test launch today at T (UK time); no Discord posts; warzone regen can't run
#   sudo RESTORE=1 bash diamond-test-launch.sh -> back to the real launch Sat 19 Dec 13:00 (run before the real launch)
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
T="${T:-19:12}" RESTORE="$RESTORE" python3 - "$P" <<'PY'
import os, re, sys, shutil, datetime
from zoneinfo import ZoneInfo
pl = sys.argv[1]; restore = os.environ.get('RESTORE') == '1'
uk = ZoneInfo('Europe/London'); now = datetime.datetime.now(uk)
def edit(path, fn, label):
    if not os.path.isfile(path): print('  missing:', os.path.relpath(path, pl)); return
    s = open(path, encoding='utf-8').read(); n = fn(s)
    if n != s:
        shutil.copy2(path, path + ('.bak-restore' if restore else '.bak-test'))
        open(path, 'w', encoding='utf-8').write(n); st = os.stat(pl); os.chown(path, st.st_uid, st.st_gid)
        print('  ' + label)
    else: print('  (no change) ' + label)
REGEN = ('    config-set:   # warzone regen stays off until launch\n'
         '      - {plugin: CMI, file: Settings/Schedules.yml, path-ends-with: "WarzoneRegeneration.Enabled", unlocked: true, locked: false}\n'
         '    after-config: ["cmi reload"]\n')
uc = pl + '/FinalityUnlocks/config.yml'; bc = pl + '/FinalityBosses/config.yml'; sc = pl + '/CMI/Settings/Schedules.yml'
if not restore:
    h, m = map(int, os.environ['T'].split(':'))
    when = now.replace(hour=h, minute=m, second=0, microsecond=0)
    if when <= now + datetime.timedelta(minutes=1):
        when = (now + datetime.timedelta(minutes=3)).replace(second=0, microsecond=0)
        print(f'  {os.environ["T"]} is too close/past - using {when:%H:%M} instead')
    L = when.strftime('%Y-%m-%d %H:%M')
    def u(s):
        s = re.sub(r'(?m)^launch:.*$', f'launch: "{L}"', s, count=1)
        s = re.sub(r'(?m)^(  webhook:).*$', r'\1 ""', s, count=1)
        s = re.sub(r'(?m)^(  channel-id:).*$', r'\1 ""', s, count=1)
        s = re.sub(r'(\n  launch:\n(?:    .*\n)*?    commands: )\[[^\n\]]*\]', r'\1[]', s)
        return s.replace(REGEN, '')
    edit(uc, u, f'Unlocks: TEST launch {L} UK, no Discord posts, whitelist stays ON, launch will NOT turn warzone regen on')
    edit(bc, lambda s: re.sub(r"(?m)^(discord:\n  enabled:) true", r"\1 false", s).replace("commands: ['cmi schedule WarzoneRegeneration']", "commands: []  # TEST: was ['cmi schedule WarzoneRegeneration']"),
         'Bosses: Discord posts OFF, boss spawns will NOT run warzone regen')
    edit(sc, lambda s: re.sub(r'(?m)^(  WarzoneRegeneration:\n(?:    (?!Enabled).*\n)*?    Enabled:) true', r'\1 false', s), 'CMI: warzone regen schedule OFF')
    print(f'\nStart Diamond now. Unlocks launches at {when:%H:%M}.')
else:
    def u(s):
        s = re.sub(r'(?m)^launch:.*$', 'launch: "2026-12-19 13:00"', s, count=1)
        s = re.sub(r'(?m)^(  channel-id:).*$', r'\1 "1578837181349503048"', s, count=1)
        s = re.sub(r'(\n  launch:\n(?:    .*\n)*?    commands: )\[[^\n\]]*\]', r'\1["whitelist off"]', s)
        if 'WarzoneRegeneration' not in s:
            m = re.search(r'(\n  launch:\n(?:    .*\n)*?    commands: \[[^\n]*\][^\n]*\n)', s)
            if m: s = s[:m.end()] + REGEN + s[m.end():]
        return s
    edit(uc, u, 'Unlocks: real launch Sat 19 Dec 13:00 - whitelist OFF + warzone regen ON at launch, posts go to the Unlocks Discord channel')
    edit(bc, lambda s: re.sub(r"(?m)^(discord:\n  enabled:) false", r"\1 true", s).replace("commands: []  # TEST: was ['cmi schedule WarzoneRegeneration']", "commands: ['cmi schedule WarzoneRegeneration']"),
         'Bosses: Discord posts back ON, boss spawns run warzone regen again')
    print('\nAlso wipe test progress: Unlocks does it by itself at launch. Restart Diamond.')
PY
