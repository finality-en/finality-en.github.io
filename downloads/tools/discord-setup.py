#!/usr/bin/env python3
"""Builds the Finality Discord layout (roles, channels, permissions) on a server your own bot is in.
Asks for the bot token without showing it, never saves it. Safe to run twice: skips what already exists.
CLEAN=1 also deletes every other channel, after asking."""
import getpass, json, os, sys, time, urllib.error, urllib.request
API = os.environ.get("API", "https://discord.com/api/v10")
b = lambda *n: sum(1 << i for i in n)
VIEW, SEND, HIST, REACT, CONNECT, SPEAK, PING = b(10), b(11), b(16), b(6), b(20), b(21), b(17)
THREADS = b(35, 36, 38)
HELPER = b(13, 40, 34)                       # delete messages, timeout, threads
MOD = HELPER | b(1, 2, 7, 22, 24, 27)        # kick, ban, audit log, voice mute/move, nicknames
ADMIN = MOD | b(4, 5, 28, 29, 17)            # channels, server, roles, webhooks, @everyone
ROLES = [  # top to bottom: name, colour, permissions, shown separately
    ("Owner", 0xFF4582, b(3), True), ("Admin", 0xE74C3C, ADMIN, True), ("Mod", 0x4EFF93, MOD, True),
    ("Helper", 0x5DADE2, HELPER, True), ("Media", 0xB388FF, 0, True), ("Member", 0x7FD8FF, 0, False),
    ("KOTH Ping", 0xFFD166, 0, False), ("Boss Ping", 0x9B6BFF, 0, False), ("Update Ping", 0x7FE7C4, 0, False)]
STAFF = ("Admin", "Mod", "Helper")
LAYOUT = [  # category, kind, channels (name, topic) - voice channels are ("name", limit)
    ("IMPORTANT", "read", [("📣┇announcements", "Big news and events."), ("📜┇rules", "Read before you play."),
        ("🔧┇updates", "Every change to the servers."), ("🔗┇how-to-join", "IP: finalitymc.org"),
        ("🔔┇ping-roles", "Pick what you get pinged for.")]),
    ("COMMUNITY", "open", [("💬┇general", "Chat about anything Finality."), ("📸┇clips", "Your best clips and screenshots."),
        ("🤝┇find-a-team", "Looking for teammates? Post here."), ("💡┇suggestions", "Ideas for the servers."),
        ("🎉┇giveaways", "Giveaways run by staff."), ("🤖┇bot-commands", "Use bots here.")]),
    ("EVENTS", "read", [("👑┇koth", "KOTH: 18:30 and 21:00 UK, every day."), ("💀┇bosses", "Grave Lord: every night at 20:00 UK.")]),
    ("SUPPORT", "read", [("🎫┇tickets", "Open a ticket for help, ban appeals or purchases.")]),
    ("VOICE", "voice", [("🔊┇General", 0), ("🔊┇Team 1", 5), ("🔊┇Team 2", 5)]),
    ("STAFF", "staff", [("📌┇staff-rules", "How we run things."), ("🔒┇staff-chat", "Staff only."),
        ("📋┇mod-logs", "Bot logs."), ("🔒┇Staff Call", 0)])]
READ_ONLY = {"🎉┇giveaways"}
VOICE = {"🔒┇Staff Call"}

def call(method, path, body=None):
    for _ in range(8):
        r = urllib.request.Request(API + path, method=method, data=None if body is None else json.dumps(body).encode(),
            headers={"Authorization": "Bot " + TOKEN, "Content-Type": "application/json",
                     "User-Agent": "DiscordBot (https://finalitymc.org, 1.0)"})
        try:
            with urllib.request.urlopen(r, timeout=30) as f:
                d = f.read(); time.sleep(PAUSE); return json.loads(d) if d else None
        except urllib.error.HTTPError as e:
            t = e.read().decode(errors="replace")
            if e.code == 429:
                try: w = float(json.loads(t).get("retry_after", 2))
                except ValueError: w = 5
                time.sleep(w + .3); continue
            raise RuntimeError(f"Discord said {e.code}: {t[:200]}")
    raise RuntimeError("Discord kept rate limiting. Wait a few minutes and run it again.")

