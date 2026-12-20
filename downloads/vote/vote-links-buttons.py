#!/usr/bin/env python3
# Diamond /vote menu: replace each "Click here to vote on X" link with [ OPEN ] + [ COPY ] buttons.
# [ OPEN ] opens the page (hover shows the URL), [ COPY ] copies the URL to the clipboard (works even if
# the player's client blocks links). Edits the LIVE menu file in place, keeps everything else. Backup first.
import re, sys, shutil, os, time
F = sys.argv[1] if len(sys.argv) > 1 else '/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins/DeluxeMenus/gui_menus/finality_vote.yml'
s = open(F, encoding='utf-8').read()
pat = re.compile(r'''\[minimessage\] <gray>» <click:open_url:"(?P<url>[^"]+)"><hover:show_text:"<gray>Open (?P<name>[^"]+)"><(?P<col>\w+)><bold><u>Click here to vote on [^<]+</u></bold></hover></click>''')
def rep(m):
    u, n, c = m.group('url'), m.group('name'), m.group('col')
    return ('[minimessage] <gray>» <%s><bold>%s</bold></%s>  '
            '<click:open_url:"%s"><hover:show_text:"<gray>Open the vote page<newline><dark_gray>%s"><green><bold>[ OPEN ]</bold></green></hover></click>  '
            '<click:copy_to_clipboard:"%s"><hover:show_text:"<gray>Copy the link, then paste it in your browser"><aqua><bold>[ COPY ]</bold></aqua></hover></click>'
            % (c, n, c, u, u, u))
s2, n = pat.subn(rep, s)
if n == 0:
    sys.exit("❌ no old-style vote link lines found in %s - nothing changed (send it to Claude)" % F)
b = F + '.bak-buttons-' + time.strftime('%Y%m%d-%H%M%S'); shutil.copy2(F, b)
open(F, 'w', encoding='utf-8').write(s2)
print("✅ %d vote link lines now have [ OPEN ] + [ COPY ] buttons (backup: %s)" % (n, os.path.basename(b)))
print("   example:", next(l.strip() for l in s2.splitlines() if '[ COPY ]' in l)[:120] + '...')
print("➡ Now run in the Diamond console:  dm reload")
