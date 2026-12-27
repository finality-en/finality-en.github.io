#!/usr/bin/env bash
# FinalityBosses 1.7.4 on Diamond: the bosses Discord channel holds one message that edits itself. Preview by default, GO=1 applies (Diamond stopped).
set -uo pipefail
ID=71ff3aec-d103-4466-a9cd-58c06500b906; P="${VOLS:-/var/lib/pterodactyl/volumes}/$ID/plugins"; J=FinalityBosses-1.7.4.jar; BK="${BK:-/root}"
URL="${JAR_URL:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/8ff38b80cfc3b274a88a95005e6ab9fbeea85f86/downloads/$J}"
SHA=bbcbeeae59c312f678d523efe4f81bd17cacd5bad7889815db0bb8a09da6e579
die() { echo "❌ $* Nothing was changed."; exit 1; }
[ -d "$P" ] || die "Diamond's plugins folder not found."
OLD=$(cd "$P" && ls FinalityBosses-*.jar 2>/dev/null | tr '\n' ' '); [ -n "$OLD" ] || die "FinalityBosses is not installed."
case "$OLD" in "$J ") echo "✅ Already installed."; exit 0;; "FinalityBosses-1.7.3.jar ") ;; *) die "Expected FinalityBosses-1.7.3.jar, found: $OLD";; esac
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL "$URL" -o "$T/$J" && echo "$SHA  $T/$J" | sha256sum -c --quiet - || die "Download failed."
PS=$(docker ps --no-trunc --format '{{.Names}}' 2>/dev/null) || { [ "${GO:-0}" = 1 ] && die "Can't ask docker what is running."; PS=""; }
echo "  Diamond: $OLD-> $J"
if [ "${GO:-0}" != 1 ]; then grep -q "$ID" <<<"$PS" && echo "  Stop Diamond before applying."; echo "PREVIEW ONLY - run it again with GO=1 in front to apply."; exit 0; fi
grep -q "$ID" <<<"$PS" && die "Stop Diamond first."
B="$BK/bossboard-backup-$(date +%Y%m%d-%H%M%S)"; mkdir "$B" && cp -p "$P"/FinalityBosses-1.7.3.jar "$B/" || die "Backup failed."
cp "$T/$J" "$P/.bb.tmp" && chown --reference="$P" "$P/.bb.tmp" && chmod 644 "$P/.bb.tmp" && mv "$P/.bb.tmp" "$P/$J" && rm -f "$P/FinalityBosses-1.7.3.jar" || { echo "❌ Copy failed. The old jar is in $B"; exit 1; }
echo "✅ DONE. Start Diamond."; echo "Undo (Diamond stopped): rm $P/$J && cp -p $B/FinalityBosses-1.7.3.jar $P/"
