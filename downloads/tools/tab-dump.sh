#!/usr/bin/env bash
# Read-only: prints Diamond's TAB header/footer lines (what the tab list shows). Changes nothing.
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins/TAB
for f in "$P"/config.yml "$P"/groups.yml "$P"/users.yml; do
  [ -f "$f" ] || continue
  echo "===== $(basename "$f")"
  python3 - "$f" <<'PY'
import sys, re
L = open(sys.argv[1], encoding='utf-8', errors='replace').read().split('\n'); on = False
for i, l in enumerate(L, 1):
    if re.match(r'^header-footer:', l): on = True
    elif on and re.match(r'^\S', l): on = False
    if on or '»' in l or 'koth' in l.lower(): print(f'{i:4}: {l[:220]}')
PY
done
