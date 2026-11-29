#!/bin/bash
# FinalityItems 1.8.4 (+ %finalityitems_nick% placeholder) and TAB: mods show their nick in rank green.
V=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; P=$V/plugins
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads}
J=FinalityItems-1.8.4.jar; S=1961865e75fd7fd221a85f93ac1b81c7b0684a85e74e345afb539f90bfc9de83
T=$(mktemp -d); curl -fsSL "$R/$J" -o "$T/$J" && echo "$S  $T/$J" | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
mkdir -p $V/old-jars; for o in $P/FinalityItems-*.jar; do [ -f "$o" ] && mv "$o" $V/old-jars/; done
cp "$T/$J" $P/ && chown --reference=$P $P/$J && echo "✅ $J installed"
G=$P/TAB/groups.yml; cp $G $G.bak-184 && python3 - $G <<'PY'
import re,sys
f=sys.argv[1]; s=open(f,encoding='utf-8').read()
m=re.search(r"(?m)^mod:\n((?:  .*\n)*)",s); b=m.group(1)
b=re.sub(r"(?m)^  customtabname: .*$",lambda _:"  customtabname: '&#4EFF93%finalityitems_nick%'",b,count=1)
open(f,'w',encoding='utf-8').write(s[:m.start(1)]+b+s[m.end(1):]); print("✅ TAB: mod tab name = nick in #4EFF93")
PY
sed -n '/^mod:/,/^admin:/p' $G
echo "Restart the SMP (jar change), TAB picks up groups.yml on start."
