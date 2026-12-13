#!/bin/bash
# Turns on Diamond's 2-hourly warzone regen (CMI schedule -> saferegen announce). Run AFTER the arena exists.
F=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins/CMI/Settings/Schedules.yml
cp -p $F $F.bak-regen-$(date +%s) && sed -i '/^WarzoneRegeneration:/,/^[^ ]/ s/^  Enabled: .*/  Enabled: true/' $F && sed -n '/^WarzoneRegeneration:/,/^[^ ]/p' $F | head -7
echo "➡ Diamond console: cmi reload"
