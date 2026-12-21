#!/bin/bash
# Read-only: did the last Grave Lord fight on Diamond pay 1st/2nd/3rd? Changes nothing.
D=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906
L=$D/logs/latest.log
echo "== 1. Grave Lord fight in today's log"
grep -anE "Grave Lord|grave_lord|GraveLord" "$L" | grep -avE "countdown|rises from the|in [0-9]+ (minute|second)" | tail -15 | cut -c1-220
echo; echo "== 2. reward commands / vouchers / coins after the fight (last 40)"
S=$(grep -anE "Grave Lord has fallen|has fallen|Top damager" "$L" | tail -1 | cut -d: -f1)
[ -z "$S" ] && S=$(grep -anE "Grave Lord" "$L" | tail -1 | cut -d: -f1)
if [ -n "$S" ]; then
  tail -n +"$S" "$L" | grep -aiE "voucher|grave_(first|second|third)|coins|CoinsEngine|reward|top damager|FinalityBosses|FinalityChallenges" | head -40 | cut -c1-220
  echo; echo "== 3. errors right after the fight"
  tail -n +"$S" "$L" | head -400 | grep -aiE "ERROR|WARN|Exception|Unknown or incomplete command|Unknown command|not found|could not" | grep -aviE "can't keep up|moved too quickly|moved wrongly" | head -20 | cut -c1-240
else echo "No Grave Lord lines in latest.log (did the server restart after the fight? check logs/*.log.gz)"; fi
echo; echo "== 4. stored last result (top 3)"
grep -rIl "grave_lord" $D/plugins/FinalityBosses 2>/dev/null | grep -viE "config|loot|messages|\.bak" | head -5 | while read -r f; do echo "-- ${f#$D/}"; grep -aA12 -iE "^ *grave_lord:|last" "$f" | grep -aiE "name|damage|uuid|time|last|[123]:" | head -14; done
echo; echo "== 5. config checks"
grep -rIh -A4 "rank:" $D/plugins/FinalityBosses/*.yml 2>/dev/null | grep -aE "grave_(first|second|third)" | sed 's/^ */  rewards: /' | head -3
for v in grave_first grave_second grave_third; do grep -rIlq "^ *$v:" $D/plugins/FinalityChallenges 2>/dev/null && echo "  voucher $v: defined" || echo "  voucher $v: MISSING in FinalityChallenges"; done
