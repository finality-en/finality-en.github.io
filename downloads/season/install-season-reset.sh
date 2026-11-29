#!/bin/bash
# Installs the 'season-reset' command. Then: season-reset   (or season-reset check)
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads/season}
L=/opt/finality-season; mkdir -p $L; T=$(mktemp -d)
curl -fsSL "$R/reset.py" -o $T/reset.py && curl -fsSL "$R/season-reset" -o $T/season-reset || { echo "❌ download failed"; exit 1; }
echo "42347d60f21f219bd034f6646f92ce4e5e3f8a3515f640cc993dac9aa316f36f  $T/reset.py" | sha256sum -c --quiet - && echo "f0de57c9b4c833f6b05bcf1243a844d23a487b4aef6170805ad778bf4edb7c55  $T/season-reset" | sha256sum -c --quiet - || { echo "❌ checksum failed - not installed"; exit 1; }
cp $T/reset.py $L/ && install -m 755 $T/season-reset /usr/local/bin/season-reset && echo "✅ installed - run: season-reset check"
command -v rsync >/dev/null || echo "ℹ️  rsync not installed - 'export' will use cp instead (slower)"
