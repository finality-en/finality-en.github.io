#!/bin/bash
# Unbans EVERY player on SpearMace, Diamond, FFA and the Hub. Preview by default; GO=1 applies.
# SpearMace, Diamond and FFA must be stopped for GO=1. Full backup first; prints an undo command.
P=${VOLS:-/var/lib/pterodactyl/volumes}; BASE=${BK:-/root}
SMP=9b618852-57d9-4326-b2ae-506798142a97; DIA=71ff3aec-d103-4466-a9cd-58c06500b906; FFA=7bf900c2-aa97-4fcf-a0a3-78d93c283de9; HUB=273057c1-36c0-4367-9a19-cbb3c3d42bb3
cnt() { python3 -c 'import json,sys;print(len(json.load(open(sys.argv[1]))))' "$1" 2>/dev/null || echo "?"; }
up() { docker ps --format '{{.Names}}' 2>/dev/null | grep -q "$1"; }
bad=0; echo "=== Bans now"
for m in SpearMace:$SMP Diamond:$DIA FFA:$FFA Hub:$HUB; do
  n=${m%%:*}; V=$P/${m#*:}; [ -d "$V" ] || { echo "❌ $n folder not found"; exit 1; }
  s=stopped; if up "${m#*:}"; then s=RUNNING; b=$(cnt $V/banned-players.json); i=$(cnt $V/banned-ips.json)
    if [ $n != Hub ]; then bad=1; elif [ "$b$i" != 00 ]; then bad=1; echo "  (the Hub has its own bans, so stop it too)"; fi; fi
  echo "  $n: $(cnt $V/banned-players.json) players, $(cnt $V/banned-ips.json) IP bans, $s"
done
[ "$GO" = 1 ] || { echo; echo "PREVIEW ONLY - nothing changed. Stop SpearMace, Diamond and FFA, then run it again with GO=1."; exit 0; }
[ $bad = 0 ] || { echo "❌ Stop the servers marked RUNNING first. Nothing changed."; exit 1; }
B=$BASE/unban-backup-$(date +%Y%m%d-%H%M%S); mkdir -p "$B" && chmod 700 "$B" || exit 1
L=$B/files.txt; : > "$L"
for v in $SMP $DIA $FFA $HUB; do for f in banned-players.json banned-ips.json plugins/FinalityBans/data.yml; do [ -f "$P/$v/$f" ] && echo "$v/$f" >> "$L"; done
  (cd "$P" && find "$v/plugins/FinalityBans" -maxdepth 1 -type f \( -name 'inbox*' -o -name 'outbox*' -o -name '.relay-*' -o -name '.incoming-*' \) 2>/dev/null) >> "$L"; done
tar -C "$P" -czpf "$B/files.tgz" -T "$L" && tar -tzf "$B/files.tgz" >/dev/null || { echo "❌ backup failed. Nothing changed."; exit 1; }
while read -r f; do case $f in
  *.json) printf '[]\n' > "$P/$f";;            # keeps owner + permissions
  *) rm -f "$P/$f";;                            # old waves, queue, offences (FinalityBans makes a fresh file)
esac; done < "$L"
for D in $P/$HUB/plugins/FinalityHub/bans $P/$SMP/plugins/FinalityBans/global $P/$DIA/plugins/FinalityBans/global $P/$FFA/plugins/FinalityBans/global; do
  for id in smp diamond ffa; do [ -f $D/$id.json ] && printf '[]\n' > $D/$id.json; done; done
echo; echo "=== After"; t=0
for f in $P/{$SMP,$DIA,$FFA,$HUB}/banned-{players,ips}.json $P/$HUB/plugins/FinalityHub/bans/{smp,diamond,ffa}.json $P/{$SMP,$DIA,$FFA}/plugins/FinalityBans/global/{smp,diamond,ffa}.json; do
  [ -f $f ] || continue; c=$(cnt $f); [ "$c" = 0 ] || { echo "❌ $f: $c left"; t=1; }; done
[ $t = 0 ] && echo "✅ 0 bans left on every server. Start SpearMace, Diamond and FFA."
echo "Backup: $B"; echo "Undo (servers stopped): tar -C $P -xzpf $B/files.tgz"
