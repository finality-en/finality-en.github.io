#!/bin/bash
# Finality FFA rank sync: SMP rank looks + rank holders -> FFA (never permissions). Restart the FFA after.
set -e
S=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads/ranksync}
T=$(mktemp -d)
for x in "FinalityRankSync-1.0.0.jar c6a6feb3de59484bea95cb91a5cfb88b8f8914db5efdbcd82d8a5d6633926d85" "rank-sync.py c32579d346b664ef3bcf6f54d3fbcfc1708df7ba9343f4a3f1887a19a494ba81"; do set -- $x; curl -fsSL "$R/$1" -o "$T/$1" && echo "$2  $T/$1" | sha256sum -c --quiet - || { echo "❌ $1 download/checksum failed - nothing changed"; exit 1; }; done
cp "$T/FinalityRankSync-1.0.0.jar" $F/plugins/ && chown --reference=$F/plugins $F/plugins/FinalityRankSync-1.0.0.jar && echo "✅ FinalityRankSync installed on the FFA"
mkdir -p $F/plugins/FinalityRankSync && chown --reference=$F/plugins $F/plugins/FinalityRankSync
mkdir -p /usr/local/lib/finality && install -m 755 "$T/rank-sync.py" /usr/local/lib/finality/rank-sync.py
echo '*/2 * * * * root /usr/bin/python3 /usr/local/lib/finality/rank-sync.py -q >> /var/log/finality-rank-sync.log 2>&1' > /etc/cron.d/finality-rank-sync
echo "✅ host job: every 2 minutes (log: /var/log/finality-rank-sync.log)"
python3 /usr/local/lib/finality/rank-sync.py
# --- FFA TAB: add any SMP ranks it's missing (same name colour, plain name) + same tab order
python3 - $S/plugins/TAB $F/plugins/TAB <<'PY'
import re,sys,shutil,time
S,F=sys.argv[1],sys.argv[2]; ts=time.strftime('%Y%m%d-%H%M%S')
sg=open(S+'/groups.yml',encoding='utf-8').read(); fg=open(F+'/groups.yml',encoding='utf-8').read(); o=fg
have=set(re.findall(r'(?m)^([A-Za-z0-9_]+):',fg))
for name,body in re.findall(r'(?m)^([a-z0-9_]+):\n((?:  .*\n)+)',sg):
    if name in have or name in ('per-world',): continue
    m=re.search(r"customtabname: '([^%']*)%",body); col=m.group(1) if m else ''
    fg=fg.rstrip('\n')+f'\n\n{name}:\n  tabprefix: "%luckperms-prefix%&r"\n  tagprefix: "%finalityffa_ranktag%%luckperms-prefix%"\n  customtabname: "{col}%cmi_user_name%"\n  tabsuffix: "%luckperms-suffix%"\n  tagsuffix: "%luckperms-suffix%%finalityffa_elotag%"\n'
    print('✅ FFA TAB: added',name)
if fg!=o: shutil.copy2(F+'/groups.yml',F+f'/groups.yml.bak-ranksync-{ts}'); open(F+'/groups.yml','w',encoding='utf-8').write(fg)
sc=open(S+'/config.yml',encoding='utf-8').read(); fc=open(F+'/config.yml',encoding='utf-8').read()
m=re.search(r'(?m)^(\s*- GROUPS:.*)$',sc); n=re.search(r'(?m)^(\s*- GROUPS:.*)$',fc)
if m and n and m.group(1).strip()!=n.group(1).strip():
    shutil.copy2(F+'/config.yml',F+f'/config.yml.bak-ranksync-{ts}')
    fc=fc[:n.start(1)]+n.group(1)[:len(n.group(1))-len(n.group(1).lstrip())]+m.group(1).strip()+fc[n.end(1):]
    open(F+'/config.yml','w',encoding='utf-8').write(fc); print('✅ FFA TAB: tab order =',m.group(1).strip())
elif not n: print('⚠️  FFA TAB has no GROUPS sorting line - tab order unchanged')
else: print('ℹ️  FFA TAB tab order already matches')
PY
chown -R --reference=$F/plugins $F/plugins/TAB
echo "Restart the FFA. Then in the FFA console: ranksync status"
