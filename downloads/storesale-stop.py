#!/usr/bin/env python3
"""Turns the CMI StoreSale schedule off for good: Enabled: false in Schedules.yml, then 'cmi reload' in the SMP
console (sent through Docker, same as typing it in the panel). Run by a one-off timer (storesale-stop-at.sh)."""
import re, shutil, socket, sys, time
SMP = '9b618852-57d9-4326-b2ae-506798142a97'
f = f'/var/lib/pterodactyl/volumes/{SMP}/plugins/CMI/Settings/Schedules.yml'
s = open(f, encoding='utf-8').read()
m = re.search(r'(?ms)^StoreSale:\n.*?(?=^[A-Za-z0-9_]+:|\Z)', s)
if not m: sys.exit('no StoreSale schedule')
b = re.sub(r'(?m)^  Enabled: true$', '  Enabled: false', m.group(0), count=1)
if b != m.group(0):
    shutil.copy2(f, f + '.bak-' + time.strftime('%Y%m%d-%H%M%S'))
    open(f, 'w', encoding='utf-8').write(s[:m.start()] + b + s[m.end():])
print('StoreSale: Enabled: false')

def console(cmd):  # write to the server console (container stdin), like the panel does
    sock = socket.socket(socket.AF_UNIX); sock.settimeout(10); sock.connect('/var/run/docker.sock')
    sock.sendall((f'POST /containers/{SMP}/attach?stream=1&stdin=1 HTTP/1.1\r\nHost: docker\r\n'
                  'Connection: Upgrade\r\nUpgrade: tcp\r\nContent-Length: 0\r\n\r\n').encode())
    head = sock.recv(4096).decode(errors='ignore')
    if ' 101 ' not in head.split('\r\n')[0] and ' 200 ' not in head.split('\r\n')[0]: raise RuntimeError(head.split('\r\n')[0])
    sock.sendall((cmd + '\n').encode()); time.sleep(1); sock.close()
try:
    console('cmi reload'); print("sent 'cmi reload' to the SMP console - StoreSale stopped")
except Exception as e:
    print(f"couldn't reach the SMP console ({e}) - it stops on the next restart, or type 'cmi reload'")
