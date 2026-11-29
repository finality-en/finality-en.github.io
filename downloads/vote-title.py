import re, shutil, sys, time
f = '/var/lib/pterodactyl/volumes/9b618852-57d9-4326-b2ae-506798142a97/plugins/CMI/Settings/Schedules.yml'
s = open(f, encoding='utf-8').read()
block = ("VoteReminder:\n  Enabled: true\n  MinPlayers: 1\n  Delay: 1800\n  Repeat: true\n  Feedback: false\n  Commands:\n"
         "  - 'cmi titlemsg all &b&l/VOTE \\n &7Vote for &afree rewards &7- type &f/vote'\n"
         "  - 'cmi sound entityexperienceorbpickup -all'\n")
shutil.copy2(f, f + '.bak-' + time.strftime('%Y%m%d-%H%M%S'))
m = re.search(r'(?ms)^VoteReminder:\n.*?(?=^[A-Za-z0-9_]+:|\Z)', s)
s = s[:m.start()] + block + s[m.end():] if m else s.rstrip('\n') + '\n' + block
open(f, 'w', encoding='utf-8').write(s)
print('VoteReminder schedule: "/VOTE" title on everyone\'s screen every 30 minutes')
