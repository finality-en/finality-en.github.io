#!/bin/bash
# finality-classes 1.26.2 (SpearMace) + finality-classes-diamond 1.26.2 (Diamond): shield stun fix.
# Class damage bonuses/protection (Berserker, Knight, Bloodlust, Assassin, masks...) left a tiny leftover
# on fully shield-blocked hits, which gave the defender the damage tick and broke the axe shield stun.
# New ShieldStunGuard snaps fully-blocked hits back to exactly 0. No config changes.
P=/var/lib/pterodactyl/volumes; T=$(mktemp -d); U="https://raw.githubusercontent.com/finality-en/finality-en.github.io/${H:-main}/downloads"
curl -fsSL $U/finality-classes-1.26.2.jar -o $T/a.jar && curl -fsSL $U/finality-classes-diamond-1.26.2.jar -o $T/b.jar && printf '%s  %s\n%s  %s\n' 847fc4e911244f29a05ce04b4410990763a88dae68cd3c78755d20602406d4dd $T/a.jar 386e663467710f8ed5ce7d09167fde721cd2be4a6c522e7ac7beb74b41c57f93 $T/b.jar | sha256sum -c --quiet - || { echo "❌ download/checksum failed - nothing changed"; exit 1; }
put() { V=$P/$1/plugins; mkdir -p $V/../old-jars; mv $V/finality-classes-*.jar $V/../old-jars/ 2>/dev/null; cp $T/$2 $V/$3 && chown --reference=$V $V/$3 && echo "✅ $4: $3"; }
put 9b618852-57d9-4326-b2ae-506798142a97 a.jar finality-classes-1.26.2.jar SpearMace
put 71ff3aec-d103-4466-a9cd-58c06500b906 b.jar finality-classes-diamond-1.26.2.jar Diamond
echo "➡ Restart Diamond now. SpearMace picks it up on its next restart (its shield-stun setting is off, so nothing changes there yet)."
