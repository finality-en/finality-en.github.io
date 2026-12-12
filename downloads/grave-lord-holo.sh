#!/usr/bin/env bash
# Diamond SMP - CMI hologram "grave_lord_info" above the Grave Lord's pit. Run as root with DIAMOND STOPPED
# (CMI rewrites Holograms.yml when it shuts down). Re-running replaces just this hologram.
set -e
ID=71ff3aec-d103-4466-a9cd-58c06500b906; P=/var/lib/pterodactyl/volumes/$ID/plugins
if docker ps --format '{{.Names}}' | grep -q $ID; then echo "Stop Diamond SMP in the panel first, then run this again."; exit 1; fi
mkdir -p "$P/CMI/Saves"
F=$(ls "$P/CMI/Saves/" 2>/dev/null | grep -i '^holograms\.yml$' | head -1); F="$P/CMI/Saves/${F:-Holograms.yml}"
[ -f "$F" ] && cp -p "$F" "/root/fb-old/Holograms-$(date +%H%M).yml" 2>/dev/null || { mkdir -p /root/fb-old; touch "$F"; }
python3 - "$F" <<'PY'
import re, sys
f = sys.argv[1]
lines = [
    '{#E6E1C8>}&l☠ GRAVE LORD ☠{#B3242F<}',
    '&7The pit boss of &bDiamond SMP',
    '&7Next rise: &f%finalitybosses_next_grave_lord%',
    ' ',
    '&fBring a team &8(5-10+ players)',
    '&4PvP is OFF &7in the warzone while he lives',
    ' ',
    '&7&lHIS ATTACKS',
    '&8» &fIron Cage &7- lava + Marrow Mites, kill them!',
    '&8» &fGrave Smash &7- true damage, leave the red ring',
    '&8» &fArrow Storm &7- archers on the edge, keep moving',
    '&8» &fLightning Storm &7- hits everyone within 50 blocks',
    '&8» &fWithered + Risen &7- his minions, &a+5 coins &7each',
    '&8» &2Golden apples &7make you sick near him',
    ' ',
    '&6&lREWARDS',
    '&6Top 3 damage &7win reward vouchers &8(relic + finality keys)',
    '&7Loot chests for everyone + rare &6&lJACKPOT &7chests',
    '&b2% &7chance at &f&lMarrowfang &8(20% Wither II)',
]
def q(s): return "'" + s.replace("'", "''") + "'"
block = ['grave_lord_info:', '  Loc: world;-19.57;66.00;108.67', '  Interval: 1.0', '  Range: 64', '  RangeExtra: 74',
         '  Spacing: 0.27', '  SpacingIcon: 0.5', '  Lines:'] + ['  - ' + q(l) for l in lines]
text = open(f, encoding='utf-8').read()
text = re.sub(r'^grave_lord_info:\n(?:[ ]+.*\n|\n)*', '', text, flags=re.M)
if text and not text.endswith('\n'): text += '\n'
open(f, 'w', encoding='utf-8').write(text + '\n'.join(block) + '\n')
print('✅ grave_lord_info -> world -19.57 66 108.67 (%d lines)' % len(lines))
PY
chown $(stat -c %u:%g $P) "$F"
echo "DONE - start Diamond. Move it later in game with:  /cmi holo movehere grave_lord_info"
