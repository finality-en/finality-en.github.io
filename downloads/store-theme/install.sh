#!/usr/bin/env bash
# Web box: new store look (option 3, server colours) for the SpearMace/Diamond shops + FAQ/terms/privacy/thanks.
# The server-picker homepage is not touched. Backs up every file it changes. Usage: sudo H=<commit> bash install.sh
set -e
H=${H:?set H}; P=${P:-/opt/finality/public-site}
[ -f "$P/index.html" ] && [ -f "$P/assets/store.css" ] || { echo "store site not found in $P (set P=/path/to/public-site)"; exit 1; }
R=https://raw.githubusercontent.com/finality-en/finality-en.github.io/$H/downloads/store-theme
B=/root/store-theme-backup-$(date +%Y%m%d-%H%M); mkdir -p $B; cp -a $P/index.html $P/faq.html $P/terms.html $P/privacy.html $P/thanks.html $B/
T=$(mktemp -d)
curl -fsSLo $T/store-a.css $R/store-a.css && echo "4c05ff099e03432e86436db87d4dda999c56999b225f933414f709aaee27dfa7  $T/store-a.css" | sha256sum -c --quiet
curl -fsSLo $T/hero-diamond.webp $R/hero-diamond.webp && echo "c4e36c061afb1e534ba622c8b41f80b40a2be0e2205d0a715c3ef27f0220f8da  $T/hero-diamond.webp" | sha256sum -c --quiet
curl -fsSLo $T/hero-spearmace.webp $R/hero-spearmace.webp && echo "c035e4bae7aa23d1e2cf24ad98abbd40904a75f08776622514fc48384e942306  $T/hero-spearmace.webp" | sha256sum -c --quiet
O=$(stat -c %u:%g $P/index.html)
install -m 644 $T/store-a.css $P/assets/store-a.css; install -m 644 $T/hero-diamond.webp $T/hero-spearmace.webp $P/assets/img/
chown $O $P/assets/store-a.css $P/assets/img/hero-diamond.webp $P/assets/img/hero-spearmace.webp
python3 - "$P" <<'PY'
import sys, re, os
P = sys.argv[1]
link = ('<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Lilita+One&family=Pixelify+Sans:wght@400;600;700&family=Inter:wght@400;500;600;700;800&display=swap">\n'
        '<link rel="stylesheet" href="assets/store-a.css">')
for f, info in (('index.html', False), ('faq.html', True), ('terms.html', True), ('privacy.html', True), ('thanks.html', True)):
    p = os.path.join(P, f); s = open(p, encoding='utf-8').read(); st = os.stat(p)
    if 'store-a.css' not in s:
        s = s.replace('<link rel="stylesheet" href="assets/store.css">', '<link rel="stylesheet" href="assets/store.css">\n' + link, 1)
    if info and 'class="store-a"' not in s:
        s = re.sub(r'<html lang="en"', '<html lang="en" class="store-a"', s, count=1)
    open(p, 'w', encoding='utf-8').write(s); os.chown(p, st.st_uid, st.st_gid)
    print('  ' + f + (' (shop pages only)' if not info else ''), 'OK' if 'store-a.css' in s else 'NOT CHANGED - tell Claude')
PY
rm -rf $T
echo "Done (backup in $B). It goes live with the store's next publish - or press Publish in the store admin."
