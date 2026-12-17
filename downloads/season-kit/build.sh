#!/usr/bin/env bash
# Builds the Finality season reset kit zip in /home/ubuntu: README + reset scripts + the newest Diamond panel backup
# (the "diamond-smp-release" snapshot). Usage: sudo H=<commit> bash build.sh   then scp the zip to your PC.
set -e
H=${H:?set H to the commit}
R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads
BK=/var/lib/pterodactyl/backups
OUT=/home/ubuntu/finality-season-kit-$(date +%Y%m%d).zip
T=$(mktemp -d); mkdir -p $T/scripts
curl -fsSLo $T/scripts/1-wipe.sh $R/tools/diamond-wipe.sh
curl -fsSLo $T/scripts/2-set-launch.sh $R/season-kit/set-launch.sh
curl -fsSLo $T/scripts/3-audit.sh $R/tools/diamond-audit.sh
curl -fsSLo $T/README.md $R/season-kit/README.md
echo "Finding the newest Diamond backup (checking each archive - takes a moment)..."
PICK=
for f in $(ls -t $BK/*.tar.gz 2>/dev/null); do tar -tzf "$f" 2>/dev/null | grep -qm1 'finality-classes-diamond' && { PICK=$f; break; }; done
[ -n "$PICK" ] || { echo "no Diamond backup found in $BK"; exit 1; }
echo "  using $(basename $PICK) from $(date -r $PICK '+%a %d %b %H:%M') ($(du -h $PICK | cut -f1))"
echo "  sha1 $(sha1sum $PICK | cut -d' ' -f1)  <- should match the panel's sha1 for diamond-smp-release"
python3 - "$OUT" "$T" "$PICK" <<'PY'
import sys, os, zipfile
out, t, bk = sys.argv[1:4]
with zipfile.ZipFile(out, 'w', allowZip64=True) as z:
    for root, _, files in os.walk(t):
        for f in files:
            p = os.path.join(root, f); z.write(p, os.path.relpath(p, t), compress_type=zipfile.ZIP_DEFLATED)
    z.write(bk, 'backup/diamond-smp-release.tar.gz', compress_type=zipfile.ZIP_STORED)   # already compressed
print('  zip:', out, f'({os.path.getsize(out) / 1e9:.2f} GB)')
PY
chown ubuntu:ubuntu "$OUT"; rm -rf $T
echo "Done. On your PC (PowerShell):  scp ubuntu@<your box>:$OUT ."
