#!/bin/bash
# finality-classes 1.25.1 (SpearMace) + finality-classes-diamond 1.25.1 (Diamond): Bloodlust anti-farm + smooth, 10% faster Webwalker.
P=/var/lib/pterodactyl/volumes; T=$(mktemp -d); U="https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads"
curl -fsSL $U/finality-classes-1.25.1.jar -o $T/a.jar && curl -fsSL $U/finality-classes-diamond-1.25.1.jar -o $T/b.jar && printf '%s  %s\n%s  %s\n' c8e54055a46e1e10d969624dffa229123fc85e15ac7baad5c2afe30a1da7822e $T/a.jar b56d7782288b4475e709d17ed2a0e41b501b7838976dc29e913f6bb6aa193d5f $T/b.jar | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
put() { V=$P/$1/plugins; mkdir -p $V/../old-jars; mv $V/finality-classes-*.jar $V/../old-jars/ 2>/dev/null; cp $T/$2 $V/$3 && chown --reference=$V $V/$3 && echo "✅ $4: $3"; }
put 9b618852-57d9-4326-b2ae-506798142a97 a.jar finality-classes-1.25.1.jar SpearMace
put 71ff3aec-d103-4466-a9cd-58c06500b906 b.jar finality-classes-diamond-1.25.1.jar Diamond
echo "➡ Restart SpearMace + Diamond (config updates itself on start)."
