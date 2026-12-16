#!/usr/bin/env bash
# Timed Discord announcements for the Diamond SMP launch (web box). The webhook URL is typed in by you and
# stored only in /opt/finality/announce/webhook (root, 600) - it never appears in chat or in GitHub.
# Usage: sudo H=<commit> bash install.sh
set -e
H=${H:?set H to the commit}
D=/opt/finality/announce
R="https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/announce"
mkdir -p $D && chmod 700 $D
# posts: name|when (UK time)|sha256 of the message file
cat > $D/post.py <<'PY'
import sys, json, os, urllib.request
D = '/opt/finality/announce'; CHANNEL = '1457702997084606585'
def hook():
    return open(D + '/webhook').read().strip()
def req(url, data=None):
    r = urllib.request.Request(url, data=data, headers={'Content-Type': 'application/json', 'User-Agent': 'FinalityAnnounce/1.0'})
    with urllib.request.urlopen(r, timeout=20) as x: return json.loads(x.read() or b'{}')
name = sys.argv[1]
if name == 'check':
    j = req(hook()); ok = j.get('channel_id') == CHANNEL
    print(('OK' if ok else 'WRONG CHANNEL') + f": webhook '{j.get('name')}' posts to channel {j.get('channel_id')}" + ('' if ok else f' (should be {CHANNEL})'))
    sys.exit(0 if ok else 1)
if os.path.exists(f'{D}/{name}.sent'): print(name, 'already posted'); sys.exit(0)
msg = open(f'{D}/{name}.md', encoding='utf-8').read().strip()
req(hook() + '?wait=true', json.dumps({'content': msg, 'allowed_mentions': {'parse': ['everyone']}}).encode())
open(f'{D}/{name}.sent', 'w').write('posted\n'); print(name, 'posted')
PY
cat > $D/set-webhook <<'SH'
#!/usr/bin/env bash
read -rsp "Paste the #announcements webhook URL (hidden), then Enter: " U; echo
case "$U" in https://discord.com/api/webhooks/*|https://discordapp.com/api/webhooks/*) ;; *) echo "That doesn't look like a Discord webhook URL."; exit 1;; esac
umask 077; printf '%s' "$U" > /opt/finality/announce/webhook; echo "Saved."; python3 /opt/finality/announce/post.py check
SH
chmod 700 $D/set-webhook
cat > /etc/systemd/system/finality-announce@.service <<'UNIT'
[Unit]
Description=Finality Discord announcement %i
After=network-online.target
[Service]
Type=oneshot
ExecStart=/usr/bin/python3 /opt/finality/announce/post.py %i
UNIT
add() {   # name, "YYYY-MM-DD HH:MM:SS" UK, sha
  curl -fsSL "$R/$1.md" -o $D/$1.md.new && echo "$3  $D/$1.md.new" | sha256sum -c --quiet && mv $D/$1.md.new $D/$1.md
  cat > /etc/systemd/system/finality-announce-$1.timer <<UNIT
[Unit]
Description=Post the $1 announcement
[Timer]
OnCalendar=$2 Europe/London
Persistent=true
Unit=finality-announce@$1.service
[Install]
WantedBy=timers.target
UNIT
  systemctl daemon-reload; systemctl enable --now finality-announce-$1.timer >/dev/null
  echo "scheduled: $1 at $2 UK"
}
add hype "2026-12-17 17:00:00" f940653ca5d6a9356a55ad973d07ea244866311b078cfbac0908f3199e65cfbe
add reminder "2026-12-18 19:15:00" 7554138537ff4a92211aa7f0a670f3d2098614dfaa504bb49ca14df6cd561bfe
add launch "2026-12-19 13:00:00" a70102bc65004adbe7ba7bfb9036b9b4f7c1a8ae3a38bfa081df0d41fda1dcf2
#ADD#
systemctl list-timers 'finality-announce-*' --no-pager | head -8
[ -f $D/webhook ] && python3 $D/post.py check || echo "Next: run  sudo /opt/finality/announce/set-webhook"
