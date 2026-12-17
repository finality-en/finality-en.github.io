#!/usr/bin/env bash
# Diamond: /ke opens the /effects menu too (the menu's Kill Effects button uses /killeffects, so no loop). Then: dm reload, unlocks admin reload
set -e
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
M=$P/DeluxeMenus/gui_menus/finality_effects.yml
curl -fsSLo /tmp/finality_effects.yml https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:?set H}/downloads/effects/finality_effects.yml && echo "404b4f2fb819bf2e1fa27d43ca6a90cab47ef596ccbb8ad500d76f1d01846b40  /tmp/finality_effects.yml" | sha256sum -c
install -m 644 -o $(stat -c %u $M) -g $(stat -c %g $M) /tmp/finality_effects.yml $M && echo "  menu: Kill Effects button now runs /killeffects"
python3 - "$P/FinalityUnlocks/config.yml" <<'PY'
import re, sys, shutil, os
f = sys.argv[1]; s = open(f, encoding='utf-8').read()
if not re.search(r'(?m)^  ke:\s', s):
    s = re.sub(r'(?m)^menu-commands:\n', 'menu-commands:\n  ke: "dm open finality_effects {player}"\n', s, count=1)
    shutil.copy2(f, f + '.bak-ke'); st = os.stat(f); open(f, 'w', encoding='utf-8').write(s); os.chown(f, st.st_uid, st.st_gid)
print('  Unlocks: /ke opens the /effects menu')
PY
echo "Done. In the Diamond console: dm reload   then   unlocks admin reload"
