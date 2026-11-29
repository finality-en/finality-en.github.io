#!/usr/bin/env python3
"""Puts 'FFA: x | SMP: y' in the footer players actually see (designs -> default), on both servers.
Removes the copy that went into the example design. Backs up both TAB configs."""
import re, shutil, time
VOLS = {'SMP': '9b618852-57d9-4326-b2ae-506798142a97', 'FFA': '7bf900c2-aa97-4fcf-a0a3-78d93c283de9'}
LINE = "'&#FF0048&lFFA&7: &f%bungee_ffa% &8| &#00FFFF&lSMP&7: &f%bungee_smp%'"
for name, v in VOLS.items():
    f = f'/var/lib/pterodactyl/volumes/{v}/plugins/TAB/config.yml'
    s = open(f, encoding='utf-8').read(); o = s
    s = re.sub(r'(?m)^[ \t]*- .*%bungee_ffa%.*\n', '', s)                     # drop wherever it was
    hf = re.search(r'(?m)^header-footer:\n', s)
    end = re.compile(r'(?m)^\S').search(s, hf.end()) if hf else None
    sec_end = end.start() if end else len(s)
    d = re.compile(r'(?m)^(\s+)default:\s*\n').search(s, hf.end() if hf else 0, sec_end)
    if not d: d_start = hf.end() if hf else 0
    else: d_start = d.end()
    ft = re.compile(r'(?m)^(\s+)footer:\s*\n').search(s, d_start, sec_end)
    if not ft: print(f'✘ {name}: no footer found - nothing changed'); continue
    items = list(re.compile(r'(?m)^(\s+)- (.*)\n').finditer(s, ft.end(), sec_end))
    run = []
    for m in items:                       # the footer's own list items (contiguous)
        if run and m.start() != run[-1].end(): break
        if not run and m.start() != ft.end(): break
        run.append(m)
    if not run: print(f'✘ {name}: footer list is empty/odd - nothing changed'); continue
    ind = run[0].group(1)
    dl = next((m for m in run if re.search(r'%statistic_deaths%|Deaths', m.group(2))), None)
    if dl: pos = dl.end()                                                         # straight under Deaths
    else:
        divs = [m for m in run if '━' in m.group(2) or '&m' in m.group(2)]
        pos = divs[-1].start() if divs else run[-1].start() if run[-1].group(2).strip("' ") == '' else run[-1].end()
    s = s[:pos] + f'{ind}- {LINE}\n' + s[pos:]
    if s != o:
        shutil.copy2(f, f + '.bak-net2-' + time.strftime('%Y%m%d-%H%M%S')); open(f, 'w', encoding='utf-8').write(s)
    print(f'✅ {name}: footer now:'); [print('    ' + l) for l in re.compile(r'(?m)^\s+- .*$').findall(s, ft.end(), ft.end() + 1200)[:len(run) + 1]]
print('Then: tab reload on the FFA; restart the SMP (loads the bungee placeholders + fixes the KOTH line)')
