#!/usr/bin/env python3
# Turns OFF only the random Nether Events in finality-unlocks.sk (Nether/End countdowns, Nether Rush and
# season firsts keep working). Ends a running event quietly. Backs up first. Safe to run twice.
import sys, shutil, time, os
for f in sys.argv[1:]:
    if not os.path.exists(f): print("❌ not found:", f); continue
    s = open(f, encoding="utf-8").read()
    if "{finality::nev::off}" in s: print("✅ already off:", f); continue
    anchor = "    {_now} - {@nether-at} >= {@rush-length}\n"
    if s.count(anchor) != 1: print("❌ couldn't find the Nether event scheduler - nothing changed:", f); continue
    shutil.copy2(f, f + ".bak-nev-" + time.strftime("%Y%m%d-%H%M"))
    s = s.replace(anchor, anchor + "    # random Nether Events are switched off\n    {finality::nev::off} is not set\n", 1)
    s = s.replace('                broadcast "{@nev-prefix} &7From now on, &6random Nether events &7pop up every few hours. Watch chat!"\n', "")
    s += '''
# ─────────────── Random Nether Events: OFF ───────────────
on load:
    set {finality::nev::off} to true
    if {finality::nev::active} is set:
        if {finality::nev::active} is "hunt":
            execute console command "execute in minecraft:the_nether run gamerule locator_bar false"
        delete {finality::nev::active}
    delete {finality::nev::next}
    delete {finality::nev::queued}
'''
    st = os.stat(f); open(f, "w", encoding="utf-8").write(s); os.chown(f, st.st_uid, st.st_gid)
    print("✅ random Nether Events off:", f)
print("➡ In BOTH consoles: sk reload finality-unlocks")
