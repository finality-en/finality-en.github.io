#!/bin/bash
# AxTrade: swap the "Money" (Vault) slot for CoinsEngine coins. Backs up both files. Then run: axtrade reload
P=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins/AxTrade
python3 - "$P" <<'PY'
import re,sys,shutil,time
P=sys.argv[1]; ts=time.strftime('%Y%m%d-%H%M%S')
g=P+'/guis.yml'; s=open(g,encoding='utf-8').read(); o=s
s,n1=re.subn(r'(?m)^(    currency: )Vault\s*$',r'\1CoinsEngine-coins',s)
s,n2=re.subn(r'(?m)^(    material: )GOLD_NUGGET\s*$',r'\1SUNFLOWER',s)
s,n3=re.subn(r"(?m)^(    name: ')&#00ffdd&lᴍᴏɴᴇʏ'",r"\1&#00ffdd&lᴄᴏɪɴꜱ'",s)
s,n4=re.subn(r"(&#00ffdd)%amount%\$'",r"\1%amount% ⛂'",s)
if s!=o: shutil.copy2(g,g+'.bak-'+ts); open(g,'w',encoding='utf-8').write(s)
print(f'✅ guis.yml: {n1} slot(s) -> CoinsEngine-coins, {n2} icon(s), {n3} name(s), {n4} lore line(s)')
c=P+'/currencies.yml'; s=open(c,encoding='utf-8').read(); o=s
# CoinsEngine only has "coins" here - drop the non-existent "money" entry so it doesn't error
s=re.sub(r'(  CoinsEngine:\n    register: true\n    enabled:\n    - currency-name: coins\n      name: coins\n)    - currency-name: money\n      name: money\n',r'\1',s)
if s!=o: shutil.copy2(c,c+'.bak-'+ts); open(c,'w',encoding='utf-8').write(s); print('✅ currencies.yml: removed CoinsEngine "money" entry')
PY
grep -n "currency: \|SUNFLOWER" $P/guis.yml
echo "Done - run: axtrade reload   (or restart). The trade menu's money slot now uses coins."
