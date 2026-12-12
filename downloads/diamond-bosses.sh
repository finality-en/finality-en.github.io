#!/usr/bin/env bash
# Diamond SMP - keep only Evil Elf, Frost King and Grave Lord; only the Grave Lord spawns on a timer. FinalityBosses 1.6.6.
# Run as root with DIAMOND STOPPED. Backups in /root/diamond-bosses-<time>.
set -u
ID=71ff3aec-d103-4466-a9cd-58c06500b906; P=/var/lib/pterodactyl/volumes/$ID/plugins; C=$P/FinalityBosses/config.yml; L=$P/FinalityBosses/loot.yml
if docker ps --format '{{.Names}}' | grep -q $ID; then echo "Stop Diamond SMP in the panel first, then run this again."; exit 1; fi
BK=/root/diamond-bosses-$(date +%F-%H%M); mkdir -p $BK; cp $C $L $BK/
curl -fsSL https://raw.githubusercontent.com/finality-en/finality-en.github.io/0f2c846/downloads/FinalityBosses-1.6.6.jar -o /tmp/fb.jar && echo "d2f23a04b5c8715ec74b37a42c72ec0ed77a1051b83852bb5573a01e6df41dfa  /tmp/fb.jar" | sha256sum -c --quiet - || { echo "❌ jar download/checksum"; exit 1; }
mv $P/FinalityBosses-*.jar $BK/ && cp /tmp/fb.jar $P/FinalityBosses-1.6.6.jar && chown $(stat -c %u:%g $P) $P/FinalityBosses-1.6.6.jar && echo "✅ FinalityBosses-1.6.6.jar installed"
python3 - "$C" "$L" <<'PY'
import re, sys
cp, lp = sys.argv[1:3]
GONE = ['krampus', 'yeti', 'nutcracker', 'blizzard_witch', 'hollow_king']
def cut(lines, header, indent):
    if header not in lines: return False
    s = lines.index(header); e = s + 1
    pat = re.compile(r'^(%s[A-Za-z_]|[^ #\s])' % (' ' * indent)) if indent else re.compile(r'^[A-Za-z_]')
    while e < len(lines) and not pat.match(lines[e]): e += 1
    while s > 0 and lines[s-1].startswith(' ' * indent + '#') and indent: s -= 1   # its comment header
    del lines[s:e]; return True
C = open(cp, encoding='utf-8').read().split('\n')
for b in GONE: print(('✅ removed boss ' if cut(C, '  ' + b + ':', 2) else '   (no ') + b + ('' if '  ' + b + ':' not in C else ''))
# main daily schedule (Evil Elf) OFF
for i, l in enumerate(C):
    if l == 'schedule:':
        for j in range(i + 1, len(C)):
            if re.match(r'^\S', C[j]): break
            if C[j].startswith('  enabled:'): C[j] = '  enabled: false'; print('✅ Evil Elf daily timer OFF (still spawnable by hand)'); break
        break
# Frost King timer OFF
if '  frost_king:' in C:
    s = C.index('  frost_king:'); e = s + 1
    while e < len(C) and not re.match(r'^(  [A-Za-z_]|[^ #\s])', C[e]): e += 1
    for j in range(s, e):
        if C[j] == '    schedule:':
            for k in range(j + 1, e):
                if not C[k].startswith('      '): break
                if C[k].startswith('      enabled:'): C[k] = '      enabled: false'; print('✅ Frost King timer OFF (still spawnable by hand)'); break
open(cp, 'w', encoding='utf-8').write('\n'.join(C))
L = open(lp, encoding='utf-8').read().split('\n')
n = sum(cut(L, b + ':', 0) for b in GONE)
open(lp, 'w', encoding='utf-8').write('\n'.join(L))
print('✅ loot.yml: removed %d old boss loot tables' % n)
PY
chown $(stat -c %u:%g $P) $C $L
echo "===== bosses left:"; awk '/^bosses:/{f=1;next} f&&/^[^ #]/{f=0} f&&/^  [a-z_]+:$/{print "   "$1}' $C
echo "===== Diamond TAB lines that mention bosses / timers:"
grep -rn -i -E "finalitybosses|elf|frost|krampus|yeti|nutcracker|witch|hollow|boss|koth" $P/TAB/*.yml 2>/dev/null | sed "s#$P/TAB/##" | head -40
echo "DONE - start Diamond, then paste me the TAB lines above."
