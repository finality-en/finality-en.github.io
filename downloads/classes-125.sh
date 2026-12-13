#!/bin/bash
# finality-classes 1.25.0 (SpearMace) + finality-classes-diamond 1.25.0 (Diamond): Bloodlust anti-farm.
P=/var/lib/pterodactyl/volumes; T=$(mktemp -d); U="https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads"
curl -fsSL $U/finality-classes-1.25.0.jar -o $T/a.jar && curl -fsSL $U/finality-classes-diamond-1.25.0.jar -o $T/b.jar && printf '%s  %s\n%s  %s\n' 57ba38c7e27d2031caa522174aeb06db1ab6bbab166738a60413534dfa195946 $T/a.jar 7c82fc688b3047796a0a42cde1520ab1017f5b97cf45af03c53263f92ebc9e66 $T/b.jar | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
put() { V=$P/$1/plugins; mkdir -p $V/../old-jars; mv $V/finality-classes-*.jar $V/../old-jars/ 2>/dev/null; cp $T/$2 $V/$3 && chown --reference=$V $V/$3 && echo "✅ $4: $3"; }
put 9b618852-57d9-4326-b2ae-506798142a97 a.jar finality-classes-1.25.0.jar SpearMace
put 71ff3aec-d103-4466-a9cd-58c06500b906 b.jar finality-classes-diamond-1.25.0.jar Diamond
echo "➡ Restart SpearMace + Diamond (config updates itself on start)."
