#!/usr/bin/env python3
"""FFA spawn NPCs + holograms in the SMP style: /ffa (leaderboards) and /ffakit (edit kit) NPCs with click actions,
plus a personal-stats hologram, a top-20 kills board and top-10 boards for K/D, best streak and current streak. Placed around the FFA world spawn (Multiverse).
The FFA must be STOPPED (FancyNpcs/FancyHolograms save over the files while it runs). Re-running replaces them.
Move them in game afterwards: /npc movehere ffa_leaderboards  ·  /npc movehere ffa_kit  ·  /hologram movehere ffa_stats|ffa_top"""
import math, os, re, shutil, subprocess, sys, time
VOL = '/var/lib/pterodactyl/volumes/7bf900c2-aa97-4fcf-a0a3-78d93c283de9'; P = VOL + '/plugins'; WORLD = 'FFA'
CREATOR = '5b456f0e-ae46-4193-8785-a4f423593974'
if subprocess.run(['docker', 'ps', '-q', '-f', 'name=' + os.path.basename(VOL)], capture_output=True, text=True).stdout.strip():
    sys.exit('✘ The FFA is running - stop it in the panel first (FancyNpcs would overwrite the changes). Nothing changed.')

# ---- world spawn from Multiverse
w = open(P + '/Multiverse-Core/worlds.yml', encoding='utf-8').read()
m = re.search(rf'(?ms)^{WORLD}:\n(.*?)(?=^\S|\Z)', w)
sp = re.search(r'(?m)^  spawn-location:\s*\n((?:    .*\n)+)', m.group(1)) if m else None
if not sp: sys.exit(f'✘ No spawn-location for {WORLD} in Multiverse worlds.yml - set one with /mv setspawn in {WORLD}. Nothing changed.')
g = lambda k, d=0.0: float((re.search(rf'(?m)^\s+{k}:\s*([-\d.eE]+)', sp.group(1)) or [None, d])[1])
X, Y, Z, YAW = g('x'), g('y'), g('z'), g('yaw')
print(f'FFA spawn: {X:.1f} {Y:.1f} {Z:.1f} yaw {YAW:.0f}')
# forward = where a player at spawn looks; NPCs 5 blocks ahead, 3 to each side, facing back at spawn
rad = math.radians(YAW); fx, fz = -math.sin(rad), math.cos(rad); rx, rz = -fz, fx
def spot(fwd, side): return X + fx * fwd + rx * side, Z + fz * fwd + rz * side
face = (YAW + 180) % 360 - 180

def npc(uid, name, skin, cmd, x, z, sound):
    return f"""  {uid}:
    name: {name}
    creator: {CREATOR}
    displayName: <empty>
    type: PLAYER
    location:
      world: {WORLD}
      x: {x:.3f}
      y: {Y:.3f}
      z: {z:.3f}
      yaw: {face:.2f}
      pitch: 0.0
    showInTab: false
    spawnEntity: true
    collidable: true
    glowing: false
    glowingColor: white
    turnToPlayer: true
    turnToPlayerDistance: 30
    interactionCooldown: 0.0
    scale: 1.0
    visibility_distance: 250
    visibility: ALL
    skin:
      mirrorSkin: false
      identifier: '{skin}'
      variant: AUTO
    actions:
      ANY_CLICK:
        '1':
          action: player_command
          value: {cmd}
        '2':
          action: play_sound
          value: {sound}
"""
def holo(name, x, y, z, lines, npc=None, interval=-1, shadow=True, scale=1.0):
    t = '\n'.join("    - '" + l.replace("'", "''") + "'" for l in lines)
    return f"""  {name}:
    type: TEXT
    location:
      world: {WORLD}
      x: {x:.3f}
      y: {y:.3f}
      z: {z:.3f}
      yaw: {face:.2f}
      pitch: 0.0
    visibility_distance: 100
    visibility: ALL
    persistent: true
    scale_x: {scale}
    scale_y: {scale}
    scale_z: {scale}
    translation_x: 0.0
    translation_y: 0.0
    translation_z: 0.0
    shadow_radius: 0.0
    shadow_strength: 1.0
    text:
{t}
    text_shadow: {str(shadow).lower()}
    see_through: false
    text_alignment: center
    update_text_interval: {interval}
""" + (f"    linkedNpc: {npc}\n" if npc else '') + "    background: transparent\n"

