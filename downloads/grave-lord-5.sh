#!/usr/bin/env bash
# Diamond SMP - FinalityBosses 1.6.4: Grave Lord new loot tables + JACKPOT chests. Run as root with DIAMOND STOPPED.
set -u
ID=71ff3aec-d103-4466-a9cd-58c06500b906; P=/var/lib/pterodactyl/volumes/$ID/plugins; C=$P/FinalityBosses/config.yml; L=$P/FinalityBosses/loot.yml
RAW=https://raw.githubusercontent.com/finality-en/finality-en.github.io/7f5e1b6/downloads
ok(){ echo "✅ $*"; }; no(){ echo "❌ $*"; }
if docker ps --format '{{.Names}}' | grep -q $ID; then echo "Stop Diamond SMP in the panel first, then run this again."; exit 1; fi
T=$(mktemp -d); OWN=$(stat -c %u:%g $P)
curl -fsSL $RAW/FinalityBosses-1.6.4.jar -o $T/fb.jar && curl -fsSL $RAW/grave-lord/grave_lord_loot.yml -o $T/loot.yml || { no "download"; exit 1; }
printf '%s\n' "01374119e25f98d5f26187845f6d9baad49d6268c7aadcfe7232e1c4ed594601  $T/fb.jar" "58b14bc23903b1203b6e49cac01f2aac6f08988fe8522fb475ae51b3de46e726  $T/loot.yml" | sha256sum -c --quiet - && ok "files verified" || { no "checksum - nothing changed"; exit 1; }
mkdir -p /root/fb-old && mv $P/FinalityBosses-*.jar /root/fb-old/ && cp $T/fb.jar $P/FinalityBosses-1.6.4.jar && chown $OWN $P/FinalityBosses-1.6.4.jar && ok "FinalityBosses-1.6.4.jar installed"
cp $C /root/fb-old/config-$(date +%H%M).yml; cp $L /root/fb-old/loot-$(date +%H%M).yml
python3 - "$L" "$T/loot.yml" "$C" <<'PY'
import re, sys
lp, newp, cp = sys.argv[1:4]
L = open(lp, encoding='utf-8').read().split('\n')
if 'grave_lord:' in L:
    s = L.index('grave_lord:'); e = s + 1
    while e < len(L) and not re.match(r'^[A-Za-z_]', L[e]): e += 1
    while s > 0 and L[s-1].strip() == '': s -= 1
    del L[s:e]
open(lp, 'w', encoding='utf-8').write('\n'.join(L).rstrip('\n') + '\n' + open(newp, encoding='utf-8').read())
print('✅ loot.yml: Grave Lord ring / tomb / jackpot tables replaced')
C = open(cp, encoding='utf-8').read().split('\n')
s = C.index('  grave_lord:'); e = s + 1
while e < len(C) and not re.match(r'^(  [A-Za-z_]|[^ #\s])', C[e]): e += 1
blk = C[s:e]
if any(l.startswith('      jackpot:') for l in blk): print('✅ jackpot settings already there')
else:
    i = next(k for k, l in enumerate(blk) if l.startswith('      despawn-seconds:'))
    blk[i+1:i+1] = ["      jackpot:", "        chance: 12", "        name: '&6&l✦ JACKPOT ✦'", "        message: '&6&l✦ JACKPOT! &7A &6&lJackpot Chest &7has appeared in the pit!'"]
    C[s:e] = blk
    open(cp, 'w', encoding='utf-8').write('\n'.join(C))
    print('✅ jackpot chests on (12% per kill)')
PY
chown $OWN $C $L
echo "===== checks (items that need other plugins)"
for n in glacial_shard astral_crystal; do grep -rqs "^$n:" $P/Nexo/items --include=*.yml && ok "Nexo item $n" || no "Nexo item $n missing on Diamond (it'll be skipped)"; done
ls $P | grep -qi '^FinalityChallenges' && ok "FinalityChallenges (astral vouchers)" || no "FinalityChallenges not on Diamond - astral vouchers will be skipped"
grep -rqs 'astral_voucher' $P/FinalityChallenges/config.yml && ok "astral_voucher defined" || no "astral_voucher not found in FinalityChallenges config"
ls $P | grep -qi 'classes' && ok "finality-classes (class rolls/tokens)" || no "finality-classes not on Diamond - class items will be skipped"
echo "DONE - start Diamond."
