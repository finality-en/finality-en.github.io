#!/usr/bin/env python3
"""Clean join/leave messages on both servers:  [+] PlayerName  /  [-] PlayerName  (rank-coloured display name).
Turns on CMI's custom login + logout messages and sets the text in Translations/Locale_EN.yml. Backs up. Then: cmi reload"""
import re, shutil, time
JOIN = "'&8[&a+&8] &7[playerDisplayName]'"
QUIT = "'&8[&c-&8] &7[playerDisplayName]'"
ts = time.strftime('%Y%m%d-%H%M%S')
for name, v in {'SMP': '9b618852-57d9-4326-b2ae-506798142a97', 'FFA': '7bf900c2-aa97-4fcf-a0a3-78d93c283de9'}.items():
    C = f'/var/lib/pterodactyl/volumes/{v}/plugins/CMI'
    # config.yml: the two "Custom: ... Use:" switches (login + logout)
    f = C + '/config.yml'; s = open(f, encoding='utf-8').read(); shutil.copy2(f, f + '.bak-jq-' + ts)
    s, n = re.subn(r'(?m)(^\s+Custom:\n(?:\s+#.*\n)*\s+Use: )(true|false)(?=\n\s+#[^\n]*(?:login|logout|ServerSwitch|bungee))',
                   r'\g<1>true', s)
    if n < 2:   # fallback: any Custom/Use pair whose comment mentions custom login/logout message
        s, n = re.subn(r'(?m)(# If set to true, custom (?:login|logout) message will be used[^\n]*\n\s+Use: )(true|false)', r'\g<1>true', s)
    open(f, 'w', encoding='utf-8').write(s)
    # locale
    L = C + '/Translations/Locale_EN.yml'; t = open(L, encoding='utf-8').read(); shutil.copy2(L, L + '.bak-jq-' + ts)
    t = re.sub(r"(?m)^(\s+)LoginCustom:.*$", lambda m: f'{m.group(1)}LoginCustom: {JOIN}', t)
    if re.search(r'(?m)^\s+LogoutCustom:', t): t = re.sub(r"(?m)^(\s+)LogoutCustom:.*$", lambda m: f'{m.group(1)}LogoutCustom: {QUIT}', t)
    else: t = re.sub(r"(?m)^(\s+)LoginCustom:.*$", lambda m: m.group(0) + f'\n{m.group(1)}LogoutCustom: {QUIT}', t)
    open(L, 'w', encoding='utf-8').write(t)
    print(f'✅ {name}: custom join/leave on ({n} switch(es)) -', re.findall(r"(?m)^\s+Log(?:in|out)Custom:.*$", t))
print('Then type  cmi reload  on both servers.')
