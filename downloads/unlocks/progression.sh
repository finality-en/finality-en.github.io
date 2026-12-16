#!/usr/bin/env bash
# Diamond progression update (16 Dec): harder Glacier/Astral crafting, Glacier Thu 24 Dec + Astral Sun 27 Dec,
# Grave Lord 4x a day, lighter challenge rewards, weapon lootbox 15%, Glacier Pickaxe: no Mending ever + durability tiers.
# Also installs FinalityUnlocks 1.0.10 (the Mending guard). Usage: sudo H=<commit> bash progression.sh  then restart Diamond.
set -e
H=${H:?set H to the commit}
P=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins
JAR=FinalityUnlocks-1.0.10.jar
SHA=10d2c388a17c5f3fe60fe4fd3d92400bda9d63e325433dfec89b5f880654f1a7
B=/root/plugin-backup-diamond-$(date +%Y%m%d-%H%M); mkdir -p "$B"
curl -fsSLo /tmp/$JAR "https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/unlocks/$JAR"
echo "$SHA  /tmp/$JAR" | sha256sum -c
U=$(stat -c %u "$P"); G=$(stat -c %g "$P")
for f in "$P"/FinalityUnlocks-*.jar; do [ -e "$f" ] && mv "$f" "$B/"; done
install -m 644 -o "$U" -g "$G" /tmp/$JAR "$P/$JAR" && echo "installed $JAR"
python3 - "$P" <<'PY'
import os, re, sys, glob, shutil, base64
p = sys.argv[1]; out = []
def edit(rel, fn, label):
    f = os.path.join(p, rel)
    if not os.path.isfile(f): print('  missing:', rel); return
    s = open(f, encoding='utf-8').read(); n = fn(s)
    if n != s:
        shutil.copy2(f, f + '.bak-prog'); st = os.stat(f); open(f, 'w', encoding='utf-8').write(n); os.chown(f, st.st_uid, st.st_gid); print('  done:', label)
    else: print('  (no change)', label)
def recipe(s, rid, new):
    return re.sub(r'(?m)^  ' + rid + r':\n(?:    .*\n|      .*\n)*', new, s, count=1)
def recipes(s):
    s = recipe(s, 'glacial_shard', '''  glacial_shard:
    result: {nexo: glacial_shard}
    shape: ["BPB", "PEP", "BPB"]
    ingredients:
      B: {material: BLUE_ICE}
      P: {material: PACKED_ICE}
      E: {material: ECHO_SHARD}
    site: {name: "Glacial Shard", group: glacier}
''')
    s = recipe(s, 'glacier_blade', '''  glacier_blade:
    result: {nexo: glacier_blade}
    shape: ["WGW", "GSG", "WGW"]
    ingredients:
      G: {nexo: glacial_shard}
      W: {material: POWDER_SNOW_BUCKET}
      S: {material: DIAMOND_SWORD}
    announce: true
    sound: {name: block.glass.break, volume: 1.0, pitch: 0.6}
    site: {name: "Glacier Blade", group: glacier, image: glacier_blade}
''')
    s = recipe(s, 'glacier_pickaxe_tier1', '''  glacier_pickaxe_tier1:
    result: {nexo: glacier_pickaxe_1}
    shape: ["WGW", "GPG", "WGW"]
    ingredients:
      G: {nexo: glacial_shard}
      W: {material: POWDER_SNOW_BUCKET}
      P: {material: NETHERITE_PICKAXE}
    announce: true
    sound: {name: block.anvil.use, volume: 0.7, pitch: 1.5}
    site: {name: "Glacier Pickaxe I", group: glacier, image: glacier_pickaxe}
''')
    s = recipe(s, 'astral_shard', '''  astral_shard:
    result: {nexo: astral_shard}
    shape: ["XXX", "XXX", "___"]
    ingredients:
      X: {nexo: astral_crystal}
    site: {name: "Astral Shard", group: astral}
''')
    return s
