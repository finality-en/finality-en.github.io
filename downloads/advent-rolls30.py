import sys,re,shutil,time
p=sys.argv[1]; s=open(p,encoding='utf-8').read(); o=s
days={3:(3,2),7:(4,3),10:(2,1),14:(5,4),15:(2,1),19:(6,4),20:(2,1),24:(6,4),25:(8,7)}
L=s.split('\n')
for i,l in enumerate(L):
    m=re.match(r'^  (\d+):',l)
    if m and int(m.group(1)) in days:
        a,b=days[int(m.group(1))]
        l=l.replace(f'class roll give {{player}} {a}"',f'class roll give {{player}} {b}"')
        l=re.sub(rf'&d{a} (Special )?Class Rolls',lambda mm:f'&d{b} '+(mm.group(1) or '')+('Class Roll' if b==1 else 'Class Rolls'),l)
        l=re.sub(rf'&d{a} Class Rolls',f'&d{b} Class Rolls',l)
        L[i]=l
s='\n'.join(L)
# Day 25 is a multi-line block
s=s.replace('      - "class roll give {player} 8"','      - "class roll give {player} 7"').replace('8 Class Rolls, 5 Netherite','7 Class Rolls, 5 Netherite')
# rank bonus rolls: 70% chance per door (VIP avg 0.7, MVP/Finality avg 1.4)
s=s.replace('commands: ["class roll give {player} 1", "coins give {player} 100"','commands: ["70%:class roll give {player} 1", "coins give {player} 100"')
s=s.replace('commands: ["class roll give {player} 1", "coins give {player} 200"','commands: ["70%:class roll give {player} 1", "coins give {player} 200"')
# lucky rare 3 -> 2
s=s.replace('rolls:     {weight: 1, name: "&d3 Special Class Rolls",    commands: ["class roll give {player} 3"]}','rolls:     {weight: 1, name: "&d2 Special Class Rolls",    commands: ["class roll give {player} 2"]}')
# gift drops: 20 -> 1 roll, 30 -> 2 rolls
s=s.replace('&d3 Relic Keys &f+ &d2 Special Class Rolls", commands: ["ac key give {player} relic 3", "class roll give {player} 2"]','&d3 Relic Keys &f+ &d1 Special Class Roll", commands: ["ac key give {player} relic 3", "class roll give {player} 1"]')
s=s.replace('&#7fdfffa Glacier Lootbox &f+ &d3 Special Class Rolls", commands: ["ac key give {player} finality 6", "ac key give {player} relic 1", "elitelootbox give {player} glacier_set 1", "class roll give {player} 3"]','&#7fdfffa Glacier Lootbox &f+ &d2 Special Class Rolls", commands: ["ac key give {player} finality 6", "ac key give {player} relic 1", "elitelootbox give {player} glacier_set 1", "class roll give {player} 2"]')
if s==o: print('no change'); sys.exit()
shutil.copy(p,p+'.bak-%d'%time.time()); open(p,'w',encoding='utf-8').write(s)
import yaml; d=yaml.safe_load(s)
tot=0
for k,v in d['days'].items():
    for c in v.get('commands',[]):
        if 'class roll give' in c: tot+=int(c.split()[-1])
print('day class rolls total:',tot)
print('rank:',[t['commands'][0] for t in d['rank-bonus']])
print('gifts:',[ [c for c in g['commands'] if 'class roll' in c] for g in d['gift-drops']])
