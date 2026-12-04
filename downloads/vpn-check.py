#!/usr/bin/env python3
# VPN / proxy / hosting check on players' IPs (via ip-api.com). Prints names + verdict + provider only - never IPs.
#   python3 vpn-check.py <latest.log> [...]              -> players online right now
#   python3 vpn-check.py --days 7 <logs dir> [...]        -> everyone who joined in the last N days
import gzip, json, os, re, sys, time, urllib.request
from datetime import date, timedelta
join = re.compile(r"\]: (\w{2,16})\[/([0-9a-fA-F.:]+):\d+\] logged in")
leave = re.compile(r"\]: (\w{2,16}) (lost connection|left the game)")
args = sys.argv[1:]; days = None
if args and args[0] == "--days": days = int(args[1]); args = args[2:]

def read(p):
    op = gzip.open if p.endswith(".gz") else open
    with op(p, "rt", encoding="utf-8", errors="replace") as f:
        for l in f: yield l

seen = {}        # name -> {ip: joins}
if days is None:
    online = {}
    for p in args:
        for line in read(p):
            m = join.search(line)
            if m: online[m.group(1)] = m.group(2); continue
            m = leave.search(line)
            if m: online.pop(m.group(1), None)
    for n, ip in online.items(): seen[n] = {ip: 1}
    title = "online now"
else:
    cutoff = date.today() - timedelta(days=days)
    for d in args:
        for fn in sorted(os.listdir(d)):
            m = re.match(r"(\d{4}-\d{2}-\d{2})-\d+\.log\.gz$", fn)
            if not (fn == "latest.log" or (m and date.fromisoformat(m.group(1)) >= cutoff)): continue
            for line in read(os.path.join(d, fn)):
                m = join.search(line)
                if m: seen.setdefault(m.group(1), {}).setdefault(m.group(2), 0); seen[m.group(1)][m.group(2)] += 1
    title = "joined in the last %d days" % days
if not seen: sys.exit("No players found.")
ips = sorted({ip for v in seen.values() for ip in v})
res = {}
for i in range(0, len(ips), 100):                      # ip-api: 100 per batch, 15 batches/min
    req = urllib.request.Request("http://ip-api.com/batch?fields=status,query,proxy,hosting,isp,org,countryCode",
                                 data=json.dumps(ips[i:i + 100]).encode(), headers={"Content-Type": "application/json"})
    for r in json.load(urllib.request.urlopen(req, timeout=30)): res[r["query"]] = r
    if i + 100 < len(ips): time.sleep(4.5)
byip = {}
for n, v in seen.items():
    for ip in v: byip.setdefault(ip, set()).add(n)
out = []
for name, v in seen.items():
    tags, provs, alts = [], [], set()
    for ip, c in v.items():
        r = res.get(ip, {})
        tags.append("VPN/PROXY" if r.get("proxy") else ("HOSTING" if r.get("hosting") else "ok"))
        provs.append("%s %s" % (r.get("countryCode", "?"), (r.get("org") or r.get("isp") or "?")[:28]))
        alts |= byip[ip] - {name}
    bad = sorted({t for t in tags if t != "ok"})
    verdict = "+".join(bad) if bad else "ok"
    out.append((0 if bad else 1, name.lower(), "%-17s %-17s %d IP(s)  %s%s" % (name, verdict, len(v), " | ".join(sorted(set(provs)))[:90],
               ("   shares IP with: " + ", ".join(sorted(alts))) if alts else "")))
out.sort()
print("%d players %s. Flagged first:\n" % (len(out), title))
for _, _, l in out: print(l)
print("\nVPN/PROXY = known VPN or proxy.  HOSTING = datacenter IP (most VPNs).  Some mobile/school networks can false-flag.")
