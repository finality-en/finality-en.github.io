#!/usr/bin/env bash
# Turn off every CMI schedule that advertises a sale/discount, and remove the sale wording from CMI /buy text.
# Backs up every file it changes (.bak-sales2). Touches nothing else.
python3 - <<'PY'
import os, re, shutil
servers = {'SpearMace':'9b618852-57d9-4326-b2ae-506798142a97','Diamond':'71ff3aec-d103-4466-a9cd-58c06500b906',
           'FFA':'7bf900c2-aa97-4fcf-a0a3-78d93c283de9','Hub':'273057c1-36c0-4367-9a19-cbb3c3d42bb3'}
ad = re.compile(r'\bsales?\b|discount|\d+\s?%\s?off|coupon|promo|&m\$|only\s*\$|now\s*\$|bundle', re.I)
try:
    import yaml
except Exception:
    yaml = None
for name, vid in servers.items():
    base = f'/var/lib/pterodactyl/volumes/{vid}/plugins/CMI'
    print(f'===== {name}')
    f = base + '/Settings/Schedules.yml'
    if os.path.isfile(f):
        s = open(f, encoding='utf-8').read()
        # which schedules advertise a sale?
        bad, good = [], []
        if yaml:
            data = yaml.safe_load(s) or {}
            sch = data.get('Schedules', data) if isinstance(data, dict) else {}
            for k, v in (sch or {}).items():
                (bad if ad.search(str(v)) else good).append(str(k))
        lines = s.split('\n'); changed = []
        # schedule headers = keys indented exactly 2 spaces under Schedules
        heads = [i for i, l in enumerate(lines) if re.match(r'^  [^ #\-\'"][^:]*:\s*$', l)]
        for n, i in enumerate(heads):
            key = lines[i].strip()[:-1].strip('\'"')
            end = heads[n + 1] if n + 1 < len(heads) else len(lines)
            block = '\n'.join(lines[i:end])
            hit = key in bad if yaml else bool(ad.search(block))
            if not hit: continue
            for j in range(i + 1, end):
                if re.match(r'^    Enabled:\s*true\s*$', lines[j], re.I):
                    lines[j] = lines[j].replace('true', 'false').replace('True', 'false'); changed.append(key)
        if not yaml:
            good = [lines[i].strip()[:-1] for i in heads if lines[i].strip()[:-1] not in changed]
        if changed:
            shutil.copy2(f, f + '.bak-sales2'); open(f, 'w', encoding='utf-8').write('\n'.join(lines))
        print('  schedules turned OFF :', ', '.join(changed) if changed else 'none needed (already off)')
        print('  sale schedules found :', ', '.join(bad) if yaml else '(no PyYAML - text check used)')
        print('  left alone           :', ', '.join(k for k in good if k not in changed) or '-')
    else:
        print('  no CMI schedules')
    t = base + '/CustomText/buy.txt'
    if os.path.isfile(t):
        s = open(t, encoding='utf-8').read()
        n = s.replace('VIP SALE', 'VIP')
        n = re.sub(r'&a\$[\d.]+(/£[\d.]+)?\s*&8\(\d+%\s*OFF!?\)\s*', '', n)
        n = n.replace('&7➜ &7| ', '&7➜ ')
        if n != s:
            shutil.copy2(t, t + '.bak-sales2'); open(t, 'w', encoding='utf-8').write(n)
            print('  /buy text: sale wording removed')
PY
echo
echo "Done. Type 'cmi reload' in SpearMace, Diamond and Hub."
