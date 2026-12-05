#!/bin/bash
# Moves FinalityBans network lines between the SMP (main) and FFA (relay). Run by cron every minute; loops every 10s.
S=/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins/FinalityBans
F=/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9/plugins/FinalityBans
move() { # $1 = from dir, $2 = to dir
  [ -d "$1" ] && [ -d "$2" ] || return 0
  for f in "$1"/outbox.txt "$1"/.relay-*; do
    [ -s "$f" ] || continue
    t="$1/.relay-$(date +%s%N)"; [ "$f" = "${f#$1/.relay-}" ] && mv "$f" "$t" || t="$f"
    tmp="$2/.incoming-$(date +%s%N)"; cp "$t" "$tmp" && chown --reference="$2" "$tmp" && mv "$tmp" "$2/inbox-$(date +%s%N).txt" && rm -f "$t"
  done
}
for i in 1 2 3 4 5 6; do move "$F" "$S"; move "$S" "$F"; [ $i = 6 ] || sleep 10; done
