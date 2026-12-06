#!/bin/bash
# finality-classes 1.23.1: reset token flow picks BOTH default classes again; texts updated.
set -u
U=https://raw.githubusercontent.com/finality-en/finality-en.github.io/5874725/downloads/finality-classes-1.23.1.jar
cd /tmp && curl -fsSLo finality-classes-1.23.1.jar "$U" && echo "7c468fae359ad12af807b685b35eec5258ad3b322e480dc64e9fa52c2c244cc7  finality-classes-1.23.1.jar" | sha256sum -c || exit 1
for S in 9b618852-57d9-4326-b2ae-506798142a97 71ff3aec-d103-4466-a9cd-58c06500b906; do
  P=/var/lib/pterodactyl/volumes/$S/plugins; [ -d $P/finality-classes ] || continue
  mkdir -p $P/../plugins-disabled; OWN=$(stat -c %u:%g $P)
  for j in $P/finality-classes-*.jar; do [ -e "$j" ] && mv "$j" $P/../plugins-disabled/; done
  cp /tmp/finality-classes-1.23.1.jar $P/ && chown $OWN $P/finality-classes-1.23.1.jar
  python3 - $P/finality-classes <<'PY'
import sys,re,shutil; d=sys.argv[1]
def ed(f,pairs):
    p=d+"/"+f; s=open(p).read(); o=s
    for a,b in pairs:
        if callable(a): s=a(s)
        elif a in s: s=s.replace(a,b,1)
    if s!=o: shutil.copy2(p,p+".bak-1231"); open(p,"w").write(s); print("  updated",f)
    else: print("  unchanged",f)
ed("messages.yml",[("reset-self: \"{prefix}&7Your class has been reset. Choose a new one.\"","reset-self: \"{prefix}&7Both your default classes have been reset. Pick your main class, then your second. &8(Your special class, extra slot and upgrades are kept.)\""),
  (lambda s: s if "pick-second-now" in s else re.sub(r'(?m)^(\s*)selected-second:',r'\1pick-second-now: "{prefix}&7Now pick your &fsecond&7 default class."\n\1selected-second:',s,1),None)])
ed("menus.yml",[('      - "&7Reset your class and choose"\n      - "&7a new one."','      - "&7Reset both default classes"\n      - "&7and choose them again."'),
  ('    name: "&fCurrent Class"\n    lore:\n      - "{class}"\n      - "&8· &f{effects}"\n      - ""\n      - "&7You will lose this ability."','    name: "&fCurrent Default Classes"\n    lore:\n      - "{defaults}"\n      - ""\n      - "&7Both of these are reset."\n      - "&aKept: &7special class, extra slot"\n      - "&7and upgrade levels."')])
PY
  chown -R $OWN $P/finality-classes; echo "$S: $(ls $P | grep finality-classes)"
done
echo "DONE - restart SMP (and Diamond) to load 1.23.1"
