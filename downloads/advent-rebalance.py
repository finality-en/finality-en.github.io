import sys,re,json,shutil,time,yaml
p=sys.argv[1]; s=open(p,encoding='utf-8').read()
G=lambda i,n: f'give {{player}} {i} {n}'
K=lambda c,n=1: f'ac key give {{player}} {c} {n}'
CR=lambda n: f'class roll give {{player}} {n}'
CG=lambda i,n=1: f'challenge give {{player}} {i} {n}'
CO=lambda n: f'coins give {{player}} {n}'
BOOK=lambda e,l: f'give {{player}} enchanted_book[stored_enchantments={{"minecraft:{e}":{l}}}] 1'
V='challenge voucher give {player}'
days={
1:("&f16 Steak&7, &e4 Golden Apples &7+ &e500 Coins","GOLDEN_APPLE",[G('cooked_beef',16),G('golden_apple',4),CO(500)]),
2:("&aVote Key &7+ &f16 XP Bottles","TRIPWIRE_HOOK",[K('vote'),G('experience_bottle',16)]),
3:("&d1 Special Class Roll","ENDER_EYE",[CR(1)]),
4:("&b8 Diamonds &7+ &f16 Ender Pearls","DIAMOND",[G('diamond',8),G('ender_pearl',16)]),
5:("&aVote Key&7, &b8 Diamonds &7+ &e4 Golden Apples","TRIPWIRE_HOOK",[K('vote'),G('diamond',8),G('golden_apple',4)]),
6:("&eTotem &7+ &632 Golden Carrots","TOTEM_OF_UNDYING",[G('totem_of_undying',1),G('golden_carrot',32)]),
7:("&d1 Special Class Roll &7+ &#7fdfff2 Glacial Shards","ENDER_EYE",[CR(1),CG('glacial_shard',2)]),
8:("&82 Netherite Scrap&7, &5Shulker Box &7+ &e500 Coins","SHULKER_BOX",[G('netherite_scrap',2),G('shulker_box',1),CO(500)]),
9:("&#7fdfff2 Glacial Shards &7+ &f32 XP Bottles","PRISMARINE_SHARD",[CG('glacial_shard',2),G('experience_bottle',32)]),
10:("&#7fdfff&lGlacier Blade","DIAMOND_SWORD",[CG('glacier_blade')]),
11:("&aVote Key &7+ &f64 XP Bottles","EXPERIENCE_BOTTLE",[K('vote'),G('experience_bottle',64)]),
12:("&6Enchanted Golden Apple&7, &b8 Diamonds &7+ &e1,000 Coins","ENCHANTED_GOLDEN_APPLE",[G('enchanted_golden_apple',1),G('diamond',8),CO(1000)]),
13:("&#b36bff2 Astral Shards &7+ &dMending Book","ENCHANTED_BOOK",[CG('astral_shard',2),BOOK('mending',1)]),
14:("&d1 Special Class Roll","ENDER_EYE",[CR(1)]),
15:("&#b36bff&lAstral Dagger","NETHERITE_SWORD",[CG('astral_dagger')]),
16:("&8Netherite Ingot&7, &e2 Totems &7+ &e500 Coins","NETHERITE_INGOT",[G('netherite_ingot',1),G('totem_of_undying',2),CO(500)]),
17:("&aVote Key &7+ &b16 Diamonds","DIAMOND",[K('vote'),G('diamond',16)]),
18:("&a2 Vote Keys &7+ &f32 Ender Pearls","ENDER_PEARL",[K('vote',2),G('ender_pearl',32)]),
19:("&#b36bff3 Astral Crystals &7+ &dProtection IV Book","ENCHANTED_BOOK",[CG('astral_crystal',3),BOOK('protection',4)]),
20:("&#b36bff&lAstral Starfall Bow","BOW",[CG('astral_bow')]),
21:("&82 Netherite Ingots &7+ &e500 Coins","NETHERITE_INGOT",[G('netherite_ingot',2),CO(500)]),
22:("&d1 Special Class Roll &7+ &a2 Vote Keys","ENDER_EYE",[CR(1),K('vote',2)]),
23:("&5Shulker Box&7, &632 Golden Carrots &7+ &6Enchanted Golden Apple","SHULKER_BOX",[G('shulker_box',1),G('golden_carrot',32),G('enchanted_golden_apple',1)]),
24:("&dRelic Key &7+ &6KOTH Key","TRIPWIRE_HOOK",[K('relic'),K('koth')]),
}
q=lambda x: json.dumps(x,ensure_ascii=False)
L=s.split('\n')
for i,l in enumerate(L):
    m=re.match(r'^  (\d+):\s*\{',l)
    if m and int(m.group(1)) in days:
        n,ic,c=days[int(m.group(1))]; L[i]=f'  {m.group(1)}: {{name: {q(n)}, icon: {ic}, commands: {q(c)}}}'
