#!/usr/bin/env python3
# Makes every "X Coins" display line in rewards: match the coins its commands actually give.
import re, sys
p = sys.argv[1]; L = open(p, encoding="utf-8").read().split("\n")
ind = lambda l: len(l) - len(l.lstrip(" "))
try: r0 = next(i for i, l in enumerate(L) if re.match(r"^rewards\s*:", l))
except StopIteration: sys.exit("no rewards: section")
r1 = next((i for i in range(r0 + 1, len(L)) if L[i].strip() and not L[i].startswith(" ") and not L[i].startswith("#")), len(L))
fixed = 0; i = r0 + 1
while i < r1:
    if re.match(r'^    ["\']?\d+["\']?\s*:', L[i]):           # a place block ("1": "2": ...)
        j = i + 1
        while j < r1 and (not L[j].strip() or ind(L[j]) > 4): j += 1
        coins = [int(m.group(1)) for k in range(i, j) for m in [re.search(r"coins give \{player\} (\d+)", L[k])] if m]
        if coins:
            want = "{:,}".format(sum(coins))
            for k in range(i, j):
                m = re.search(r"&e([\d,]+) Coins", L[k])
                if m and m.group(1) != want:
                    print("line %d: %s -> %s Coins" % (k + 1, m.group(1), want)); L[k] = L[k][:m.start(1)] + want + L[k][m.end(1):]; fixed += 1
        i = j
    else: i += 1
open(p, "w", encoding="utf-8").write("\n".join(L)); print("fixed %d display line(s)" % fixed)
