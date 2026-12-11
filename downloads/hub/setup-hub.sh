#!/bin/bash
# Sets up a new, STOPPED Pterodactyl server as the Finality hub (lobby):
#   plugins + their configs copied from Diamond SMP, Velocity forwarding, lobby server.properties,
#   rank sync (ranks/prefixes from the SpearMace SMP, like FFA and Diamond).
# Usage: bash setup-hub.sh <hub-volume-uuid> <hub-port>
# Safe to re-run. Everything it changes is backed up as *.bak-hub first.
set -u
HUB_ID=${1:-}; PORT=${2:-}
[[ "$HUB_ID" =~ ^[0-9a-f-]{36}$ ]] || { echo "usage: bash setup-hub.sh <hub-volume-uuid> <port>"; exit 1; }
[[ "$PORT" =~ ^[0-9]{4,5}$ ]] || { echo "usage: bash setup-hub.sh <hub-volume-uuid> <port>"; exit 1; }
V=/var/lib/pterodactyl/volumes
HUB=$V/$HUB_ID; DIA=$V/71ff3aec-d103-4466-a9cd-58c06500b906; FFA=$V/7bf900c2-aa97-4fcf-a0a3-78d93c283de9
[ -d "$HUB" ] || { echo "No server folder at $HUB"; exit 1; }
[ -f "$HUB/server.properties" ] || { echo "Start the hub once in the panel (so it makes its files), stop it, then run this again."; exit 1; }
if docker ps --format '{{.Names}}' | grep -qx "$HUB_ID"; then echo "Stop the hub in the panel first."; exit 1; fi
OWN=$(stat -c %u:%g "$HUB")
bak() { [ -f "$1" ] && [ ! -f "$1.bak-hub" ] && cp -p "$1" "$1.bak-hub"; true; }

echo "== plugins (copied from Diamond SMP)"
mkdir -p "$HUB/plugins"
for pat in LuckPerms TAB PlaceholderAPI FancyNpcs FancyHolograms WorldGuard FastAsyncWorldEdit worldedit ProtocolLib packetevents FinalityStore FinalityRankSync; do
  for j in "$DIA"/plugins/${pat}*.jar; do
    [ -f "$j" ] || continue
    cp -p "$j" "$HUB/plugins/" && echo "  + $(basename "$j")"
  done
done
# configs (not data): TAB look, PlaceholderAPI expansions, the store plugin (its own ID/secret come later)
[ -d "$DIA/plugins/TAB" ] && mkdir -p "$HUB/plugins/TAB" && for f in config.yml groups.yml animations.yml; do [ -f "$DIA/plugins/TAB/$f" ] && bak "$HUB/plugins/TAB/$f" && cp -p "$DIA/plugins/TAB/$f" "$HUB/plugins/TAB/"; done && echo "  + TAB config (same tab list and name tags)"
[ -d "$DIA/plugins/PlaceholderAPI/expansions" ] && mkdir -p "$HUB/plugins/PlaceholderAPI" && cp -rp "$DIA/plugins/PlaceholderAPI/expansions" "$HUB/plugins/PlaceholderAPI/" && echo "  + PlaceholderAPI expansions"
if [ -f "$DIA/plugins/FinalityStore/config.yml" ]; then
  mkdir -p "$HUB/plugins/FinalityStore"; bak "$HUB/plugins/FinalityStore/config.yml"
  # keep the store address, blank Diamond's ID and secret (the hub gets its own from the store admin)
  sed -E 's#^(\s*server-id:).*#\1 "PASTE-HUB-SERVER-ID"#; s#^(\s*secret:).*#\1 "PASTE-HUB-SECRET"#' "$DIA/plugins/FinalityStore/config.yml" > "$HUB/plugins/FinalityStore/config.yml"
  echo "  + FinalityStore config (server-id/secret left for you to paste)"
fi
mkdir -p "$HUB/plugins/FinalityRankSync"

echo "== Velocity forwarding (same secret as the other servers)"
mkdir -p "$HUB/config"
if [ -f "$DIA/config/paper-global.yml" ]; then bak "$HUB/config/paper-global.yml"; cp -p "$DIA/config/paper-global.yml" "$HUB/config/"; echo "  + config/paper-global.yml"; else echo "  !! Diamond has no config/paper-global.yml"; fi

echo "== lobby server.properties"
P=$HUB/server.properties; bak "$P"
setp() { if grep -q "^$1=" "$P"; then sed -i "s#^$1=.*#$1=$2#" "$P"; else echo "$1=$2" >> "$P"; fi; }
setp server-port "$PORT"; setp online-mode false; setp enforce-secure-profile false
setp motd "Finality Network Hub"; setp gamemode adventure; setp force-gamemode true
setp difficulty peaceful; setp spawn-monsters false; setp spawn-animals false; setp spawn-npcs false
setp pvp false; setp allow-nether false; setp spawn-protection 0; setp allow-flight true
setp view-distance 8; setp simulation-distance 4; setp max-players 500
setp level-type minecraft\\:flat; setp generate-structures false
B=$HUB/bukkit.yml; [ -f "$B" ] && bak "$B" && sed -i 's/^\(\s*allow-end:\).*/\1 false/' "$B"
echo "  port $PORT, offline mode behind Velocity, adventure, peaceful, no PvP, flat world, no nether/end"

chown -R "$OWN" "$HUB/plugins" "$HUB/config" "$P" 2>/dev/null

echo "== rank sync (ranks + prefixes from the SpearMace SMP, every 2 minutes)"
R=/usr/local/lib/finality/rank-sync.py
cd /tmp && curl -fsSLo rank-sync.py https://raw.githubusercontent.com/finality-en/finality-en.github.io/35750cd/downloads/ranksync/rank-sync.py \
  && echo "20691ac38e2d79f17e1d0ff763f0ea572c4877406d480d35ce043ffd5fabb35d  rank-sync.py" | sha256sum -c --quiet \
  && sed -i "s#HUB_VOLUME#$HUB_ID#" rank-sync.py \
  && { [ -f "$R.bak-hub" ] || cp -p "$R" "$R.bak-hub"; } && install -m 755 rank-sync.py "$R" && python3 "$R" \
  || echo "  !! rank sync update failed (nothing changed)"

echo "== firewall"
command -v ufw >/dev/null && ufw allow "$PORT"/tcp >/dev/null && echo "  ufw: $PORT/tcp allowed (same as the other backends; Velocity forwarding blocks direct joins)"

echo
echo "DONE. Next: add the hub to Velocity (step 3), then the store (step 4)."
