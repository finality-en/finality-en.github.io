#!/bin/bash
# FinalityBans 1.4.0 on every server that has it: invisible one-frame client check on world load,
# first join + suspects + 1-in-15 spot checks, hacked clients silently queued for the Sunday wave.
J=FinalityBans-1.4.0.jar; T=$(mktemp -d)
curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/$J" -o $T/$J && echo "139811435d153772d6092a0b50c86a037d21856330327e31234373a7dc9bdde4  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
n=0
for V in /var/lib/pterodactyl/volumes/*; do
  ls $V/plugins/FinalityBans-*.jar >/dev/null 2>&1 || continue
  NAME=$(grep -m1 -oP '^motd=\K.*' $V/server.properties 2>/dev/null | sed 's/§.//g' | cut -c1-30)
  mkdir -p $V/old-jars; mv $V/plugins/FinalityBans-*.jar $V/old-jars/ 2>/dev/null
  cp $T/$J $V/plugins/ && chown --reference=$V/plugins $V/plugins/$J
  C=$V/plugins/FinalityBans/config.yml
  if [ -f $C ]; then cp -p $C $C.bak-140; python3 - $C <<'PY'
import re,sys; f=sys.argv[1]; s=open(f).read()
m=re.search(r'(?m)^client-check:\n((?:[ \t]+.*\n|\n)*)',s)
if m:
    blk=m.group(1)
    blk=re.sub(r'(?m)^[ \t]+(only-first-join|delay-ticks|auto-ban):.*\n','',blk)
    add=''
    for k,v,c in [('check-first-join','true','everyone\'s first check'),('check-suspects','true','Vulcan/X-ray suspects + players whose client blocked the check'),
                  ('suspect-recheck-hours','12','...at most this often'),('random-chance','15','1-in-N spot check on any join (0 = off)'),
                  ('loaded-delay-ticks','1',''),('on-detect','wave','wave = silent queue for next ban wave | ban = instant | alert = staff only')]:
        if not re.search(r'(?m)^[ \t]+'+k+':',blk): add+='  %s: %s%s\n'%(k,v,('   # '+c) if c else '')
    blk=re.sub(r'(?m)^([ \t]+enabled:.*\n)',lambda x:x.group(1)+add,blk,count=1)
    if 'queued:' not in blk:
        blk=re.sub(r'(?m)^([ \t]+)(detected:.*\n)',lambda x:x.group(1)+x.group(2)+x.group(1)+'queued: "<red><player></red> <gray>is using</gray> <white><clients></white> <gray>- silently queued for the next ban wave.</gray>"\n',blk,count=1)
    s=s[:m.start(1)]+blk+s[m.end(1):]
open(f,'w').write(s)
PY
  fi
  n=$((n+1)); echo "✅ ${NAME:-$(basename $V | cut -c1-8)}: $J | on-detect: $(grep -oP '^\s+on-detect:\s*\K\w+' $C 2>/dev/null) | spot check 1/$(grep -oP '^\s+random-chance:\s*\K\d+' $C 2>/dev/null)"
done
echo "Updated $n server(s). ➡ Restart each one (or the whole network)."
