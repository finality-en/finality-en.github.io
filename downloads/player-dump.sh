#!/bin/bash
# READ-ONLY: dumps a player's entries from every file the scan found. Usage: bash player-dump.sh <oldUUID> <oldName> <newUUID> <newName>
OU=$1; ON=$2; NU=$3; NN=$4; OUT=/tmp/player-dump.txt
S=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97; F=$(ls -d /var/lib/pterodactyl/volumes/7bf900c2-* | head -1)
exec > >(tee $OUT) 2>&1
P="$OU|${OU//-/}|$ON|$NU|${NU//-/}|$NN"
for f in banned-players.json banned-players.json.backup plugins/FinalityBans/data.yml plugins/FinalityBans/bans.json plugins/FinalityBans/mining.yml \
  plugins/FinalityPvP/names.yml plugins/FinalityPvP/playtime.yml plugins/FinalityChallenges/data.yml plugins/finality-classes/players.yml \
  plugins/pvpstats/pvpstats.yml plugins/FinalityWebStats/players.json plugins/Multiverse-Inventories/playernames.json plugins/Vulcan/punishments.txt; do
  [ -f "$S/$f" ] || continue; echo; echo "===== SMP $f"; grep -n -iE -B2 -A6 "$P" "$S/$f" | cut -c1-400 | head -80
done
echo; echo "===== SMP Vulcan/violations.txt (last 8 per player)"; for n in $ON $NN; do grep -i "$n" $S/plugins/Vulcan/violations.txt | tail -8 | cut -c1-250; done
for f in $S/plugins/Multiverse-Inventories/players/$OU.json $S/plugins/Multiverse-Inventories/players/$NU.json $S/plugins/UltraCosmetics/data/$OU.yml $S/plugins/UltraCosmetics/data/$NU.yml; do echo; echo "===== $f"; cat "$f"; done
echo; echo "===== MV-Inv files"; ls -la $S/plugins/Multiverse-Inventories/worlds/*/ $S/plugins/Multiverse-Inventories/groups/*/ 2>/dev/null | grep -iE "$ON|$NN|^/"
head -c 600 $S/plugins/Multiverse-Inventories/groups/default/$ON.json; echo
ls $S/plugins/Multiverse-Inventories/groups/ $S/plugins/Multiverse-Inventories/worlds/
grep -n -A20 "groups:" $S/plugins/Multiverse-Inventories/groups.yml 2>/dev/null | head -30
echo; echo "===== FFA"; for f in plugins/pvpstats/pvpstats.yml plugins/FinalityFFA/stats/FFA.yml; do echo "-- $f"; grep -n -iE -B2 -A6 "$P" "$F/$f" | cut -c1-300 | head -40; done
echo; echo "===== sqlite databases"
python3 - "$S" "$OU" "$NU" "$ON" "$NN" <<'PY'
import sqlite3,sys,os
S,OU,NU,ON,NN=sys.argv[1:]
dbs=['plugins/CMI/cmi.sqlite.db','plugins/CoinsEngine/data.db','plugins/VotingPlugin/Users.db','plugins/PvPManager/database.db','plugins/BetterRTP/data/database.db','plugins/ChatSentry/storage/violations.db']
keys=[OU,OU.replace('-',''),NU,NU.replace('-',''),ON,NN]
for d in dbs:
    p=os.path.join(S,d); print('\n#####',d)
    if not os.path.exists(p): print('missing'); continue
    try:
        c=sqlite3.connect('file:'+p+'?mode=ro',uri=True)
        for (t,) in c.execute("select name from sqlite_master where type='table'"):
            cols=[r[1] for r in c.execute(f'pragma table_info("{t}")')]
            for row in c.execute(f'select * from "{t}"'):
                txt='|'.join(map(str,row))
                if any(k.lower() in txt.lower() for k in keys):
                    print(f'[{t}] '+', '.join(f'{a}={str(b)[:300]}' for a,b in zip(cols,row)))
    except Exception as e: print('ERR',e)
PY
echo; echo "===== BetterTeams storage"; ls $S/plugins/BetterTeams/; grep -n -iE "storage|database|type" $S/plugins/BetterTeams/config.yml | head; grep -rl -iE "$P" $S/plugins/BetterTeams 2>/dev/null
echo; echo "===== PlayerVaults / crates / homes by name"; ls $S/plugins/PlayerVaults/newvaults 2>/dev/null | grep -iE "$OU|$NU"; grep -rl -iE "$P" $S/plugins/AdvancedCrates $S/plugins/EliteLootbox $S/plugins/donut-hoppers 2>/dev/null
echo "Done -> $OUT"
