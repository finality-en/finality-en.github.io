#!/usr/bin/env bash
# FinalityUnlocks 1.0.0 installer for Diamond SMP. Usage: sudo H=<commit> bash install.sh   then restart Diamond.
set -e
H=${H:?set H to the commit}
V=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906
P=$V/plugins
JAR=FinalityUnlocks-1.0.0.jar
SHA=e01b57ed9cc273b76bf02b0ded3fecc174a4d58c21486103a4663aae7150ebad
B=/root/plugin-backup-diamond-$(date +%Y%m%d-%H%M)
mkdir -p "$B"
curl -fsSLo /tmp/$JAR "https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/unlocks/$JAR"
echo "$SHA  /tmp/$JAR" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityUnlocks-*.jar; do [ -e "$f" ] && mv "$f" "$B/" && echo "old $(basename "$f") -> $B"; done
install -m 644 -o "$U" -g "$G" /tmp/$JAR "$P/$JAR" && echo "installed $JAR"
# Unlocks now locks/opens the Nether and End itself
for f in "$P"/MC_DisableEnd*.jar; do [ -e "$f" ] && mv "$f" "$B/" && echo "removed $(basename "$f") (backup in $B)"; done
# old SpearMace unlock scripts off (a leading - disables a Skript file)
for s in finality-unlocks.sk fungal-elytra.sk; do
  [ -e "$P/Skript/scripts/$s" ] && cp -p "$P/Skript/scripts/$s" "$B/" && mv "$P/Skript/scripts/$s" "$P/Skript/scripts/-$s" && echo "disabled $s"
done
echo "Done. Restart Diamond SMP."
