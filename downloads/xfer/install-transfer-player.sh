#!/bin/bash
# Installs the 'transfer-player' command. Usage after: transfer-player
R=${R:-https://raw.githubusercontent.com/finality-en/finality-en.github.io/main/downloads/xfer}
L=/opt/finality-transfer; mkdir -p $L; T=$(mktemp -d)
curl -fsSL "$R/nbt.py" -o $T/nbt.py && curl -fsSL "$R/transfer.py" -o $T/transfer.py && curl -fsSL "$R/transfer-player" -o $T/transfer-player || { echo "❌ download failed"; exit 1; }
echo "4858b37b09346048f2e952e6214d517425d608f94f2d1f7e93477e69e3f24498  $T/nbt.py" | sha256sum -c --quiet - && echo "20ca54085f6cd8fe0e53e27f5f6adbf375fca32feadea88eeb95a422aed09956  $T/transfer.py" | sha256sum -c --quiet - && echo "7f5a17fb780b579624b6c44bfa71ca35f9a73a29ae8eb0a7b52ac167d23264c8  $T/transfer-player" | sha256sum -c --quiet - || { echo "❌ checksum failed - not installed"; exit 1; }
cp $T/nbt.py $T/transfer.py $L/ && install -m 755 $T/transfer-player /usr/local/bin/transfer-player && echo "✅ installed - just type: transfer-player"
