#!/usr/bin/env bash
# Puts a web image (png/webp/jpg/gif) into the hub as plugins/FinalityHub/images/<name>.png for /hub logo set <name>.
#   bash hub-image.sh <url> <name>
set -e
URL="$1"; NAME="$2"
[ -n "$URL" ] && [ -n "$NAME" ] || { echo "usage: bash hub-image.sh <url> <name>"; exit 1; }
PROPS=$(grep -l '^server-port=25582' /var/lib/pterodactyl/volumes/*/server.properties | head -1)
[ -n "$PROPS" ] || { echo "hub not found"; exit 1; }
D="$(dirname "$PROPS")/plugins/FinalityHub/images"; mkdir -p "$D"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL -A "Mozilla/5.0" -o "$T/in" "$URL"
echo "downloaded $(stat -c %s "$T/in") bytes"
OUT="$D/$NAME.png"
if python3 -c "import PIL" 2>/dev/null; then
  python3 -c "
import sys; from PIL import Image
im = Image.open(sys.argv[1]).convert('RGBA'); bb = im.getbbox()
(im.crop(bb) if bb else im).save(sys.argv[2])" "$T/in" "$OUT" && echo "converted with Pillow"
elif command -v dwebp >/dev/null; then dwebp -quiet "$T/in" -o "$OUT" && echo "converted with dwebp"
elif command -v ffmpeg >/dev/null; then ffmpeg -loglevel error -y -i "$T/in" -frames:v 1 "$OUT" && echo "converted with ffmpeg"
elif command -v convert >/dev/null; then convert "$T/in[0]" "$OUT" && echo "converted with ImageMagick"
elif command -v docker >/dev/null; then
  docker run --rm -v "$T:/w" python:3.12-slim sh -c "pip -q install pillow >/dev/null 2>&1 && python -c \"
from PIL import Image
im = Image.open('/w/in').convert('RGBA'); bb = im.getbbox()
(im.crop(bb) if bb else im).save('/w/out.png')\"" && cp "$T/out.png" "$OUT" && echo "converted with docker (python + Pillow)"
else echo "no image converter found (install one: apt install webp)"; exit 1; fi
chown -R pterodactyl:pterodactyl "$D"
file "$OUT" 2>/dev/null || ls -la "$OUT"
echo "ready: in game stand at its centre, face spawn, then  /hub logo set $NAME 16"
