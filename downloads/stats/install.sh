#!/bin/bash
# Finality site stats - install on the WEB box (where Caddy + the store run). Safe to re-run.
set -u
C=59e5cc4
APP=/opt/finality/stats/app; HOME_=/opt/finality/stats
CF=${CADDYFILE:-/etc/caddy/Caddyfile}
command -v python3 >/dev/null || { echo "python3 missing"; exit 1; }
python3 -c 'import zoneinfo,sqlite3; zoneinfo.ZoneInfo("Europe/London")' || { echo "python3 is too old or tzdata missing (apt install tzdata)"; exit 1; }
[ -f "$CF" ] || { echo "No Caddyfile at $CF (run with CADDYFILE=/path/to/Caddyfile)"; exit 1; }

echo "== 1. files"
id fstats >/dev/null 2>&1 || useradd --system --home $HOME_ --shell /usr/sbin/nologin fstats
mkdir -p $APP && chown fstats:fstats $HOME_ && chmod 750 $HOME_
R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/$C/downloads/stats
curl -fsSLo $APP/stats_server.py $R/stats_server.py && curl -fsSLo $APP/dashboard.html $R/dashboard.html || { echo "download failed"; exit 1; }
( cd $APP && printf '%s\n' "48948e2f8fb850c665c8ab764d384b9abcd4151f6f6d128d784fe2b8a652e48a  stats_server.py" "612d0b1af6881e82b677c13628b74e780dd7e405529cd138cb1b037b25dd1da3  dashboard.html" | sha256sum -c ) || exit 1
chmod 644 $APP/*

echo "== 2. dashboard password"
if [ -f $HOME_/password ]; then echo "already set (to change it: sudo -u fstats STATS_HOME=$HOME_ python3 $APP/stats_server.py set-password)"
else sudo -u fstats STATS_HOME=$HOME_ python3 $APP/stats_server.py set-password </dev/tty || exit 1; fi

echo "== 3. service"
cat > /etc/systemd/system/finality-stats.service <<UNIT
[Unit]
Description=Finality site stats
After=network.target
[Service]
User=fstats
Environment=STATS_HOME=$HOME_
ExecStart=/usr/bin/python3 $APP/stats_server.py
Restart=always
RestartSec=3
NoNewPrivileges=true
ProtectSystem=strict
ProtectHome=true
ReadWritePaths=$HOME_
PrivateTmp=true
[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload && systemctl enable -q finality-stats && systemctl restart finality-stats && sleep 1
curl -fs http://127.0.0.1:8790/_t/ok >/dev/null && echo "service OK" || { echo "service failed:"; journalctl -u finality-stats -n 20 --no-pager; exit 1; }

echo "== 4. Caddy routes"
if grep -q '127.0.0.1:8790' "$CF"; then echo "routes already there"
else
  cp -p "$CF" "$CF.bak-stats"
  python3 - "$CF" <<'PY' || { cp -p "$CF.bak-stats" "$CF"; exit 1; }
import re,sys
f=sys.argv[1]; s=open(f).read()
def add(s,host,block):
    m=re.search(r'(?m)^[^\s#][^\n{]*\b'+re.escape(host)+r'\b[^\n{]*\{[ \t]*\n',s)
    if not m: sys.exit('No site block for '+host+' in the Caddyfile - nothing changed')
    return s[:m.end()]+block+s[m.end():]
s=add(s,'store.finalitymc.org','\thandle /_t/* {\n\t\treverse_proxy 127.0.0.1:8790\n\t}\n')
s=add(s,'admin.finalitymc.org','\thandle /stats* {\n\t\treverse_proxy 127.0.0.1:8790\n\t}\n')
open(f,'w').write(s); print('added /_t/* on store.finalitymc.org and /stats on admin.finalitymc.org')
PY
  if caddy validate --config "$CF" --adapter caddyfile >/tmp/caddy-validate.log 2>&1; then systemctl reload caddy && echo "Caddy reloaded"
  else echo "Caddy config check FAILED - restored the old Caddyfile:"; tail -5 /tmp/caddy-validate.log; cp -p "$CF.bak-stats" "$CF"; exit 1; fi
fi
sleep 2
curl -fsk --resolve store.finalitymc.org:443:127.0.0.1 https://store.finalitymc.org/_t/ok >/dev/null && echo "collector reachable: OK" || echo "!! collector not reachable through Caddy yet - send me this output"
echo "DONE - dashboard: https://admin.finalitymc.org/stats/"
