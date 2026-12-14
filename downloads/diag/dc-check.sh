#!/usr/bin/env bash
# Finality disconnect check: was a player's disconnect caused by the server/network or by the player?
# Usage: sudo bash dc-check.sh <player> <HH:MM:SS> [server-volume-id]
# IPs are never printed raw: each one is shown as a short salted hash (same IP = same hash).
set -u
NAME="${1:?player name}"; T="${2:?time HH:MM:SS}"; SV="${3:-9b618852-57d9-4326-b2ae-506798142a97}"
VOL=${DCVOL:-/var/lib/pterodactyl/volumes}
VEL=eab5802e-8119-4151-82d7-209c8df36f09; HUB=273057c1-36c0-4367-9a19-cbb3c3d42bb3
DIA=71ff3aec-d103-4466-a9cd-58c06500b906; FFA=7bf900c2-aa97-4fcf-a0a3-78d93c283de9
export NAME T SV VOL VEL HUB DIA FFA
python3 - <<'PY'
import os,re,gzip,glob,hashlib,datetime,subprocess,collections
N=os.environ["NAME"];T=os.environ["T"];V=os.environ["VOL"]
salt=((open("/etc/machine-id").read().strip() if os.path.exists("/etc/machine-id") else "x")+"finality-dc").encode()
IP=re.compile(r"(?:\d{1,3}\.){3}\d{1,3}|\[?[0-9a-fA-F]{1,4}(?::[0-9a-fA-F]{0,4}){3,7}\]?")
def h(ip): return "ip#"+hashlib.sha256(salt+ip.strip("[]").encode()).hexdigest()[:8]
def clean(l): return IP.sub(lambda m:h(m.group(0)),l.rstrip())
today=datetime.date.today().isoformat()
def lines(vid,days=1):
    out=[];d=f"{V}/{vid}/logs"
    dates=[(datetime.date.today()-datetime.timedelta(i)).isoformat() for i in range(days-1,-1,-1)]
    for dt in dates:
        for f in sorted(glob.glob(f"{d}/{dt}-*.log.gz"),key=lambda p:int(re.findall(r"-(\d+)\.log\.gz$",p)[0])):
            try: out+=[(dt,l) for l in gzip.open(f,"rt",errors="replace")]
            except Exception: pass
    if os.path.exists(f"{d}/latest.log"): out+=[(today,l) for l in open(f"{d}/latest.log",errors="replace")]
    return out
def sec(s):
    m=re.match(r"\[?(\d\d):(\d\d):(\d\d)",s); return int(m[1])*3600+int(m[2])*60+int(m[3]) if m else None
t0=sec(T)
def near(L,w):
    return [l for d,l in L if d==today and (s:=sec(l)) is not None and abs(s-t0)<=w]
def head(x): print("\n=== "+x+" ===")
nl=N.lower()
srv={"SMP":os.environ["SV"],"VELOCITY":os.environ["VEL"],"HUB":os.environ["HUB"],"DIAMOND":os.environ["DIA"],"FFA":os.environ["FFA"]}
L={k:lines(v,3 if k=="VELOCITY" else 1) for k,v in srv.items()}

head(f"1) SMP: everything {T} ±45s")
for l in near(L["SMP"],45): print(clean(l))

head("2) SMP: server health today")
lag=[l for d,l in L["SMP"] if d==today and ("Can't keep up" in l or "Watchdog" in l or "Server thread dump" in l)]
print(f"'Can't keep up' / watchdog lines today: {len(lag)}")
for l in lag[-5:]: print("  "+clean(l))
w=[l for l in near(L["SMP"],120) if "Can't keep up" in l]
print("Lag warning within 2 min of the kick:", "YES" if w else "no")

head("3) SMP: who else disconnected around that time (mass drop = network/server)")
dc=[l for l in near(L["SMP"],60) if "lost connection" in l]
for l in dc: print("  "+clean(l))
print(f"Players dropped within ±60s: {len(dc)}")

reasons=collections.Counter(re.sub(r".*lost connection: ","",l).strip() for d,l in L["SMP"] if d==today and "lost connection" in l)
head("4) SMP: disconnect reasons today (all players)")
for r,c in reasons.most_common(12): print(f"  {c:4}  {r}")

