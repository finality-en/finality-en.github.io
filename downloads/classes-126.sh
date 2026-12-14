#!/bin/bash
# finality-classes 1.26.0 (SpearMace) + finality-classes-diamond 1.26.0 (Diamond): Bloodlust rework (one-target chain +10%/hit max +60%, broken by the target hitting back; kills +20% max +100%).
P=/var/lib/pterodactyl/volumes; T=$(mktemp -d); U="https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads"
curl -fsSL $U/finality-classes-1.26.0.jar -o $T/a.jar && curl -fsSL $U/finality-classes-diamond-1.26.0.jar -o $T/b.jar && printf '%s  %s\n%s  %s\n' dc1b121dc0aa3c6ac4ed034682b29e80d88a971a23626c681619546255fe0ea6 $T/a.jar 92e12f46b5971ba99fbf6c7fe653813c1327e1d1b683ae9fd77f87e705389940 $T/b.jar | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
put() { V=$P/$1/plugins; mkdir -p $V/../old-jars; mv $V/finality-classes-*.jar $V/../old-jars/ 2>/dev/null; cp $T/$2 $V/$3 && chown --reference=$V $V/$3 && echo "✅ $4: $3"; }
put 9b618852-57d9-4326-b2ae-506798142a97 a.jar finality-classes-1.26.0.jar SpearMace
put 71ff3aec-d103-4466-a9cd-58c06500b906 b.jar finality-classes-diamond-1.26.0.jar Diamond
echo "➡ Restart SpearMace + Diamond (config updates itself on start)."
