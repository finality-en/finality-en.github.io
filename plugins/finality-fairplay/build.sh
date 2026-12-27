#!/usr/bin/env bash
# Usage: API=/path/to/paper-api.jar bash build.sh   ->   dist/FinalityFairPlay-<version>.jar
set -e; cd "$(dirname "$0")"; V=$(sed -n 's/^version: *//p' resources/plugin.yml); rm -rf build dist; mkdir -p build dist
javac --release 21 -encoding UTF-8 -cp "${API:?set API}" -d build src/com/finality/fairplay/*.java; cp resources/* build/
( cd build && zip -qrX "../dist/FinalityFairPlay-$V.jar" . ); rm -rf build; echo "built dist/FinalityFairPlay-$V.jar"
