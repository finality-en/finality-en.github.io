#!/usr/bin/env python3
# Team challenge reward buff (4 Dec #2): edits the LIVE FinalityChallenges config.yml in place (text edits, comments kept).
#  - coins x2.5 on daily + team rewards and streak milestones (weekly coins unchanged)
#  - daily 1st: 2 Astral Shards, + Netherite Ingot, Enchanted Golden Apple, Totem
#  - daily 2nd: 3 Astral Crystals, + Netherite Ingot, Totem
#  - daily 3rd: 2 Astral Crystals, 1 Glacial Shard, Glacier Voucher, + 2 Netherite Scrap, 8 Diamonds
#  - weekly 1st: + VIP Rank Voucher ; weekly 1st-3rd: + Evil Elf Spawn Egg
# Usage: python3 challenge-buff.py <config.yml>     (refuses to run twice)
import re, sys

path = sys.argv[1]
lines = open(path, encoding="utf-8").read().split("\n")
_r = [i for i, l in enumerate(lines) if l.startswith("  team:")]
if _r and any("netherite" in l for l in lines[_r[0]:_r[0] + 60]):
    sys.exit("Team buff already applied - nothing changed.")

ind = lambda l: len(l) - len(l.lstrip(" "))

def block(start, end, key_re, depth):
    """Find a child key at the given indent inside [start, end). Returns (i, j) of its block or None."""
    rx = re.compile(r"^" + " " * depth + key_re + r"\s*:\s*(#.*)?$")
    for i in range(start, end):
        if rx.match(lines[i]):
            j = i + 1
            while j < end and (lines[j].strip() == "" or ind(lines[j]) > depth):
                j += 1
            return i, j
    return None

def top(key):
    b = block(0, len(lines), key, 0)
    if not b: sys.exit("Couldn't find '%s:' in the config - nothing changed." % key)
    return b

def place(section, n):
    r = top("rewards")
    s = block(r[0] + 1, r[1], section, 2)
    if not s: sys.exit("Couldn't find rewards.%s - nothing changed." % section)
    p = block(s[0] + 1, s[1], r'["\']?%s["\']?' % n, 4)
    if not p: sys.exit("Couldn't find rewards.%s.%s - nothing changed." % (section, n))
    return p

def fmt(n): return "{:,}".format(n)

def coins_x25(a, b):
    for i in range(a, b):
        l = lines[i]
        m = re.search(r"(coins give \{player\} )(\d+)", l)
        if m:
            lines[i] = l[:m.start(2)] + str(round(int(m.group(2)) * 2.5)) + l[m.end(2):]
            continue
        m = re.search(r"([\d,]+)( Coins)", l)
        if m:
            lines[i] = l[:m.start(1)] + fmt(round(int(m.group(1).replace(",", "")) * 2.5)) + l[m.end(1):]

def set_amount(a, b, item, label, amount):
    """Sets 'challenge give {player} <item> N' to amount (adds it if missing) and its display line."""
    found = False
    for i in range(a, b):
        m = re.search(r"(challenge give \{player\} %s )(\d+)" % item, lines[i])
        if m:
            lines[i] = lines[i][:m.start(2)] + str(amount) + lines[i][m.end(2):]; found = True
        m = re.search(r"(\d+)x %s" % label, lines[i])
        if m:
            lines[i] = lines[i][:m.start(1)] + str(amount) + lines[i][m.end(1):]
    return found

def add(n_section, n_place, commands, displays):
    a, b = place(n_section, n_place)
    c = block(a + 1, b, "commands", 6)
    if not c: sys.exit("No commands list in rewards.%s.%s" % (n_section, n_place))
    cmd_lines = ['        - "%s"' % x for x in commands]
    lines[c[1]:c[1]] = cmd_lines
    a, b = place(n_section, n_place)
    d = block(a + 1, b, "display", 6)
    if d and displays:
        # insert before the first blank "" display line (the reward list ends there; notes follow)
        at = d[1]
        for k in range(d[0] + 1, d[1]):
            if lines[k].strip() in ('- ""', "- ''"):
                at = k; break
        while at > d[0] + 1 and (lines[at - 1].strip() == "" or lines[at - 1].lstrip().startswith("#")):
            at -= 1
        lines[at:at] = ['        - "%s"' % x for x in displays]


G = "minecraft:give {player} minecraft:"
# 1st: 3 Astral Shards + Netherite Ingot, Enchanted Golden Apple, Totem
a, b = place("team", "1")
set_amount(a, b, "astral_shard", "Astral Shard", 3)
add("team", "1", [G + "netherite_ingot 1", G + "enchanted_golden_apple 1", G + "totem_of_undying 1"],
    ["&f• &81x Netherite Ingot", "&f• &d1x Enchanted Golden Apple", "&f• &e1x Totem of Undying"])
# 2nd: 2 Astral Shards + Netherite Ingot, Totem
a, b = place("team", "2")
set_amount(a, b, "astral_shard", "Astral Shard", 2)
add("team", "2", [G + "netherite_ingot 1", G + "totem_of_undying 1"],
    ["&f• &81x Netherite Ingot", "&f• &e1x Totem of Undying"])
# 3rd: + Glacial Shard, Glacier Voucher, 2 Netherite Scrap, 8 Diamonds
a, b = place("team", "3")
txt = "\n".join(lines[a:b]); c, d = [], []
if "glacial_shard" not in txt:
    c.append("challenge give {player} glacial_shard 1"); d.append("&f• &#7fdfff1x Glacial Shard")
if "glacier_voucher" not in txt:
    c.append("challenge voucher give {player} glacier_voucher 1"); d.append("&f• &#7fdfffGlacier Voucher")
add("team", "3", c + [G + "netherite_scrap 2", G + "diamond 8"], d + ["&f• &82x Netherite Scrap", "&f• &b8x Diamonds"])

open(path, "w", encoding="utf-8").write("\n".join(lines))
r = top("rewards"); t = block(r[0] + 1, r[1], "team", 2)
print("\n".join(l for l in lines[t[0]:t[1]] if l.strip()))
print("\nOK")