PAUSE = float(os.environ.get("PAUSE", ".4"))
TOKEN = getpass.getpass("Bot token (hidden, nothing shows as you paste): ").strip()
try: guilds = call("GET", "/users/@me/guilds")
except RuntimeError as e: sys.exit(f"❌ {e}\nCheck the token.")
if len(guilds) != 1: sys.exit(f"❌ The bot is in {len(guilds)} servers. Put it in only the one you want to set up.")
G, gname = guilds[0]["id"], guilds[0]["name"]
if not int(guilds[0]["permissions"]) & b(3): sys.exit("❌ The bot needs Administrator for the setup. Invite it again with that ticked.")
have = call("GET", f"/guilds/{G}/channels")
print(f"\nServer: {gname}  ({len(have)} channels and categories now)")
print("Adds:", len(ROLES), "roles,", len(LAYOUT), "categories,", sum(len(c[2]) for c in LAYOUT), "channels.")
if input("Type yes to build it: ").strip().lower() != "yes": sys.exit("Nothing changed.")

roles = {r["name"]: r for r in call("GET", f"/guilds/{G}/roles")}
ev = roles["@everyone"]
if int(ev["permissions"]) & PING:
    call("PATCH", f"/guilds/{G}/roles/{G}", {"permissions": str(int(ev["permissions"]) & ~PING)}); print("✅ @everyone pings off for normal members")
for n, col, perm, hoist in ROLES:
    if n in roles: print("•  role exists, left alone:", n); continue
    roles[n] = call("POST", f"/guilds/{G}/roles", {"name": n, "color": col, "permissions": str(perm), "hoist": hoist, "mentionable": False})
    print("✅ role", n)

def rule(i, allow=0, deny=0): return {"id": i, "type": 0, "allow": str(allow), "deny": str(deny)}
def perms(kind):
    if kind == "read": return [rule(G, VIEW | HIST, SEND | THREADS), rule(roles["Admin"]["id"], SEND | THREADS)]
    if kind == "staff": return [rule(G, 0, VIEW | CONNECT)] + [rule(roles[s]["id"], VIEW | SEND | HIST | CONNECT | SPEAK) for s in STAFF]
    return []
keep = set()
for cat, kind, chans in LAYOUT:
    c = next((x for x in have if x["type"] == 4 and x["name"] == cat), None)
    if not c: c = call("POST", f"/guilds/{G}/channels", {"name": cat, "type": 4, "permission_overwrites": perms(kind)}); print("✅ category", cat)
    keep.add(c["id"])
    for n, x in chans:
        old = next((h for h in have if h["name"] == n and h.get("parent_id") == c["id"]), None)
        if old: keep.add(old["id"]); print("•  exists:", n); continue
        body = {"name": n, "parent_id": c["id"], "permission_overwrites": perms("read" if n in READ_ONLY else kind)}
        if kind == "voice" or n in VOICE: body.update(type=2, user_limit=x)
        else: body.update(type=0, topic=x)
        keep.add(call("POST", f"/guilds/{G}/channels", body)["id"]); print("✅ channel", n)

if os.environ.get("CLEAN") == "1":
    gone = sorted((h for h in have if h["id"] not in keep), key=lambda h: h["type"] == 4)
    if gone:
        print("\nOLD CHANNELS TO DELETE (their messages go too, this can't be undone):")
        for h in gone: print("  -", h["name"][:50])
        if input(f"Type the server name ({gname}) to delete them, or press Enter to keep them: ").strip() == gname:
            for h in gone:
                try: call("DELETE", f"/channels/{h['id']}"); print("🗑 ", h["name"][:50])
                except RuntimeError as e: print("⚠  kept", h["name"][:50], "-", e)
        else: print("Old channels kept.")
print("\n✅ Done. Now kick the bot and reset its token.")
