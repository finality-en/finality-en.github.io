import re, shutil, sys, time
f = '/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins/CMI/Settings/Schedules.yml'
s = open(f, encoding='utf-8').read()
L = '&8&m▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬'
SND = ';;cmi sound entityexperienceorbpickup -all'
sale = ("broadcast! " + L + "\\n&b&l❄ STORE SALE &7• &c&lLAST DAY ❄\\n&f&lEVERYTHING &b&l55% OFF&f!\\n"
        "&7Ranks, crates, keys & more\\n\\n&3➜ &bstore.finalitymc.org &7| &b&l/buy\\n" + L + SND)
bundle = ("broadcast! " + L + "\\n&c&l✦ CHRISTMAS BUNDLE ✦ &7• &a&lONLY $37.99\\n&7          &8(66% OFF - normally $110.75)\\n\\n"
          "&f• &cSanta Hat\\n&f• &aElf Candy Cane &7(boss weapon)\\n&f• &d5x Special Class Rolls\\n"
          "&f• &63x Relic Keys\\n&f• &b2x Glacier Armour Lootboxes\\n\\n&b&lGrab it now with &f&l/buy\\n" + L + SND)
q = lambda x: "'" + x.replace("'", "''") + "'"
block = ("StoreSale:\n  Enabled: true\n  MinPlayers: 1\n  Delay: 240\n  Repeat: true\n  Feedback: false\n  SingleLinear: true\n"
         "  Commands:\n  - " + q(sale) + "\n  - " + q(bundle) + "\n")
m = re.search(r'(?ms)^StoreSale:\n.*?(?=^[A-Za-z0-9_]+:|\Z)', s)
if not m: print('StoreSale schedule not found - nothing changed'); sys.exit(1)
shutil.copy2(f, f + '.bak-' + time.strftime('%Y%m%d-%H%M%S'))
s = s[:m.start()] + block + s[m.end():]
open(f, 'w', encoding='utf-8').write(s)
print('StoreSale schedule: alternates SALE (last day, 55%) and CHRISTMAS BUNDLE every 4 minutes')
