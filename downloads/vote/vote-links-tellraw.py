#!/usr/bin/env python3
# Diamond /vote menu: send the vote buttons with tellraw instead of DeluxeMenus [minimessage]
# (DeluxeMenus' minimessage output lost its click events). Same 1.21.11 click_event/hover_event format as the
# working WebsiteReminder. Keeps [ OPEN ] (open_url) + [ COPY ] (copy_to_clipboard). Edits the LIVE file, backup first.
import re, sys, shutil, os, time, json
F = sys.argv[1] if len(sys.argv) > 1 else '/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins/DeluxeMenus/gui_menus/finality_vote.yml'
s = open(F, encoding='utf-8').read()
new_style = re.compile(r'''\[minimessage\] <gray>» <(?P<col>\w+)><bold>(?P<name>[^<]+)</bold></\w+>  <click:open_url:"(?P<url>[^"]+)">.*?\[ COPY \]</bold></aqua></hover></click>''')
old_style = re.compile(r'''\[minimessage\] <gray>» <click:open_url:"(?P<url>[^"]+)"><hover:show_text:"<gray>Open (?P<name>[^"]+)"><(?P<col>\w+)><bold><u>Click here to vote on [^<]+</u></bold></hover></click>''')
def tell(m):
    u, n, c = m.group('url'), m.group('name'), m.group('col')
    comp = ["",
        {"text": "» ", "color": "gray"},
        {"text": n, "color": c, "bold": True},
        {"text": "  "},
        {"text": "[ OPEN ]", "color": "green", "bold": True,
         "click_event": {"action": "open_url", "url": u},
         "hover_event": {"action": "show_text", "value": {"text": "Open the vote page\n", "color": "gray", "extra": [{"text": u, "color": "dark_gray"}]}}},
        {"text": "  "},
        {"text": "[ COPY ]", "color": "aqua", "bold": True,
         "click_event": {"action": "copy_to_clipboard", "value": u},
         "hover_event": {"action": "show_text", "value": {"text": "Copy the link, then paste it in your browser", "color": "gray"}}}]
    j = json.dumps(comp, ensure_ascii=False, separators=(',', ':'))
    assert "'" not in j
    return '[console] tellraw %player_name% ' + j
s2, a = new_style.subn(tell, s)
s2, b = old_style.subn(tell, s2)
site_line = re.compile(r'''\[minimessage\] <gray>» <click:open_url:"(?P<url>[^"]+)"><hover:show_text:"<gray>(?P<hover>[^"]+)"><(?P<col>\w+)><bold><u>(?P<txt>[^<]+)</u></bold></hover></click> <gray>(?P<rest>[^\'\n]*)''')
def tell_site(m):
    comp = ["", {"text": "» ", "color": "gray"},
        {"text": m.group('txt'), "color": m.group('col'), "bold": True, "underlined": True,
         "click_event": {"action": "open_url", "url": m.group('url')},
         "hover_event": {"action": "show_text", "value": {"text": m.group('hover'), "color": "gray"}}},
        {"text": " " + m.group('rest'), "color": "gray"}]
    j = json.dumps(comp, ensure_ascii=False, separators=(',', ':')); assert "'" not in j
    return '[console] tellraw %player_name% ' + j
s2, c = site_line.subn(tell_site, s2)
b += c
if a + b == 0:
    sys.exit("❌ no vote link lines found in %s - nothing changed (send it to Claude)" % F)
bk = F + '.bak-tellraw-' + time.strftime('%Y%m%d-%H%M%S'); shutil.copy2(F, bk)
open(F, 'w', encoding='utf-8').write(s2)
print("✅ %d vote link lines now use tellraw buttons (backup: %s)" % (a + b, os.path.basename(bk)))
print("➡ Now run in the Diamond console:  dm reload")
