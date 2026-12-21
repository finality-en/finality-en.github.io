#!/bin/bash
# finality-classes 1.26.4 (SpearMace) + finality-classes-diamond 1.26.4 (Diamond): Knight fix.
# Knight's sword bonus is 15% again, and weapon-type class bonuses (SWORD_DAMAGE etc.) no longer multiply
# the Strength potion's damage - only the weapon's own damage. Also sets the live Knight line to 15%.
P=/var/lib/pterodactyl/volumes; T=$(mktemp -d); U="https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads"
curl -fsSL $U/finality-classes-1.26.4.jar -o $T/a.jar && curl -fsSL $U/finality-classes-diamond-1.26.4.jar -o $T/b.jar && printf '%s  %s\n%s  %s\n' f403eac1f51834493931499bca50bb5c4467c82e290c102b494d9967f78cd271 $T/a.jar 7bb74a18f517a86d27da791939a58ceb32569780f2bda4d6513b7fc4154355f7 $T/b.jar | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
put() { V=$P/$1/plugins; mkdir -p $V/../old-jars; mv $V/finality-classes-*.jar $V/../old-jars/ 2>/dev/null; cp $T/$2 $V/$3 && chown --reference=$V $V/$3 && echo "✅ $4: $3"
  for f in $(grep -rl 'SWORD_DAMAGE:20%' $V/finality-classes 2>/dev/null); do cp -p "$f" "$f.bak-knight20"; sed -i 's/SWORD_DAMAGE:20%/SWORD_DAMAGE:15%/g' "$f"; echo "   $4: Knight set to 15% in ${f#$V/}"; done
  grep -rho 'SWORD_DAMAGE:[0-9]*%' $V/finality-classes 2>/dev/null | sort | uniq -c | sed "s/^/   $4 now: /"; }
put 9b618852-57d9-4326-b2ae-506798142a97 a.jar finality-classes-1.26.4.jar SpearMace
put 71ff3aec-d103-4466-a9cd-58c06500b906 b.jar finality-classes-diamond-1.26.4.jar Diamond
echo "➡ Type  class reload  in BOTH consoles now (loads the 15%), then restart both servers (loads the new jar)."