s='\n'.join(L)
# Day 25 jackpot
s=re.sub(r'(?m)^  25:\n    name: [^\n]*\n    icon: [^\n]*\n    commands:\n(?:      - [^\n]*\n)+',
'''  25:
    name: "&6&lCHRISTMAS JACKPOT &7— 2 Class Rolls, 3 Netherite, 3 Enchanted Golden Apples, 2,000 Coins, Trophy + Mystery Present"
    icon: NETHER_STAR
    commands:
      - "give {player} enchanted_golden_apple 3"
      - "class roll give {player} 2"
      - "give {player} netherite_ingot 3"
      - "coins give {player} 2000"
''',s)
s=re.sub(r'(?ms)^      pool:.*?\n(?=^\S|^# )',
'''      pool:   # weight = % chance (adds up to 100)
        riftblade:   {weight: 5,  name: "&#b36bff&lAstral Riftblade",   commands: ["challenge give {player} astral_riftblade 1"]}
        santa_hat:   {weight: 5,  name: "&c&lSanta Hat",                commands: ["fitems santahat give {player} 1"]}
        frostfang:   {weight: 5,  name: "&b&lFrostfang",                commands: ["nexo give {player} frostfang 1"]}
        elf_cane:    {weight: 5,  name: "&a&lElf Candy Cane",           commands: ["nexo give {player} elf_candy_cane 1"]}
        vip:         {weight: 5,  name: "&e&lVIP Rank Voucher",          commands: ["challenge voucher give {player} vip_rank_voucher 1"]}
        mvp:         {weight: 3,  name: "&d&lMVP Rank Voucher",          commands: ["challenge voucher give {player} mvp_rank_voucher 1"]}
        finality:    {weight: 2,  name: "&b&lFINALITY Rank Voucher",     commands: ["challenge voucher give {player} finality_rank_voucher 1"]}
        voucher:     {weight: 15, name: "&#7fdfffa Glacier Voucher",     commands: ["challenge voucher give {player} glacier_voucher 1"]}
        armour:      {weight: 15, name: "&#7fdfffGlacier Armour Lootbox", commands: ["elitelootbox give {player} glacier_set 1"]}
        keys:        {weight: 15, name: "&a2 Finality Keys",             commands: ["ac key give {player} finality 2"]}
        vanilla:     {weight: 25, name: "&84 Netherite Ingots &f+ &63 Enchanted Golden Apples", commands: ["give {player} netherite_ingot 4", "give {player} enchanted_golden_apple 3"]}

''',s,count=1)
# Lucky roll: rarer OP tiers + new vanilla Common tier
s=re.sub(r'(?ms)^lucky-roll:\n.*?(?=^# ─|^rank-voucher-roll:)',
'''lucky-roll:
  tiers:
    - {label: "&6&l🌟 MYTHIC!", chance: 0.3, pool: mythic, broadcast: true}
    - {label: "&5&l💜 EPIC!",   chance: 1.5, pool: epic,   broadcast: true}
    - {label: "&9&l💙 RARE!",   chance: 5,   pool: rare,   broadcast: false}
    - {label: "&a&l🍀 LUCKY!",  chance: 25,  pool: common, broadcast: false}
  pools:
    mythic:
      riftblade: {weight: 1, name: "&#b36bff&lAstral Riftblade", commands: ["challenge give {player} astral_riftblade 1"]}
      santa_hat: {weight: 1, name: "&c&lSanta Hat",              commands: ["fitems santahat give {player} 1"]}
      frostfang: {weight: 1, name: "&b&lFrostfang",              commands: ["nexo give {player} frostfang 1"]}
      elf_cane:  {weight: 1, name: "&a&lElf Candy Cane",         commands: ["nexo give {player} elf_candy_cane 1"]}
    epic:
      astral:    {weight: 1, name: "&#b36bffan Astral Voucher",        commands: ["challenge voucher give {player} astral_voucher 1"]}
      glacier:   {weight: 1, name: "&#7fdfffa Glacier Voucher",        commands: ["challenge voucher give {player} glacier_voucher 1"]}
      armour:    {weight: 1, name: "&#7fdfffa Glacier Armour Lootbox", commands: ["elitelootbox give {player} glacier_set 1"]}
    rare:
      finality:  {weight: 1, name: "&aa Finality Key",          commands: ["ac key give {player} finality 1"]}
      relic:     {weight: 1, name: "&da Relic Key",             commands: ["ac key give {player} relic 1"]}
      ke:        {weight: 1, name: "&ba Kill Effect Lootbox",   commands: ["elitelootbox give {player} ke 1"]}
      rolls:     {weight: 1, name: "&da Special Class Roll",    commands: ["class roll give {player} 1"]}
    common:
      diamonds:  {weight: 1, name: "&b8 Diamonds",              commands: ["give {player} diamond 8"]}
      gapples:   {weight: 1, name: "&e8 Golden Apples",         commands: ["give {player} golden_apple 8"]}
      totem:     {weight: 1, name: "&ea Totem of Undying",      commands: ["give {player} totem_of_undying 1"]}
      xp:        {weight: 1, name: "&f32 XP Bottles",           commands: ["give {player} experience_bottle 32"]}
      scrap:     {weight: 1, name: "&8a Netherite Scrap",       commands: ["give {player} netherite_scrap 1"]}
      pearls:    {weight: 1, name: "&f16 Ender Pearls",         commands: ["give {player} ender_pearl 16"]}
      egap:      {weight: 1, name: "&6an Enchanted Golden Apple", commands: ["give {player} enchanted_golden_apple 1"]}

''',s,count=1)
s=re.sub(r'(?m)^rank-voucher-roll:\n(?:  - [^\n]*\n)+',
'''rank-voucher-roll:
  - {name: "&b&lFINALITY Rank Voucher", chance: 0.15, commands: ["challenge voucher give {player} finality_rank_voucher 1"]}
  - {name: "&d&lMVP Rank Voucher",      chance: 0.4,  commands: ["challenge voucher give {player} mvp_rank_voucher 1"]}
  - {name: "&e&lVIP Rank Voucher",      chance: 0.8,  commands: ["challenge voucher give {player} vip_rank_voucher 1"]}
''',s,count=1)
d=yaml.safe_load(s)
assert len(d['days'])==25 and abs(sum(v['weight'] for v in d['days'][25]['mystery']['pool'].values())-100)<0.01
assert len(d['lucky-roll']['tiers'])==4 and 'common' in d['lucky-roll']['pools']
shutil.copy(p,p+'.bak-%d'%time.time()); open(p,'w',encoding='utf-8').write(s)
print('rebalanced: days',len(d['days']),'| lucky tiers',[t['chance'] for t in d['lucky-roll']['tiers']],'| rank roll',[r['chance'] for r in d['rank-voucher-roll']])
