#!/bin/bash
# FinalityBans 1.5.5 on SpearMace/Diamond/FFA: custom ban screen (reason, banned by, time left), gentler presets
# (mutes 1h 4h 1d 3d 5d 7d, bans 1d 3d 7d 2w 30d, ban evasion perm). Updates the live configs too.
T=$(mktemp -d); curl -fsSL "https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads/FinalityBans-1.5.5.jar" -o $T/b.jar && echo "101d21ab166f1637a890496fa8ac8410c378ab91b767518131827f2a0d7965ad  $T/b.jar" | sha256sum -c --quiet - || { echo "❌ download failed"; exit 1; }
for v in 9b618852-57d9-4326-b2ae-506798142a97 71ff3aec-d103-4466-a9cd-58c06500b906 7bf900c2-aa97-4fcf-a0a3-78d93c283de9; do
  V=/var/lib/pterodactyl/volumes/$v; mkdir -p $V/old-jars; mv $V/plugins/FinalityBans-*.jar $V/old-jars/ 2>/dev/null
  cp $T/b.jar $V/plugins/FinalityBans-1.5.5.jar && chown --reference=$V/plugins $V/plugins/FinalityBans-1.5.5.jar
  C=$V/plugins/FinalityBans/config.yml
  if [ -f $C ] && grep -q '^  presets:' $C; then cp -p $C $C.bak-155; python3 - $C <<'PY'
import sys,re
f=sys.argv[1]; s=open(f,encoding='utf-8').read()
a=s.index('  presets:\n'); m=re.search(r'(?m)^  [a-z][a-z-]*:',s[a+12:]); b=a+12+m.start()
L=lambda x:'[1h, 4h, 1d, 3d, 5d, 7d]' if x=='m' else '[1d, 3d, 7d, 2w, 30d]'
new="  presets:\n    mute:\n"+"".join("      %s: %s\n"%(k,L('m')) for k in ['Spam','Caps','Toxicity','Advertising','Harassment','Inappropriate'])
new+="    ban:\n"+"".join("      %s: %s\n"%(k,L('b')) for k in ['Griefing','Toxicity','Advertising','Exploiting','Scamming'])+"      Ban_Evasion: [perm]\n      Inappropriate_Build: %s\n"%L('b')
s=s[:a]+new+s[b:]
NL=chr(92)+"n"; BS="  ban-screen: '&c&lYOU ARE BANNED"+NL+"&7from the Finality network"+NL+NL+"&7Reason: &f{reason}"+NL+"&7Banned by: &f{by}"+NL+"&7Time left: &f{length}"+NL+NL+"&7Appeal in our &9Discord &7or buy an unban in the hub.'"; s=re.sub(r"(?m)^  ban-screen: .*\$", lambda m: BS, s)
open(f,'w',encoding='utf-8').write(s)
PY
  fi
  echo "✅ ${v:0:8}: 1.5.5 | $(grep -c '1h, 4h, 1d, 3d, 5d, 7d' $C 2>/dev/null) mute presets, $(grep -c '1d, 3d, 7d, 2w, 30d' $C 2>/dev/null) ban presets"
done
echo "➡ Restart SpearMace, Diamond and FFA"