edit('FinalityRecipes/config.yml', recipes, 'recipes: Glacial Shard (blue ice), Glacier Blade + Pickaxe I (powder snow), Astral Shard (6 crystals)')
def unlocks(s):
    s = re.sub(r'(\n  glacier:\n    at: )"[^"]*"[^\n]*', r'\1"+5d6h"           # Thu 24 Dec, 19:00', s)
    s = re.sub(r'(\n  astral:\n    at: )"[^"]*"[^\n]*', r'\1"+8d6h"           # Sun 27 Dec, 19:00', s)
    if 'no-mending-items' not in s:
        s = s.rstrip('\n') + '\n\n# These custom items can never have Mending (anvils blocked, stripped wherever it appears, never repairs)\nno-mending-items: [glacier_pickaxe_1, glacier_pickaxe_2, glacier_pickaxe_3]\n'
    return s
edit('FinalityUnlocks/config.yml', unlocks, 'unlocks: Glacier Thu 24 Dec, Astral Sun 27 Dec, no Mending on Glacier Pickaxes')
def grave(s):
    for m in reversed(list(re.finditer(r'(?m)^  grave_lord:\n((?:    .*\n|\n)*)', s))):
        b = m.group(1)
        if not re.search(r'(?m)^      times:', b): continue
        b2 = re.sub(r'(?m)^(      times:)(?:[ \t]*\[[^\n]*\])?\n(?:      - .*\n)*', r"\1 ['13:30', '16:30', '20:00', '22:30']\n", b, count=1)
        s = s[:m.start(1)] + b2 + s[m.end(1):]
    return s
edit('FinalityBosses/config.yml', grave, 'Grave Lord: 13:30, 16:30, 20:00, 22:30 UK')
edit('FinalityChallenges/config.yml', lambda s: re.sub(r'(challenge give \{player\} (?:astral_crystal|glacial_shard|astral_shard) )(\d+)', lambda m: m.group(1) + str(int(m.group(2)) - 1 if int(m.group(2)) >= 3 else m.group(2)), s), 'challenges: shard/crystal rewards of 3+ cut by 1')
def nexo(s):
    for tier, dura in (('1', 1300), ('2', 1650), ('3', 2031)):
        m = re.search(r'(?m)^glacier_pickaxe_' + tier + r':\n((?:  .*\n|\n)*)', s)
        if not m: continue
        b = m.group(1)
        b = re.sub(r'(?m)^    mending: \d+\n', '', b)
        if re.search(r'(?m)^    (?:durability|max_damage):', b): b = re.sub(r'(?m)^(    (?:durability|max_damage):).*$', r'\g<1> ' + str(dura), b)
        else: b = re.sub(r'(?m)^(  Components:\n)', r"\1    max_damage: " + str(dura) + '\n', b, count=1)
        s = s[:m.start(1)] + b + s[m.end(1):]
    return s
edit('Nexo/items/tools.yml', nexo, 'Glacier Pickaxe: no built-in Mending, durability I 1300 / II 1650 / III 2031')
def lootbox(s):
    W = {'glacier_blade': '20.0', 'astral_riftblade': '13.4', 'astral_bow': '13.4'}
    def fix(m):
        block = m.group(0); t = ''.join(x.strip() for x in block.split('\n')[1:])
        try: raw = base64.b64decode(t.split('@;;')[1] + '==').decode('latin-1')
        except Exception: return block
        for k, w in W.items():
            if k in raw: return re.sub(r'^(- \|-\n  )[0-9.]+@;;', r'\g<1>' + w + '@;;', block)
        return block
    return re.sub(r'- \|-\n(?:  .*\n)+', fix, s)
edit('EliteLootbox/lootbox/box_working_with_new_items.yml', lootbox, 'weapon lootbox: custom weapon chance 21% -> 15%')
PY
echo
echo "Done. Restart Diamond (Nexo, recipes, bosses, challenges and lootboxes all reload on start)."
