#!/usr/bin/env bash
# Builds finality-classes-diamond-<version>.jar from this folder.
#   src/        Krakatau assembly (.j) of every class - edit these
#   resources/  plugin.yml, default configs, manifest
# Needs krak2 (Krakatau v2, https://github.com/Storyyeller/Krakatau branch v2):
#   cargo build --release   ->   target/release/krak2
# Usage: KRAK2=/path/to/krak2 bash build.sh
set -e
cd "$(dirname "$0")"
K=${KRAK2:-krak2}
V=$(sed -n 's/^version: *//p' resources/plugin.yml)
OUT=dist/finality-classes-diamond-$V.jar
rm -rf build dist && mkdir -p build dist
mkdir -p build/x
find src -name '*.j' | sort | while read -r j; do "$K" asm --out build/x/ "$j" >/dev/null; done
cp -r resources/. build/x/
( cd build/x && zip -qrX "../../$OUT" META-INF/MANIFEST.MF . )
rm -rf build
echo "built $OUT"
