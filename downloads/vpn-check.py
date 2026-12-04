#!/usr/bin/env python3
# Who's online now (from each server's latest.log) and are they on a VPN / proxy / hosting IP?
# Looks IPs up via ip-api.com (proxy + hosting flags). Prints names + verdict + provider only - never the IPs.
# Usage: python3 vpn-check.py <latest.log> [<latest.log> ...]
import json, re, sys, urllib.request
join = re.compile(r"\]: (\w{2,16})\[/([0-9a-fA-F.:]+):\d+\] logged in")
leave = re.compile(r"\]: (\w{2,16}) (lost connection|left the game)")
online = {}
for path in sys.argv[1:]:
    for line in open(path, encoding="utf-8", errors="replace"):
        m = join.search(line)
        if m: online[m.group(1)] = m.group(2); continue
        m = leave.search(line)
        if m: online.pop(m.group(1), None)
if not online: sys.exit("Nobody online (or no join lines in the log).")
ips = sorted(set(online.values()))
local = [i for i in ips if re.match(r"^(127\.|10\.|192\.168\.|172\.(1[6-9]|2\d|3[01])\.)", i)]
if local and len(local) == len(ips):
    sys.exit("All players show a local IP - the server isn't seeing real IPs (check Velocity forwarding).")
req = urllib.request.Request("http://ip-api.com/batch?fields=status,query,proxy,hosting,isp,org,countryCode",
                             data=json.dumps(ips).encode(), headers={"Content-Type": "application/json"})
res = {r["query"]: r for r in json.load(urllib.request.urlopen(req, timeout=20))}
shared = {}
for n, ip in online.items(): shared.setdefault(ip, []).append(n)
rows = []
for name, ip in sorted(online.items(), key=lambda x: x[0].lower()):
    r = res.get(ip, {})
    flag = "VPN/PROXY" if r.get("proxy") else ("HOSTING/VPS" if r.get("hosting") else "ok")
    same = [x for x in shared[ip] if x != name]
    rows.append((flag != "ok", "%-17s %-12s %-3s %s%s" % (name, flag, r.get("countryCode", "?"), (r.get("org") or r.get("isp") or "?")[:40],
                ("   (same IP as: " + ", ".join(same) + ")") if same else "")))
print("%d online. Flagged first:\n" % len(rows))
for _, l in sorted(rows, key=lambda x: not x[0]): print(l)
print("\nVPN/PROXY = known VPN or proxy.  HOSTING/VPS = datacenter IP (most VPNs show as this).")
