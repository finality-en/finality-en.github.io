#!/usr/bin/env bash
# Diamond SMP - FinalityBosses 1.6.2: Grave Lord apple sickness, minion kill coins + ding + chat, leash 50.
# Run as root with DIAMOND STOPPED. Only adds missing settings - your HP/damage tweaks are kept.
set -u
ID=71ff3aec-d103-4466-a9cd-58c06500b906; P=/var/lib/pterodactyl/volumes/$ID/plugins; C=$P/FinalityBosses/config.yml
if docker ps --format '{{.Names}}' | grep -q $ID; then echo "Stop Diamond SMP in the panel first, then run this again."; exit 1; fi
curl -fsSL https://raw.githubusercontent.com/finality-en/finality-en.github.io/22821e2/downloads/FinalityBosses-1.6.2.jar -o /tmp/fb.jar && echo "c41509e720f2fa1cce56f21d060c7370c0ab9e7c313f2830fe4db8b573a0f14e  /tmp/fb.jar" | sha256sum -c --quiet - || { echo "❌ jar download/checksum"; exit 1; }
mkdir -p /root/fb-old && mv $P/FinalityBosses-*.jar /root/fb-old/ && cp /tmp/fb.jar $P/FinalityBosses-1.6.2.jar && chown $(stat -c %u:%g $P) $P/FinalityBosses-1.6.2.jar && echo "✅ FinalityBosses-1.6.2.jar installed"
cp $C /root/fb-old/config-$(date +%H%M).yml
python3 - "$C" <<'PY'
import re, sys
p = sys.argv[1]; L = open(p, encoding='utf-8').read().split('\n')
s = L.index('  grave_lord:'); e = s + 1
while e < len(L) and not re.match(r'^(  [A-Za-z_]|[^ #\s])', L[e]): e += 1
blk = L[s:e]
def has(k): return any(l.startswith('    ' + k + ':') for l in blk)
add = []
if not has('minion-kill-rewards'): add += ["    minion-kill-rewards: ['coins give {player} 25']"]
if not has('minion-kill-message'): add += ["    minion-kill-message: '&6+25 coins'"]
if not has('minion-kill-chat'): add += ["    minion-kill-chat: '&a+25 coins &7for killing one of the &fGrave Lord''s &7minions'"]
if not has('apple-sickness'): add += ["    apple-sickness:", "      enabled: true", "      cooldown-seconds: 15", "      enchanted-cooldown-seconds: 30",
    "      nausea-seconds: 5", "      hunger-seconds: 10", "      hunger-level: 2", "      message: '&2&lAPPLE SICKNESS &7- no more golden apples for &f{s}s'"]
blk = [re.sub(r'^    leash-radius: \d+$', '    leash-radius: 50', l) for l in blk]
blk[1:1] = add
L[s:e] = blk
open(p, 'w', encoding='utf-8').write('\n'.join(L))
print('✅ added: ' + (', '.join(a.strip().split(':')[0] for a in add if a.startswith('    ') and not a.startswith('      ')) or 'nothing new') + ' | leash-radius 50')
PY
chown $(stat -c %u:%g $P) $C
grep -A30 '^  grave_lord:' $C | grep -E '^    (health|leash-radius|minion-kill|apple-sickness)'
echo "DONE - start Diamond."