head(f"5) {N}: session history today (SMP)")
ses=[l for d,l in L["SMP"] if d==today and nl in l.lower() and re.search(r"logged in|lost connection|joined the game|left the game|escape combat|kicked",l)]
for l in ses[-30:]: print("  "+clean(l))
mine=collections.Counter(re.sub(r".*lost connection: ","",l).strip() for l in ses if "lost connection" in l)
print("  His disconnect reasons today:",dict(mine) or "none")

head(f"6) VELOCITY: {N} today, and all proxy disconnects ±60s")
for l in [l for d,l in L["VELOCITY"] if d==today and nl in l.lower()][-30:]: print("  "+clean(l))
print("  -- proxy events ±60s --")
for l in near(L["VELOCITY"],60):
    if re.search(r"disconnect|timed out|reset|exception|lost|kicked|closed",l,re.I): print("  "+clean(l))

head(f"7) {N}: other servers today")
for k in ("HUB","DIAMOND","FFA"):
    x=[l for d,l in L[k] if d==today and nl in l.lower() and re.search(r"logged in|lost connection|kick",l)]
    print(f"  {k}: {len(x)} lines"); [print("    "+clean(l)) for l in x[-6:]]

head(f"8) {N}: IP hashes (last 3 days, proxy + SMP) and accounts sharing them")
allL=[l for k in L for d,l in L[k]]
byname=collections.defaultdict(set); byip=collections.defaultdict(set)
pat=re.compile(r"([A-Za-z0-9_]{3,16})\s*[\[(]/?\[?((?:\d{1,3}\.){3}\d{1,3}|[0-9a-fA-F:]{6,})\]?:\d+[\])]")
for l in allL:
    for m in pat.finditer(l):
        byname[m[1].lower()].add(h(m[2])); byip[h(m[2])].add(m[1])
hs=byname.get(nl,set())
print(f"  {N} used {len(hs)} different IP(s): {', '.join(sorted(hs)) or 'none found in logs'}")
if len(hs)>2: print("  -> IP keeps changing: mobile data / VPN / unstable ISP")
for x in sorted(hs):
    others=sorted(a for a in byip[x] if a.lower()!=nl)
    if others: print(f"  {x} also used by: {', '.join(others)}")

head(f"8b) {N}: client / settings clues (brand, version, mods, ping)")
cl=[l for l in allL if nl in l.lower() and re.search(r"brand|protocol|version|client|mod|lunar|feather|badlion|labymod|fabric|forge|ping|latency|packet|timeout|kicked|flag",l,re.I)]
for l in cl[-15:]: print("  "+clean(l))
if not cl: print("  nothing logged")

head("9) BOX: network/kernel events ±3 min")
try:
    st=(datetime.datetime.combine(datetime.date.today(),datetime.time.fromisoformat(T))-datetime.timedelta(minutes=3)).strftime("%H:%M:%S")
    en=(datetime.datetime.combine(datetime.date.today(),datetime.time.fromisoformat(T))+datetime.timedelta(minutes=3)).strftime("%H:%M:%S")
    k=subprocess.run(["journalctl","-k","--since",st,"--until",en,"--no-pager","-q"],capture_output=True,text=True).stdout
    k=[clean(x) for x in k.splitlines() if re.search(r"link|enp|eth|drop|reset|oom|nf_conntrack|watchdog",x,re.I)]
    print("\n".join(k) if k else "  no network/kernel events")
    s=subprocess.run(["journalctl","--since",st,"--until",en,"--no-pager","-q","-u","wings","-u","docker"],capture_output=True,text=True).stdout
    s=[clean(x) for x in s.splitlines() if re.search(r"error|restart|kill|oom|stopp",x,re.I)]
    print("\n".join(s[-8:]) if s else "  no Wings/Docker errors")
except Exception as e: print("  skipped:",e)
try:
    ip=subprocess.run(["ip","-s","link","show","enp6s0"],capture_output=True,text=True).stdout
    print("  NIC counters (errors/dropped since boot):"); print("  "+"\n  ".join(ip.splitlines()[2:6]))
except Exception: pass

head("VERDICT HINTS")
r=list(mine)
print("  'Disconnected' = connection closed cleanly (player quit / client closed / proxy closed) - NOT a timeout.")
print("  'Timed out' / 'ReadTimeout' / 'Connection reset' = network problem (his or ours).")
print("  Many players dropped at the same second, or lag warnings / NIC errors = OUR side.")
PY
