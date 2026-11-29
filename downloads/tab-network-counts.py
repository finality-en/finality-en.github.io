#!/usr/bin/env python3
"""Adds 'FFA: x | SMP: y' (live player counts across the network) to the TAB footer on both servers.
Uses PlaceholderAPI's Bungee expansion (%bungee_ffa%, %bungee_smp%), which works through Velocity."""
import re, shutil, sys, time
VOLS = {'SMP': '9b618852-57d9-4326-b2ae-506798142a97', 'FFA': '7bf900c2-aa97-4fcf-a0a3-78d93c283de9'}
LINE = "&#FF0048&lFFA&7: &f%bungee_ffa% &8| &#00FFFF&lSMP&7: &f%bungee_smp%"
for name, v in VOLS.items():
    f = f'/var/lib/pterodactyl/volumes/{v}/plugins/TAB/config.yml'
    s = open(f, encoding='utf-8').read()
    if '%bungee_ffa%' in s: print(f'ℹ️  {name}: already has the counts'); continue
    hf = re.search(r'(?m)^header-footer:\n', s)
    if not hf: print(f'✘ {name}: no header-footer section'); continue
    ft = re.compile(r'(?m)^(\s+)footer:\s*\n').search(s, hf.end())
    if not ft: print(f'✘ {name}: no footer list'); continue
    ind = ft.group(1)
    nxt = re.match(r'(\s*)- ', s[ft.end():])
    item_ind = nxt.group(1) if nxt else ind + '  '
    q = "'" + LINE.replace("'", "''") + "'"
    s = s[:ft.end()] + f"{item_ind}- {q}\n" + s[ft.end():]
    shutil.copy2(f, f + '.bak-net-' + time.strftime('%Y%m%d-%H%M%S'))
    open(f, 'w', encoding='utf-8').write(s)
    print(f'✅ {name}: footer starts with  FFA: x | SMP: y')
print("Now in BOTH consoles:  papi ecloud download Bungee  then  papi reload  then  tab reload")
