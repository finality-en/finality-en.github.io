import sys,re,shutil,time
p=sys.argv[1]; s=open(p,encoding='utf-8').read(); o=s
# 1) no guaranteed class roll on every door
s=re.sub(r'(?ms)^every-door:\n.*?(?=^\S|\Z)','every-door:\n  name: ""\n  commands: []\n\n',s,count=1)
# 2) rank bonus: Finality gets the same class rolls as MVP (stacked total 2), short names for the menu tooltip
new='''rank-bonus:
  - permission: group.vip
    name: "&e&lVIP"
    commands: ["class roll give {player} 1", "coins give {player} 100", "give {player} golden_apple 2"]
  - permission: group.mvp
    name: "&d&lMVP"
    commands: ["class roll give {player} 1", "coins give {player} 200", "challenge give {player} glacial_shard 1"]
  - permission: group.finality
    name: "&b&lFINALITY"
    commands: ["coins give {player} 300", "challenge give {player} astral_shard 1", "ac key give {player} vote 1"]

'''
s=re.sub(r'(?ms)^rank-bonus:\n.*?(?=^\S|\Z)',new,s,count=1)
if s==o: print('no change'); sys.exit()
shutil.copy(p,p+'.bak-%d'%time.time()); open(p,'w',encoding='utf-8').write(s)
import yaml; d=yaml.safe_load(s); print('every-door:',d['every-door']); print('rank tiers:',[ (t['name'],t['commands']) for t in d['rank-bonus']])
