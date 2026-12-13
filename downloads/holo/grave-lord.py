#!/usr/bin/env python3
# Restyles the Diamond SMP CMI hologram "grave_lord_info". Usage: grave-lord.py <1|2|3|restore>
import re, shutil, sys, os
F = "/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins/CMI/Saves/Holograms.yml"
BAK = F + ".bak-grave-original"
style = sys.argv[1] if len(sys.argv) > 1 else ""
if style == "restore":
    shutil.copy2(BAK, F); print("✅ Original Grave Lord hologram restored -> run: cmi reload"); sys.exit()
T = "{#E6E1C8>}&l☠ GRAVE LORD ☠{#B3242F<}"
STYLES = {
 # 1: same look, dark see-through panel behind it, red arrows
 "1": (140, [
  T, "&7The pit boss of &bDiamond SMP", "&7Next rise: &f%finalitybosses_next_grave_lord%", " ",
  "&fBring a team &7(5-10+ players)", "&cPvP is OFF &7in the warzone while he lives", " ",
  "&f&lHIS ATTACKS",
  "&c» &fIron Cage &7- lava + Marrow Mites, kill them",
  "&c» &fGrave Smash &7- true damage, leave the red ring",
  "&c» &fArrow Storm &7- archers on the edge, keep moving",
  "&c» &fLightning Storm &7- hits everyone within 50 blocks",
  "&c» &fWithered + Risen &7- his minions, &a+5 coins &7each", " ",
  "&6&lREWARDS",
  "&6Top 3 damage &7win reward vouchers &7(relic + finality keys)",
  "&7Loot chests for everyone + rare &6&lJACKPOT &7chests",
  "&b2% &7chance at &f&lMarrowfang Sword"]),
 # 2: no panel, no grey at all - white/yellow body, bold red/gold headers
 "2": (0, [
  "{#FFFFFF>}&l☠ GRAVE LORD ☠{#FF2A2A<}", "&fThe pit boss of &b&lDiamond SMP", "&eNext rise: &f&l%finalitybosses_next_grave_lord%", " ",
  "&f&lBring a team &e(5-10+ players)", "&c&lPvP is OFF &fin the warzone while he lives", " ",
  "&c&l⚔ HIS ATTACKS ⚔",
  "&c» &e&lIron Cage &f- lava + Marrow Mites, kill them",
  "&c» &e&lGrave Smash &f- true damage, leave the red ring",
  "&c» &e&lArrow Storm &f- archers on the edge, keep moving",
  "&c» &e&lLightning Storm &f- hits everyone within 50 blocks",
  "&c» &e&lWithered + Risen &f- his minions, &a&l+5 coins &feach", " ",
  "&6&l✦ REWARDS ✦",
  "&6&lTop 3 damage &fwin reward vouchers &e(relic + finality keys)",
  "&fLoot chests for everyone + rare &6&lJACKPOT &fchests",
  "&b&l2% &fchance at &d&lMarrowfang Sword"]),
 # 3: blood & bone - near-solid dark panel, hex colours
 "3": (200, [
  "{#FF3B3B>}&l☠ GRAVE LORD ☠{#FFD27F<}", "{#D9D9D9}The pit boss of {#5CE1FF}Diamond SMP", "{#D9D9D9}Next rise: {#FFD27F}%finalitybosses_next_grave_lord%", " ",
  "{#FFFFFF}Bring a team {#BFBFBF}(5-10+ players)", "{#FF4D4D}PvP is OFF {#D9D9D9}in the warzone while he lives", " ",
  "{#FF4D4D}&lHIS ATTACKS",
  "{#FF4D4D}» {#FFFFFF}Iron Cage {#BFBFBF}- lava + Marrow Mites, kill them",
  "{#FF4D4D}» {#FFFFFF}Grave Smash {#BFBFBF}- true damage, leave the red ring",
  "{#FF4D4D}» {#FFFFFF}Arrow Storm {#BFBFBF}- archers on the edge, keep moving",
  "{#FF4D4D}» {#FFFFFF}Lightning Storm {#BFBFBF}- hits everyone within 50 blocks",
  "{#FF4D4D}» {#FFFFFF}Withered + Risen {#BFBFBF}- his minions, {#7CFF6B}+5 coins {#BFBFBF}each", " ",
  "{#FFC23D}&lREWARDS",
  "{#FFC23D}Top 3 damage {#D9D9D9}win reward vouchers {#BFBFBF}(relic + finality keys)",
  "{#D9D9D9}Loot chests for everyone + rare {#FFC23D}JACKPOT {#D9D9D9}chests",
  "{#5CE1FF}2% {#D9D9D9}chance at {#FFFFFF}Marrowfang Sword", " ",
  "{#FF3B3B}&lLAST WINNERS",
  "{#FFD700}#1 {#FFFFFF}%finalitybosses_last_grave_lord_1_name% {#BFBFBF}- {#FF4D4D}%finalitybosses_last_grave_lord_1_damage% {#BFBFBF}dmg",
  "{#D9D9D9}#2 {#FFFFFF}%finalitybosses_last_grave_lord_2_name% {#BFBFBF}- {#FF4D4D}%finalitybosses_last_grave_lord_2_damage% {#BFBFBF}dmg",
  "{#CD7F32}#3 {#FFFFFF}%finalitybosses_last_grave_lord_3_name% {#BFBFBF}- {#FF4D4D}%finalitybosses_last_grave_lord_3_damage% {#BFBFBF}dmg"]),
}
if style not in STYLES: print("usage: grave-lord.py <1|2|3|restore>"); sys.exit(1)
alpha, lines = STYLES[style]
s = open(F, encoding="utf-8").read()
m = re.search(r"(?ms)^grave_lord_info:\n.*?(?=^\S|\Z)", s)
if not m: print("❌ grave_lord_info not found - nothing changed"); sys.exit(1)
if not os.path.exists(BAK): shutil.copy2(F, BAK)
blk = m.group(0)
blk = re.sub(r"(?m)^    BAlpha: .*$", "    BAlpha: %d" % alpha, blk) if "BAlpha:" in blk else blk.replace("  Text:\n", "  Text:\n    BAlpha: %d\n" % alpha, 1)
body = "".join("  - '%s'\n" % l.replace("'", "''") for l in lines)
blk = re.sub(r"(?ms)^  Lines:\n(?:  - .*?\n)+", "  Lines:\n" + body, blk)
st = os.stat(F)
open(F, "w", encoding="utf-8").write(s[:m.start()] + blk + s[m.end():])
os.chown(F, st.st_uid, st.st_gid)
print("✅ Grave Lord hologram -> style %s -> now run in the Diamond console: cmi reload" % style)
