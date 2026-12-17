# Finality Diamond SMP – new season kit

Everything needed to reset Diamond SMP for a new season. All commands run on the game box with `sudo`, from the folder you copied `scripts/` into (e.g. `/tmp`).

## What's in here
| File | What it does |
|---|---|
| `scripts/1-wipe.sh` | Wipes all player data (inventories, homes, coins, votes, teams, vaults, classes, challenges, KOTH stats, leaderboards, unlocks progress), fresh Nether + End. Keeps ranks, bans, builds, warps. Dry run by default; `GO=1` to wipe. Backs everything up first. |
| `scripts/2-set-launch.sh` | Sets the new launch date/time (UK). Every unlock moves with it and it prints the new timeline. |
| `scripts/3-audit.sh` | Read-only check of everything (launch, unlocks, whitelist, warzone regen + save, Nether/End fresh, debug modes, errors). Aim for 0 FAIL. |
| `backup/diamond-smp-release.tar.gz` | Full Pterodactyl backup of Diamond exactly as it was ready for the Dec 2026 launch (plugins, configs, menus, worlds). |

## Option A – keep the current map (normal new season)
1. **Warzone**: if you changed builds, re-save it: `/cmi tppos -199.5 11 -200.5 world` → golden hoe left-click the block below; `/cmi tppos 200.5 156 199.5 world` → place a block, right-click it, break it; then console `clearblocks forget`, `ar delete warzone`, `ar create warzone` (file must be ~125 MB+).
2. **Stop Diamond** in the panel.
3. `sudo bash 1-wipe.sh` (dry run, read it) → `sudo GO=1 bash 1-wipe.sh`
4. `sudo bash 2-set-launch.sh "YYYY-MM-DD HH:MM"`
5. **Start Diamond**, then in the console (each gives a code → `lp bulkupdate confirm <code>`):
   ```
   lp bulkupdate users delete "permission ~~ ultracosmetics.%"
   lp bulkupdate users delete "permission ~~ killeffects.effect.%"
   lp bulkupdate users delete "permission ~~ killeffects.sound.%"
   lp bulkupdate users delete "permission ~~ killeffects.cosmetic.%"
   lp sync
   ```
6. `sudo bash 3-audit.sh` → 0 FAIL. Whitelist stays ON until launch; Unlocks turns it off and switches warzone regen on at launch.

## Option B – go back to the Dec 2026 release state
Restores the whole server (map, plugins, configs) to how it was at launch. Anything changed since is lost.
1. **If `diamond-smp-release` is still in the panel:** Backups → diamond-smp-release → ••• → Restore (tick "delete all files" for a clean restore).
   **If it's gone from the panel**, restore from this zip by hand (Diamond STOPPED):
   ```
   V=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906
   sudo mv $V /root/diamond-before-restore-$(date +%Y%m%d) && sudo mkdir $V
   sudo tar -xzf diamond-smp-release.tar.gz -C $V && sudo chown -R pterodactyl:pterodactyl $V
   ```
2. Then do steps 4–6 of Option A (set the launch date, cosmetics reset, audit).

## Also each season
- Discord announcements (hype / reminder / launch) are timers on the web box – re-schedule with new dates.
- Changelog draft for the season in the store admin.
- Season-specific dates in the guide/website (Nether/End/Mega KOTH dates).
- Lock the `diamond-smp-release` backup in the panel (••• → Lock) so it can never be deleted.
