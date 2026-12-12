#!/usr/bin/env bash
# Diamond SMP - Grave Lord 1st/2nd/3rd place reward vouchers (FinalityChallenges bundle vouchers). Run as root with DIAMOND STOPPED.
set -u
ID=71ff3aec-d103-4466-a9cd-58c06500b906; P=/var/lib/pterodactyl/volumes/$ID/plugins; C=$P/FinalityBosses/config.yml; V=$P/FinalityChallenges/config.yml
ok(){ echo "✅ $*"; }; no(){ echo "❌ $*"; }
if docker ps --format '{{.Names}}' | grep -q $ID; then echo "Stop Diamond SMP in the panel first, then run this again."; exit 1; fi
[ -f $V ] || { no "FinalityChallenges isn't on Diamond (no plugins/FinalityChallenges/config.yml) - nothing changed"; exit 1; }
curl -fsSL https://raw.githubusercontent.com/finality-en/finality-en.github.io/632b8c7/downloads/grave-lord/grave_vouchers.yml -o /tmp/gv.yml && echo "9eb920ae143d0938532e1a6651fa0d8c75e417ff2e5b1c68b8d536acff39322f  /tmp/gv.yml" | sha256sum -c --quiet - || { no "download/checksum"; exit 1; }
mkdir -p /root/fb-old; cp $C /root/fb-old/config-$(date +%H%M).yml; cp $V /root/fb-old/challenges-$(date +%H%M).yml
python3 - "$V" /tmp/gv.yml "$C" <<'PY'
import re, sys
vp, gp, cp = sys.argv[1:4]
V = open(vp, encoding='utf-8').read().split('\n')
new = open(gp, encoding='utf-8').read().rstrip('\n').split('\n')
blocks, cur = {}, None
for l in new:
    m = re.match(r'^  ([a-z_]+):$', l)
    if m: cur = m.group(1); blocks[cur] = []
    blocks[cur].append(l)
if 'vouchers:' not in V: V += ['', 'vouchers:']
for k, b in blocks.items():
    if any(l == '  ' + k + ':' for l in V): print('✅ voucher ' + k + ' already there'); continue
    i = V.index('vouchers:'); V[i+1:i+1] = b; print('✅ voucher ' + k + ' added')
open(vp, 'w', encoding='utf-8').write('\n'.join(V))
C = open(cp, encoding='utf-8').read().split('\n')
s = C.index('  grave_lord:'); e = s + 1
while e < len(C) and not re.match(r'^(  [A-Za-z_]|[^ #\s])', C[e]): e += 1
want = {'1': 'grave_first', '2': 'grave_second', '3': 'grave_third'}
coins = {'1': 350, '2': 250, '3': 150}
n = 0
for i in range(s, e):
    m = re.match(r"^        ([123]): \[", C[i])
    if m:
        r = m.group(1); C[i] = "        %s: ['challenge voucher give {player} %s 1', 'coins give {player} %d']" % (r, want[r], coins[r]); n += 1
open(cp, 'w', encoding='utf-8').write('\n'.join(C))
print('✅ Grave Lord top 3 now get their voucher (+ coins)' if n == 3 else '❌ couldn\'t find rewards.rank 1/2/3 in grave_lord (found %d)' % n)
PY
chown $(stat -c %u:%g $P) $C $V
echo "===== checks"
for n in glacial_shard astral_crystal; do grep -rqs "^$n:" $P/Nexo/items --include=*.yml && ok "Nexo item $n" || no "Nexo item $n missing on Diamond"; done
grep -q '^  astral_voucher:' $V && ok "astral_voucher exists" || no "astral_voucher not in Diamond's FinalityChallenges"
ls $P | grep -qi 'classes' && ok "finality-classes (rolls / upgrade tokens)" || no "finality-classes not on Diamond"
ls $P/AdvancedCrates/Crates | grep -qx 'relic.yml' && ok "relic crate" || no "relic crate missing"
echo "DONE - start Diamond. Test: challenge voucher give parsleyjosh grave_first 1"
