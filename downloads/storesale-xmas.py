import re, shutil, sys, time
f = '/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins/CMI/Settings/Schedules.yml'
s = open(f, encoding='utf-8').read()
L = '&8&m                                                  '
SND = ';;cmi sound entityexperienceorbpickup -all'
sale = ("broadcast! " + L + "\\n"
        " &b&l❄ &f&lSTORE SALE &b&l❄ &c&lLAST DAY\\n"
        " &f&lEVERYTHING &b&l55% OFF\\n"
        "\\n"
        " &a✔ &fRanks\\n"
        " &a✔ &fCrate keys & lootboxes\\n"
        " &a✔ &fSpecial Class Rolls\\n"
        "\\n"
        " &7store.finalitymc.org &8| &b&l/buy\\n" + L + SND)
bundle = ("broadcast! " + L + "\\n"
          " &c&l❄ &f&lCHRISTMAS BUNDLE &c&l❄\\n"
          " &a&l$37.99 &8&m$110.75&r &c&l66% OFF\\n"
          "\\n"
          " &a✔ &fSanta Hat\\n"
          " &a✔ &fElf Candy Cane &7(boss weapon)\\n"
          " &a✔ &f5x Special Class Rolls\\n"
          " &a✔ &f3x Relic Keys\\n"
          " &a✔ &f2x Glacier Armour Lootboxes\\n"
          "\\n"
          " &7Get it now: &b&l/buy\\n" + L + SND)
q = lambda x: "'" + x.replace("'", "''") + "'"
block = ("StoreSale:\n  Enabled: true\n  MinPlayers: 1\n  Delay: 180\n  Repeat: true\n  Feedback: false\n"
         "  Commands:\n  - " + q(sale) + "\n  - delay! 90\n  - " + q(bundle) + "\n")
m = re.search(r'(?ms)^StoreSale:\n.*?(?=^[A-Za-z0-9_]+:|\Z)', s)
if not m: print('StoreSale schedule not found - nothing changed'); sys.exit(1)
shutil.copy2(f, f + '.bak-' + time.strftime('%Y%m%d-%H%M%S'))
s = s[:m.start()] + block + s[m.end():]
open(f, 'w', encoding='utf-8').write(s)
print('StoreSale schedule: 55% sale message, then 90s later the Christmas Bundle - both every 3 minutes')