lbx, lbz = spot(5, -3); kx, kz = spot(5, 3); smx, smz = spot(6, 0); stx, stz = spot(6, -7); tpx, tpz = spot(6, 7)
NPCS = {
    'f1a7e0d0-0001-4c1e-9f00-000000000ffa': npc('f1a7e0d0-0001-4c1e-9f00-000000000ffa', 'ffa_leaderboards', f'%finalityffa_{WORLD}_top_1_name%', 'ffa', lbx, lbz, 'entity.experience_orb.pickup'),
    'f1a7e0d0-0002-4c1e-9f00-000000000ffa': npc('f1a7e0d0-0002-4c1e-9f00-000000000ffa', 'ffa_kit', 'parsleyjosh', 'ffakit', kx, kz, 'item.armor.equip_netherite'),
    'f1a7e0d0-0003-4c1e-9f00-000000000ffa': npc('f1a7e0d0-0003-4c1e-9f00-000000000ffa', 'ffa_smp', 'santa', 'smp', smx, smz, 'block.portal.travel'),
}
HOLOS = {
    'ffa_leaderboards': holo('ffa_leaderboards', lbx, Y + 2.12, lbz, ['&#FF0048&lLEADERBOARDS', '&f/ffa', '', '&e⮞ Click Below ⮜'], 'ffa_leaderboards'),
    'ffa_kit': holo('ffa_kit', kx, Y + 2.12, kz, ['&#5FE2C5&lEDIT KIT', '&f/ffakit', '', '&e⮞ Click Below ⮜'], 'ffa_kit'),
    'ffa_smp': holo('ffa_smp', smx, Y + 2.12, smz, ['&#00FFFF&lFINALITY SMP', '&f/smp', '', '&e⮞ Click Below ⮜'], 'ffa_smp'),
    'ffa_stats': holo('ffa_stats', stx, Y + 2.6, stz, [
        '&#FF0048&lYOUR FFA STATS', '',
        f'&e★ &fELO: &e%finalityffa_{WORLD}_elo%  &7(%finalityffa_{WORLD}_rankdisplay%&7)',
        f'&c⚔ &fKills: &c%finalityffa_{WORLD}_kills%',
        f'&6☠ &fDeaths: &6%finalityffa_{WORLD}_deaths%',
        f'&b⚖ &fK/D: &b%finalityffa_{WORLD}_kdr%',
        f'&a✦ &fBest Streak: &a%finalityffa_{WORLD}_beststreak%'], interval=20, shadow=False),
    'ffa_top': holo('ffa_top', tpx, Y + 3.4, tpz,
        ['&#FF0048&lTOP 20 &c&lKILLS', '&7all time', ''] +
        [f'&7#{n} &f%finalityffa_{WORLD}_lb_kills_{n}_name% &8- &c%finalityffa_{WORLD}_lb_kills_{n}_value%'
         f'      &7#{n + 10} &f%finalityffa_{WORLD}_lb_kills_{n + 10}_name% &8- &c%finalityffa_{WORLD}_lb_kills_{n + 10}_value%' for n in range(1, 11)]
        + ['', '&e⮞ &f/ffa &efor more'], interval=40, shadow=False),
}
# per-stat top 10 boards (FinalityFFA 1.2.0+ placeholders, same stats as the website)
BOARDS = [('ffa_top_kdr', '&b&l⚖ TOP K/D', 'kdr', '&b'),
          ('ffa_top_beststreak', '&a&l✦ BEST STREAKS', 'beststreak', '&a'), ('ffa_top_streak', '&6&l✹ ON FIRE NOW', 'streak', '&6')]
for i, (name, title, stat, col) in enumerate(BOARDS):
    bx, bz = spot(11, -6 + i * 6)
    sub = {'kdr': '&7min. 10 games', 'streak': '&7current kill streaks'}.get(stat, '&7all time')
    rows = [f'&7#{n} &f%finalityffa_{WORLD}_lb_{stat}_{n}_name% &8- {col}%finalityffa_{WORLD}_lb_{stat}_{n}_value%' for n in range(1, 11)]
    HOLOS[name] = holo(name, bx, Y + 3.4, bz, [title, sub, ''] + rows, interval=40, shadow=False)

def put(path, top, blocks, key_re):
    s = open(path, encoding='utf-8').read() if os.path.exists(path) else ''
    if f'{top}:' not in s: s = s.rstrip('\n') + f'\n{top}:\n'
    blocks = dict(blocks)
    for k in list(blocks):   # re-run: keep where it was moved to in game, then drop the old copy
        old = re.search(rf'(?m)^  {re.escape(k)}:\n(?:    .*\n|\n)*', s)
        if old and blocks[k]:
            loc = re.search(r'(?m)^    location:\n(?:      .*\n)+', old.group(0))
            if loc: blocks[k] = re.sub(r'(?m)^    location:\n(?:      .*\n)+', lambda _: loc.group(0), blocks[k], count=1)
        s = re.sub(rf'(?m)^  {re.escape(k)}:\n(?:    .*\n|\n)*', '', s)
    i = s.index(f'{top}:') + len(f'{top}:\n')
    if s[i - 1] != '\n': s = s[:i - 1] + '\n' + s[i - 1:]
    s = s[:i] + ''.join(blocks.values()) + s[i:]
    s = re.sub(rf'(?m)^{top}: *\{{\}} *$', f'{top}:', s)
    shutil.copy2(path, path + '.bak-ffa-' + time.strftime('%Y%m%d-%H%M%S')) if os.path.exists(path) else None
    open(path, 'w', encoding='utf-8').write(s)

put(P + '/FancyNpcs/npcs.yml', 'npcs', NPCS, None)
HOLOS_GONE = ['ffa_top_kills']   # now the top-20 board
put(P + '/FancyHolograms/holograms.yml', 'holograms', {**{k: '' for k in HOLOS_GONE}, **HOLOS}, None)
for f in ('/FancyNpcs/npcs.yml', '/FancyHolograms/holograms.yml'): shutil.chown(P + f, *(lambda st: (st.st_uid, st.st_gid))(os.stat(P)))
print('✅ NPCs: ffa_leaderboards (/ffa, skin = #1 player), ffa_kit (/ffakit) and ffa_smp (/smp, back to Finality SMP)')
print('✅ Holograms: titles above both NPCs, ffa_stats, ffa_top (top 20 kills), ffa_top_kdr, ffa_top_beststreak, ffa_top_streak')
print('Start the FFA. Move anything in game: /npc movehere <name>  ·  /hologram movehere <name>')
