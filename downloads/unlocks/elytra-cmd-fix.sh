#!/usr/bin/env bash
# Diamond: dragon top-3 reward used the wrong Nexo command order. Correct: n give <item> <amount> <player>
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins/FinalityUnlocks/config.yml
sudo cp -p "$P" "$P.bak-elytra" && sudo sed -i -E 's/"nexo give \{player\} ([A-Za-z0-9_-]+)"/"n give \1 1 {player}"/g' "$P" && sudo grep -n 'give .* {player}"\], text: "&c&lFungal' "$P"
echo "Then in the Diamond console: unlocks admin reload"
