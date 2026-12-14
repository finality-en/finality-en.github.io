#!/bin/bash
# finality-classes 1.25.2 (SpearMace) + finality-classes-diamond 1.25.2 (Diamond): Bloodlust anti-farm + smooth Webwalker + Bloodlust chain can't be farmed on teammates.
P=/var/lib/pterodactyl/volumes; T=$(mktemp -d); U="https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads"
curl -fsSL $U/finality-classes-1.25.2.jar -o $T/a.jar && curl -fsSL $U/finality-classes-diamond-1.25.2.jar -o $T/b.jar && printf '%s  %s\n%s  %s\n' d2fc1a1e038ac4ce3f20d5e5a77339301764f52d43d549a3261a3bd2304dc3c9 $T/a.jar 157acbe627841d7ada7461956c16abb88d1075f95e66e95232a9ef89ff9c90e4 $T/b.jar | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
put() { V=$P/$1/plugins; mkdir -p $V/../old-jars; mv $V/finality-classes-*.jar $V/../old-jars/ 2>/dev/null; cp $T/$2 $V/$3 && chown --reference=$V $V/$3 && echo "✅ $4: $3"; }
put 9b618852-57d9-4326-b2ae-506798142a97 a.jar finality-classes-1.25.2.jar SpearMace
put 71ff3aec-d103-4466-a9cd-58c06500b906 b.jar finality-classes-diamond-1.25.2.jar Diamond
echo "➡ Restart SpearMace + Diamond (config updates itself on start)."
