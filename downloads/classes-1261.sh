#!/bin/bash
# finality-classes 1.26.1 (SpearMace) + finality-classes-diamond 1.26.1 (Diamond): Bloodlust rework (one-target chain +10%/hit no cap, broken by the target hitting back; kills +20% max +100%).
P=/var/lib/pterodactyl/volumes; T=$(mktemp -d); U="https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads"
curl -fsSL $U/finality-classes-1.26.1.jar -o $T/a.jar && curl -fsSL $U/finality-classes-diamond-1.26.1.jar -o $T/b.jar && printf '%s  %s\n%s  %s\n' 104d848677f5cb309badae5f26c14b316c7f7ebef83ab267415ce0e0dfb91c8d $T/a.jar 8b309fc761568f71d0fe4556b0eb079e7eebaf4cdd244f4166803808899291a0 $T/b.jar | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
put() { V=$P/$1/plugins; mkdir -p $V/../old-jars; mv $V/finality-classes-*.jar $V/../old-jars/ 2>/dev/null; cp $T/$2 $V/$3 && chown --reference=$V $V/$3 && echo "✅ $4: $3"; }
put 9b618852-57d9-4326-b2ae-506798142a97 a.jar finality-classes-1.26.1.jar SpearMace
put 71ff3aec-d103-4466-a9cd-58c06500b906 b.jar finality-classes-diamond-1.26.1.jar Diamond
for v in 9b618852-57d9-4326-b2ae-506798142a97 71ff3aec-d103-4466-a9cd-58c06500b906; do D=$P/$v/plugins/finality-classes; [ -f $D/abilities.yml ] && sed -i '/^    chain:/,/^    [a-z]/ s/^      max-hits: .*/      max-hits: 0           # most chain hits that add damage (0 = no limit)/' $D/abilities.yml; [ -f $D/classes.yml ] && sed -i 's/Combo one enemy for up to +60% damage,/Combo one enemy for huge damage,/' $D/classes.yml; done
echo "✅ Bloodlust chain cap removed in the live configs (max-hits: 0)"
echo "➡ Restart SpearMace + Diamond (config updates itself on start)."
