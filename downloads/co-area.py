#!/usr/bin/env python3
# Read-only CoreProtect area lookup (like /co lookup radius:R time:T at a spot).
# Usage: python3 co-area.py <database.db> <minutes> <x> <y> <z> [radius=15] [world=world]
import sqlite3, sys, time

db, minutes, X, Y, Z = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
R = int(sys.argv[6]) if len(sys.argv) > 6 else 15
W = sys.argv[7] if len(sys.argv) > 7 else "world"
since = int(time.time()) - minutes * 60
con = sqlite3.connect("file:" + db + "?mode=ro", uri=True)
q = lambda s, a=(): con.execute(s, a).fetchall()
ts = lambda t: time.strftime("%H:%M:%S", time.gmtime(t))
users = {r[0]: r[1] for r in q("SELECT rowid, user FROM co_user")}
mats = {r[0]: r[1].replace("minecraft:", "") for r in q("SELECT id, material FROM co_material_map")}
wids = [r[0] for r in q("SELECT id, world FROM co_world") if r[1].replace("minecraft:", "") == W]
if not wids: sys.exit("world not found: " + W)
area = "wid=? AND x BETWEEN ? AND ? AND y BETWEEN ? AND ? AND z BETWEEN ? AND ? AND time>=?"
p = [wids[0], X - R, X + R, Y - R, Y + R, Z - R, Z + R, since]
u = lambda i: users.get(i, i)
print("== area %s %d %d %d radius %d, last %d min (UTC = UK time)" % (W, X, Y, Z, R, minutes))

print("\n== BLOCKS (placed / broken / used)")
BA = {0: "BROKE", 1: "PLACED", 2: "used"}
rows = q("SELECT time,user,x,y,z,type,action,rolled_back FROM co_block WHERE " + area + " ORDER BY time", p)
for t, us, x, y, z, ty, a, rb in rows:
    print(ts(t), u(us), BA.get(a, a), mats.get(ty, ty), "@ %d %d %d" % (x, y, z), "(rolled back)" if rb else "")
if not rows: print("(none)")

print("\n== CONTAINERS (items in / out)")
rows = q("SELECT time,user,x,y,z,type,amount,action,rolled_back FROM co_container WHERE " + area + " ORDER BY time", p)
for t, us, x, y, z, ty, amt, a, rb in rows:
    print(ts(t), u(us), "PUT IN" if a == 1 else "TOOK OUT", amt, "x", mats.get(ty, ty), "@ %d %d %d" % (x, y, z), "(rolled back)" if rb else "")
if not rows: print("(none)")

print("\n== ITEMS dropped / picked up here")
IA = {0:"inv-remove",1:"inv-add",2:"DROP",3:"PICKUP",4:"ender-remove",5:"ender-add",6:"throw",7:"shoot",8:"BREAK",9:"DESTROY",10:"create",11:"sell",12:"buy"}
rows = q("SELECT time,user,x,y,z,type,amount,action FROM co_item WHERE " + area + " ORDER BY time", p)
for t, us, x, y, z, ty, amt, a in rows:
    print(ts(t), u(us), IA.get(a, a), amt, "x", mats.get(ty, ty), "@ %d %d %d" % (x, y, z))
if not rows: print("(none)")

print("\n== PLAYERS who logged in/out nearby")
rows = q("SELECT time,user,x,y,z,action FROM co_session WHERE " + area.replace(" AND time>=?", "") + " AND time>=? ORDER BY time", p)
for t, us, x, y, z, a in rows:
    print(ts(t), u(us), "JOIN" if a == 1 else "LEAVE", "@ %d %d %d" % (x, y, z))
if not rows: print("(none)")
