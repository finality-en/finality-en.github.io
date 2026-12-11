#!/bin/bash
# Hub extras, run with the hub STOPPED:
#   1. every PlaceholderAPI expansion + its config from the SpearMace SMP
#   2. CMI + CMILib and CMI's settings/translations from the SpearMace SMP (not its player data, homes, holograms)
#   3. FinalityHub (our own hub plugin, includes the endless parkour - no ajParkour needed)
set -u
S=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins
HUB=/var/lib/pterodactyl/volumes/273057c1-36c0-4367-9a19-cbb3c3d42bb3; H=$HUB/plugins
[ -d "$H" ] || { echo "Hub plugins folder not found"; exit 1; }
if docker ps --format '{{.Names}}' | grep -qx "$(basename $HUB)"; then echo "Stop the hub in the panel first."; exit 1; fi

echo "== PlaceholderAPI"
mkdir -p "$H/PlaceholderAPI/expansions"
cp -p "$S"/PlaceholderAPI/expansions/*.jar "$H/PlaceholderAPI/expansions/" 2>/dev/null
[ -f "$S/PlaceholderAPI/config.yml" ] && cp -p "$S/PlaceholderAPI/config.yml" "$H/PlaceholderAPI/"
echo "  $(ls "$H/PlaceholderAPI/expansions" | wc -l) expansions: $(ls "$H/PlaceholderAPI/expansions" | sed 's/^Expansion-//; s/\.jar$//' | tr '\n' ' ')"

echo "== CMI"
n=0; for j in "$S"/CMI*.jar; do [ -f "$j" ] && cp -p "$j" "$H/" && n=$((n+1)) && echo "  + $(basename "$j")"; done
[ $n -gt 0 ] || echo "  !! no CMI jars found on SpearMace"
if [ -d "$S/CMI" ]; then
  (cd "$S" && tar cf - --exclude='CMI/Saves' --exclude='CMI/*.db' --exclude='CMI/*.db-*' --exclude='CMI/*.sqlite*' \
     --exclude='CMI/backups' --exclude='CMI/Backups' --exclude='CMI/logs' --exclude='CMI/Logs' CMI) | (cd "$H" && tar xf -)
  echo "  + CMI settings and translations (no player data, homes or holograms)"
fi

echo "== FinalityHub (hotbar, selector, double jump, launch pads, lobby PvP, cosmetics, endless parkour)"
rm -f "$H"/ajParkour*.jar "$H"/FinalityHub*.jar
cd /tmp && curl -fsSLo FinalityHub-1.0.0.jar https://raw.githubusercontent.com/finality-en/finality-en.github.io/fe8c1f7/downloads/hub/FinalityHub-1.0.0.jar \
  && echo "8de2efe9b189fccf2cb5d343bdd289ac136829738700b1c1544d4969529d6145  FinalityHub-1.0.0.jar" | sha256sum -c --quiet && cp FinalityHub-1.0.0.jar "$H/" && echo "  + FinalityHub-1.0.0.jar" \
  || echo "  !! FinalityHub download failed (not installed)"

chown -R "$(stat -c %u:%g "$HUB")" "$H"
echo; echo "DONE. Start the hub."
