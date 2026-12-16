#!/usr/bin/env bash
# Read-only: how players get custom gear on Diamond (recipes, lootboxes, crates, boss loot, shop, challenges).
# Writes everything to /tmp/progression-dump.txt for Claude. Secrets are hidden.
D=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
OUT=/tmp/progression-dump.txt
python3 - "$D" > $OUT <<'PY'
import os, re, sys, glob
d = sys.argv[1]
def show(pattern, title, limit=40000):
    fs = sorted(glob.glob(os.path.join(d, pattern), recursive=True))
    print(f'\n########## {title} ({len(fs)} files)')
    for f in fs:
        if '.bak' in f or os.path.isdir(f): continue
        s = open(f, encoding='utf-8', errors='replace').read()
        s = re.sub(r'(?im)^(\s*[\w\-]*(password|token|secret|webhook|license|key-?code)[\w\-]*\s*:).*$', r'\1 <hidden>', s)
        print(f'\n===== {os.path.relpath(f, d)}\n' + s[:limit])
show('FinalityRecipes/*.yml', 'FinalityRecipes (custom crafting recipes)')
show('EliteLootbox/**/*.yml', 'EliteLootbox (lootboxes)')
show('AdvancedCrates/crates/**/*.yml', 'AdvancedCrates crates')
show('FinalityBosses/loot.yml', 'Boss loot')
show('FinalityChallenges/config.yml', 'Challenges (rewards / vouchers)', 20000)
show('LimitCrafting/*.yml', 'LimitCrafting')
show('EconomyShopGUI-Premium/shops/*.yml', 'Coin shop items')
show('FinalityItems/config.yml', 'FinalityItems (perks, coin drops, boss weapons)', 30000)
print('\n########## Nexo item ids (custom gear list)')
for f in sorted(glob.glob(d + '/Nexo/items/**/*.yml', recursive=True)):
    s = open(f, encoding='utf-8', errors='replace').read()
    ids = re.findall(r'(?m)^([A-Za-z0-9_\-]+):\s*$', s)
    print(f'  {os.path.relpath(f, d)}: ' + ', '.join(ids))
PY
echo "Saved $(wc -c < $OUT) bytes to $OUT - send that file to Claude."
