#!/bin/bash
# Diamond SMP fresh start + rules. Moves (never deletes) everything into a backup folder.
set -u
D=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906; P=$D/plugins
if docker ps --format '{{.Names}}' | grep -q 71ff3aec; then echo "STOP the Diamond server first, then re-run."; exit 1; fi
B=$D/reset-backup-$(date +%Y%m%d-%H%M); mkdir -p "$B"; OWN=$(stat -c %u:%g $D/server.properties)
mv_(){ for f in "$@"; do [ -e "$f" ] || continue; r=${f#$D/}; mkdir -p "$B/$(dirname "$r")"; mv "$f" "$B/$r" && echo "  moved $r"; done; }
echo "== 1. Worlds (keep spawn regions r.0.0 r.-1.0 r.0.-1 r.-1.-1, same seed)"
for sub in region entities poi; do mkdir -p "$B/world/$sub"; for f in $D/world/$sub/*.mca; do [ -e "$f" ] || continue; case "$(basename $f)" in r.0.0.mca|r.-1.0.mca|r.0.-1.mca|r.-1.-1.mca) ;; *) mv "$f" "$B/world/$sub/";; esac; done; echo "  world/$sub kept: $(ls $D/world/$sub 2>/dev/null | tr '\n' ' ')"; done
mv_ $D/world_nether $D/world_the_end $D/world/data/raids.dat $D/world/data/scoreboard.dat $D/world/data/random_sequences.dat
echo "== 2. Player data (inventories, ender chests, stats, advancements)"
mv_ $D/world/playerdata $D/world/advancements $D/world/stats
echo "== 3. Plugin player data (classes, teams, balances, homes, vaults, stats, leaderboards)"
mv_ $P/finality-classes/players.yml $P/CMI/cmi.sqlite.db $P/CoinsEngine/data.db $P/CoreProtect/database.db \
 $P/AxKoth/data.mv.db $P/BetterRTP/data $P/ClickVillagers/data $P/Duels/players.yml \
 $P/FinalityAdvent/data.yml $P/FinalityBaseComp/data.yml $P/FinalityBosses/data.yml $P/FinalityBosses/data-frost_king.yml \
 $P/FinalityChallenges/data.yml $P/FinalityPvP/data.yml $P/FinalityPvP/koth-data.yml $P/FinalityPvP/leaderboard-data.yml \
 $P/FinalityWebStats/players.json $P/MaceLimiter/mace_storage.yml $P/Multiverse-Inventories/players $P/Multiverse-Inventories/playernames.json \
 $P/PlayerVaults/newvaults $P/PvPManager/database.db $P/PvPManager/database.db-shm $P/PvPManager/database.db-wal \
 $P/RankedSMP/data $P/RankedSMP/data.db.imported $P/TeamEvents/data.yml $P/VotingPlugin/Users.db $P/VotingPlugin/ServerData.yml \
 $P/Vulcan/stats.yml $P/ajLeaderboards/cache.mv.db $P/ajLeaderboards/cache_storage.yml $P/pvpstats/pvpstats.yml $P/VeinMiner/veinminer.db
echo "  team files found elsewhere:"; mv_ $(find $P -maxdepth 3 -type f \( -iname '*team*.yml' -o -iname '*team*.json' -o -iname '*team*.db' -o -iname 'clans*.yml' -o -iname 'factions*.json' \) ! -name config.yml ! -path '*/TeamEvents/*' ! -path '*/lang*' 2>/dev/null)
echo "== 4. Rules"
mkdir -p "$B/configs"; for f in AdvancedCrates/Crates/challenge.yml AdvancedCrates/Crates/vote.yml AdvancedCrates/Crates/conquest.yml FinalityBosses/loot.yml MaceLimiter/config.yml NoNetheritePlus/config.yml AxKoth/schedulers.yml CMI/Translations/Locale_EN.yml CMI/config.yml; do mkdir -p "$B/configs/$(dirname $f)"; cp -p "$P/$f" "$B/configs/$f" 2>/dev/null; done
[ -f $P/NoNetheritePlus/config-diamond.yml ] && cp $P/NoNetheritePlus/config-diamond.yml $P/NoNetheritePlus/config.yml
python3 - "$P" <<'PY'
import re,sys,os; P=sys.argv[1]
def ed(f,fn):
    p=os.path.join(P,f)
    if not os.path.exists(p): print("  missing",f); return
    s=open(p).read(); n=fn(s)
    if n!=s: open(p,'w').write(n); print("  edited",f)
    else: print("  unchanged",f)
def drop_mace_reward(s):  # remove top-level "  mace:" reward block
    s=re.sub(r'(?m)^  mace:\s*\n(?:(?:   .*|\s*)\n)*','',s)
    s=re.sub(r'(?m)^(\s*- )mace,',r'\1',s); s=re.sub(r',mace\b','',s); return s
for c in ['challenge','vote','conquest']: ed(f'AdvancedCrates/Crates/{c}.yml',drop_mace_reward)
def drop_boss_mace(s):
    L=s.split('\n'); out=[]; i=0
    while i<len(L):
        m=re.match(r'^(\s*)- material: MACE\s*$',L[i])
        if m:
            ind=len(m.group(1)); i+=1
            while i<len(L) and (L[i].strip()=='' or len(L[i])-len(L[i].lstrip())>ind): i+=1
            continue
        out.append(L[i]); i+=1
    return '\n'.join(out)
ed('FinalityBosses/loot.yml',drop_boss_mace)
def ml(s):
    s=re.sub(r'(?m)^(\s*enabled:\s*)\S+',r'\1true',s,1)
    s=re.sub(r'(?m)^(\s*max-maces-overall:\s*)\S+',r'\g<1>0',s); return re.sub(r'(?m)^(\s*total-maces:\s*)\S+',r'\g<1>0',s)
ed('MaceLimiter/config.yml',ml)
def nn(s):
    def f(m):
        k=m.group(2); armour=re.search(r'helmet|chestplate|leggings|boots|armou?r',k)
        return m.group(1)+k+m.group(3)+('true' if armour else 'false')
    s=re.sub(r'(?m)^(\s*)(disable_netherite_\w+)(:\s*)(true|false)',f,s)
    return re.sub(r'(?m)^(\s*block_equip_disabled:\s*)\S+',r'\1true',s)
ed('NoNetheritePlus/config.yml',nn)
ed('AxKoth/schedulers.yml',lambda s: re.sub(r'(?ms)^  # Daily.*?\n  times:\n.*?(?=^  random:)','  # Diamond SMP: daily 18:30 and 21:00 UK\n  times:\n  - 30 18 * * *\n  - 0 21 * * *\n',s))
ed('CMI/Translations/Locale_EN.yml',lambda s: re.sub(r"(?m)^  maintenance: '\{gcp\}Maintenance mode'","  maintenance: '&b&lDiamond SMP &7is releasing soon...'",s,1))
ed('CMI/config.yml',lambda s: re.sub(r'(?m)^(\s*Maintenance:\s*)false',r'\1true',s,1))
PY
chown -R $OWN $D/world $D/plugins "$B"
echo "== 5. Check"
echo "  maces left in crates/loot: $(grep -rIlE 'Material: MACE|material: MACE' $P/AdvancedCrates/Crates $P/FinalityBosses/loot.yml 2>/dev/null | wc -l) (want 0)"
grep -E "enabled|max-maces" $P/MaceLimiter/config.yml | head -3 | sed 's/^/  MaceLimiter /'
grep -E "netherite|block_equip" $P/NoNetheritePlus/config.yml | sed 's/^/  NNP /'
sed -n '/times:/,/random:/p' $P/AxKoth/schedulers.yml | sed 's/^/  KOTH /'
for f in $D/plugins/*/config.yml; do :; done; ls -d $P/*rystal* 2>/dev/null | sed 's/^/  CrystalPvPDisabler: /'
echo "  backup: $B ($(du -sh "$B" | cut -f1))"; echo "DONE - start the server."
