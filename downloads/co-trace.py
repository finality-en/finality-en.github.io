#!/usr/bin/env python3
# Read-only CoreProtect trace: who had an item, where it went.
# Usage: python3 co-trace.py <coreprotect database.db> <minutes> <name-pattern>... [--item BOW]
import sqlite3, sys, time, datetime

args = sys.argv[1:]
item = "BOW"
if "--item" in args:
    i = args.index("--item"); item = args[i + 1].upper(); del args[i:i + 2]
db, minutes, pats = args[0], int(args[1]), [p.lower() for p in args[2:]]
since = int(time.time()) - minutes * 60
con = sqlite3.connect("file:" + db + "?mode=ro", uri=True)
q = lambda s, a=(): con.execute(s, a).fetchall()

def ts(t): return time.strftime("%H:%M:%S", time.gmtime(t))
users = {r[0]: r[1] for r in q("SELECT rowid, user FROM co_user")}
mats = {r[0]: r[1] for r in q("SELECT id, material FROM co_material_map")}
worlds = {r[0]: r[1] for r in q("SELECT id, world FROM co_world")}
match = [uid for uid, n in users.items() if n and any(p in n.lower() for p in pats)]
print("== players matched:", ", ".join(users[u] for u in match) or "NONE")
want = [m for m, n in mats.items() if item in n.upper()]
print("== item materials:", ", ".join(mats[m] for m in want))

IA = {0:"inv-remove",1:"inv-add",2:"DROP",3:"PICKUP",4:"ender-remove",5:"ender-add",6:"throw",
      7:"shoot",8:"BREAK",9:"DESTROY",10:"create",11:"sell",12:"buy"}
def where(w, x, y, z): return "%s %d %d %d" % (worlds.get(w, w).replace("minecraft:", ""), x, y, z)

print("\n== logins/logouts")
if match:
    for t, u, w, x, y, z, a in q("SELECT time,user,wid,x,y,z,action FROM co_session WHERE time>=? AND user IN (%s) ORDER BY time" % ",".join("?" * len(match)), [since] + match):
        print(ts(t), users[u], "JOIN" if a == 1 else "LEAVE", where(w, x, y, z))

def items(cond, params):
    rows = q("SELECT time,user,wid,x,y,z,type,amount,action FROM co_item WHERE time>=? AND " + cond + " ORDER BY time", [since] + params)
    for t, u, w, x, y, z, ty, amt, a in rows:
        print(ts(t), users.get(u, u), IA.get(a, a), amt, "x", mats.get(ty, ty), "@", where(w, x, y, z))
    if not rows: print("(none)")

if want:
    print("\n== every %s event by ANYONE (drops, pickups, breaks, destroys)" % item)
    items("type IN (%s)" % ",".join("?" * len(want)), want)
    print("\n== %s in/out of containers by anyone" % item)
    rows = q("SELECT time,user,wid,x,y,z,type,amount,action FROM co_container WHERE time>=? AND type IN (%s) ORDER BY time" % ",".join("?" * len(want)), [since] + want)
    for t, u, w, x, y, z, ty, amt, a in rows:
        print(ts(t), users.get(u, u), "PUT IN" if a == 1 else "TOOK OUT", amt, "x", mats.get(ty, ty), "@", where(w, x, y, z))
    if not rows: print("(none)")
if match:
    print("\n== ALL item events for matched players")
    items("user IN (%s)" % ",".join("?" * len(match)), match)
    print("\n== commands by matched players")
    for t, u, m in q("SELECT time,user,message FROM co_command WHERE time>=? AND user IN (%s) ORDER BY time" % ",".join("?" * len(match)), [since] + match):
        print(ts(t), users[u], m)
    print("\n== chat by matched players")
    for t, u, m in q("SELECT time,user,message FROM co_chat WHERE time>=? AND user IN (%s) ORDER BY time" % ",".join("?" * len(match)), [since] + match):
        print(ts(t), users[u], m)
print("\n(times are UTC = UK time; window: last %d min)" % minutes)
