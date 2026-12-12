#!/usr/bin/env bash
# Diamond SMP - Grave Lord vouchers: Class Upgrade Token becomes a 10% Class Upgrade Voucher (1st + 2nd). Run as root with DIAMOND STOPPED.
set -u
ID=71ff3aec-d103-4466-a9cd-58c06500b906; P=/var/lib/pterodactyl/volumes/$ID/plugins; V=$P/FinalityChallenges/config.yml
if docker ps --format '{{.Names}}' | grep -q $ID; then echo "Stop Diamond SMP in the panel first, then run this again."; exit 1; fi
curl -fsSL https://raw.githubusercontent.com/finality-en/finality-en.github.io/7492ab1/downloads/grave-lord/grave_vouchers.yml -o /tmp/gv.yml && echo "d6d3b9a195439e21248eeff1547ea8cf002514e6b8f8c9ce47a879bebfcfe37e  /tmp/gv.yml" | sha256sum -c --quiet - || { echo "❌ download/checksum"; exit 1; }
mkdir -p /root/fb-old; cp $V /root/fb-old/challenges-$(date +%H%M).yml
python3 - "$V" /tmp/gv.yml <<'PY'
import re, sys
vp, gp = sys.argv[1:3]
V = open(vp, encoding='utf-8').read().split('\n')
new = open(gp, encoding='utf-8').read().rstrip('\n').split('\n')
names = [m.group(1) for l in new for m in [re.match(r'^  ([a-z_]+):$', l)] if m]
for k in names:   # drop old copies
    if '  ' + k + ':' in V:
        s = V.index('  ' + k + ':'); e = s + 1
        while e < len(V) and not re.match(r'^(  [A-Za-z_]|[^ #\s])', V[e]): e += 1
        del V[s:e]
if 'vouchers:' not in V: V += ['', 'vouchers:']
i = V.index('vouchers:'); V[i+1:i+1] = new
open(vp, 'w', encoding='utf-8').write('\n'.join(V))
print('✅ updated: ' + ', '.join(names))
PY
chown $(stat -c %u:%g $P) $V
echo "DONE - start Diamond. Test: challenge voucher give parsleyjosh grave_upgrade_voucher 1"
