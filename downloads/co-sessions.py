#!/usr/bin/env python3
# Read-only: when and how long a player plays, from CoreProtect logins/logouts.
# Usage: python3 co-sessions.py <database.db> <days> <name-part>
import sqlite3, sys, time
from collections import defaultdict
db, days, pat = sys.argv[1], int(sys.argv[2]), sys.argv[3].lower()
since = int(time.time()) - days * 86400
con = sqlite3.connect("file:" + db + "?mode=ro", uri=True)
users = [(r[0], r[1]) for r in con.execute("SELECT rowid, user FROM co_user") if r[1] and pat in r[1].lower()]
if not users: sys.exit("no player matching '%s'" % pat)
uk = lambda t: time.strftime("%a %d %b %H:%M", time.localtime(t))
for uid, name in users:
    rows = con.execute("SELECT time, action FROM co_session WHERE user=? AND time>=? ORDER BY time", (uid, since)).fetchall()
    sessions, start = [], None
    for t, a in rows:
        if a == 1:
            if start is not None: sessions.append((start, t, True))   # missing leave (crash) - cut at next join
            start = t
        elif start is not None:
            sessions.append((start, t, False)); start = None
    if start is not None: sessions.append((start, int(time.time()), "online"))
    print("== %s - last %d days (UK time)" % (name, days))
    if not sessions: print("(no logins)"); continue
    total = sum(e - s for s, e, _ in sessions)
    per_day, hours = defaultdict(int), defaultdict(int)
    for s, e, _ in sessions:
        per_day[time.strftime("%a %d %b", time.localtime(s))] += e - s
        t = s
        while t < e:
            hours[time.localtime(t).tm_hour] += min(3600 - t % 3600, e - t); t += 3600 - t % 3600
    active = len(per_day)
    print("sessions: %d | total: %dh %02dm | days played: %d/%d | avg per day played: %dh %02dm" % (
        len(sessions), total // 3600, total % 3600 // 60, active, days, total // active // 3600, total // active % 3600 // 60))
    print("\n-- per day")
    for d, sec in per_day.items(): print("  %s  %dh %02dm" % (d, sec // 3600, sec % 3600 // 60))
    print("\n-- usual hours (UK, share of total playtime)")
    top = max(hours.values())
    for h in range(24):
        if hours[h]: print("  %02d:00  %-30s %d%%" % (h, "#" * max(1, round(hours[h] / top * 30)), round(hours[h] / total * 100)))
    print("\n-- sessions")
    for s, e, f in sessions:
        print("  %s -> %s  (%dh %02dm)%s" % (uk(s), time.strftime("%H:%M", time.localtime(e)), (e - s) // 3600, (e - s) % 3600 // 60,
              "  [still online]" if f == "online" else ("  [no logout logged]" if f else "")))
    print()
