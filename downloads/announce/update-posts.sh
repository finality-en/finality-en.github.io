#!/usr/bin/env bash
# Web box: refresh the scheduled reminder + launch posts (world border line added). Timers are unchanged.
set -e
H=${H:?set H}; D=/opt/finality/announce; R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/announce
for x in "reminder 0b8e8ecceed6fede540477dc5045131fd1ade334ee97d3701be2fa4b4c1a767c" "launch d568a710e777ec2fc11b858f6c89b61d7fc1a15b44531a62f9b14f988ff06642"; do set -- $x
  curl -fsSL "$R/$1.md" -o $D/$1.md.new && echo "$2  $D/$1.md.new" | sha256sum -c --quiet && mv $D/$1.md.new $D/$1.md && echo "  updated $1.md"
done
systemctl list-timers --all | grep -i announce
