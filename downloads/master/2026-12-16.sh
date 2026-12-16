#!/usr/bin/env bash
# 16 Dec master update (game box): 1) FinalityUnlocks 1.0.1 kit fix on Diamond  2) CMI schedules about sales/discounts OFF on every server
# Usage: sudo H=<commit> bash 2026-12-16.sh
set -e
H=${H:?set H to the commit}
echo "===== 1) FinalityUnlocks 1.0.1 (Diamond)"
curl -fsSLo /tmp/update-101.sh "https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/unlocks/update-101.sh"
echo "cee3e22a1c937a605a805945a4f3c9ad6cbf05d34b1f24a3a16cd75b94f5762f  /tmp/update-101.sh" | sha256sum -c
H=$H bash /tmp/update-101.sh
echo
echo "===== 2) CMI schedules about sales / discounts -> off"
for s in SpearMace:9b618852-57d9-4326-b2ae-506798142a97 Diamond:71ff3aec-d103-4466-a9cd-58c06500b906 FFA:7bf900c2-aa97-4fcf-a0a3-78d93c283de9 Hub:273057c1-36c0-4367-9a19-cbb3c3d42bb3; do
  F=/var/lib/pterodactyl/volumes/${s#*:}/plugins/CMI/Settings/Schedules.yml
  echo "-- ${s%%:*}"
  [ -f "$F" ] || { echo "   no CMI Schedules.yml"; continue; }
  cp -p "$F" "$F.bak-sales"
  python3 - "$F" <<'PY'
import sys, re
p = sys.argv[1]
lines = open(p, encoding='utf-8', errors='replace').read().split('\n')
words = ['sale', 'discount', '% off', '%off', 'coupon', 'promo code', 'percent off']
# schedule blocks = keys indented 2 spaces under the top-level "Schedules:" key
blocks, cur, inside = [], None, False
for i, l in enumerate(lines):
    if re.match(r'^\S', l):
        inside = l.strip().lower().startswith('schedules:'); cur = None; continue
    if inside and re.match(r'^  [^ #][^:]*:\s*$', l):
        cur = [l.strip()[:-1], i, i]; blocks.append(cur); continue
    if cur: cur[2] = i
changed, kept = [], []
for name, a, b in blocks:
    text = '\n'.join(lines[a:b + 1]).lower()
    if any(w in text for w in words):
        for j in range(a, b + 1):
            if re.match(r'^    Enabled:\s*true\s*$', lines[j], re.I):
                lines[j] = re.sub(r'true', 'false', lines[j], flags=re.I)
        changed.append(name)
    else:
        kept.append(name)
open(p, 'w', encoding='utf-8').write('\n'.join(lines))
print('   turned OFF:', ', '.join(changed) if changed else 'none (no schedule mentions a sale)')
print('   left on   :', ', '.join(kept) if kept else '-')
PY
done
echo
echo "Done. Next: restart Diamond (Unlocks update), and type 'cmi reload' in SpearMace, FFA and Hub."
