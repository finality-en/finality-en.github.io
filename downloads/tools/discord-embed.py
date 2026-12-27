#!/usr/bin/env python3
"""Posts a Finality embed through a channel webhook. Usage: discord-embed.py <rules|how-to-join|koth|bosses> [message id to edit]
Asks for the webhook link without showing it, and never saves it."""
import getpass, json, os, re, sys, urllib.error, urllib.request
IMG = "https://raw.githubusercontent.com/finality-en/finality-en.github.io/ea132ef2172296b1dc9afb4cdce1614f1bb2157c/img/discord/"
ICE = 0x7FD8FF
P = {
"rules": ("Finality Rules", """By being in this server, you agree to follow these rules.

**1. Be respectful**
No toxicity, harassment or unnecessary drama.

**2. No hate**
Racism, sexism, homophobia or any other bigotry is not allowed in any channel.

**3. Keep it clean**
No NSFW or inappropriate images, links or videos.

**4. Protect people's privacy**
Never post anyone's personal information. Doxxing and DDoS threats are banned, even as a joke.

**5. No advertising**
Don't promote other Minecraft servers or Discords, here or in members' DMs.

**6. No selling**
Don't sell or trade anything for real money in this Discord.

**7. No spam**
This applies to every channel.

**8. Respect staff**
Listen to staff and don't tag them. If you need help, open a ticket.

**9. No impersonation**
Don't pretend to be staff, a YouTuber or anyone else.

**10. Use common sense**
Don't look for loopholes or get others to break the rules.""", "Breaking these rules can lead to a warning, mute, kick or ban."),
"how-to-join": ("How to Join", """**Server IP**
```
finalitymc.org
```
**1.** Open Minecraft **Java Edition 1.21.11**
**2.** Go to **Multiplayer → Add Server**
**3.** Paste the IP and join
**4.** Pick a server in the hub

**Diamond SMP**
Survival with no maces and no netherite armour.

**SpearMace SMP**
Survival with spears, maces and custom gear.

**Finality FFA**
Jump in and fight, 24/7.

[Website](https://finalitymc.org) • [Diamond guide](https://finalitymc.org/guide/diamond/)""", "Need help? Open a ticket."),
"koth": ("King of the Hill", """**Every day at 18:30 and 21:00 UK on Diamond SMP**

Hold the hill to win keys, coins, gapples and class rolls.

**Winners sit out the next one**
If your team wins, you can't go on the hill for the next KOTH. You can still fight around it.

**No helping other teams win**
Staff can take the prize back.""", "Finality Network"),
"bosses": ("Grave Lord", """**Every night at 20:00 UK on Diamond SMP**

**Top 3 damage** win the big prizes, with only one per team.

**Everyone who does their part** gets coins, XP, golden apples and a Vote Key.""", "Finality Network"),
}
k = sys.argv[1] if len(sys.argv) > 1 else ""
if k not in P: sys.exit("Usage: discord-embed.py <" + "|".join(P) + "> [message id to edit]")
mid = sys.argv[2] if len(sys.argv) > 2 else ""
if mid and not mid.isdigit(): sys.exit("The message id should only be numbers.")
url = getpass.getpass("Webhook link (hidden, nothing shows as you paste): ").strip().split("?")[0].rstrip("/")
if not re.fullmatch(r"https://(?:\w+\.)?discord(?:app)?\.com/api/webhooks/\d+/[\w-]+", url) and not os.environ.get("TEST"): sys.exit("❌ That isn't a Discord webhook link. Nothing sent.")
def go(method, u, body=None):
    r = urllib.request.Request(u, method=method, data=json.dumps(body).encode() if body else None,
        headers={"Content-Type": "application/json", "User-Agent": "Finality-Embeds (https://finalitymc.org, 1.0)"})
    try:
        with urllib.request.urlopen(r, timeout=30) as f: return json.loads(f.read())
    except urllib.error.HTTPError as e: sys.exit(f"❌ Discord said {e.code}: {e.read().decode(errors='replace')[:200]}")
    except urllib.error.URLError as e: sys.exit(f"❌ Couldn't reach Discord ({e.reason}). Nothing sent.")
w = go("GET", url)
t, d, foot = P[k]
body = {"embeds": [{"color": ICE, "image": {"url": IMG + k + ".jpg"}}, {"title": t, "color": ICE, "description": d, "footer": {"text": foot}}], "allowed_mentions": {"parse": []}}
print(f'Webhook: "{w.get("name")}". It will {"edit your " + k + " message" if mid else "post: " + t}.')
if input("Type yes to send: ").strip().lower() != "yes": sys.exit("Nothing sent.")
m = go("PATCH", f"{url}/messages/{mid}", body) if mid else go("POST", url + "?wait=true", body)
print("✅ Done. Message id (keep it, you need it to edit this later):", m["id"])
