# Moves one player's Finality data to a new account. Run ONLY with the servers stopped (the .sh wrapper checks).
import sys,os,re,json,shutil,sqlite3,time
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import nbt
S,F,OU,ON,NU,NN,MODE=sys.argv[1:8]   # MODE: move (old account emptied) | copy (old keeps everything)
LOG=[]
FIRST = S if S!='none' else F
if not os.path.exists(f'{FIRST}/world/playerdata/{OU}.dat'):
    print('❌ old player file not found - looks like this transfer already ran. Nothing changed.'); sys.exit(1)
def log(m): print(m); LOG.append(m)
def ind(l): return len(l)-len(l.lstrip(' '))
def keyre(u): return re.compile(r"^(\s*)['\"]?%s['\"]?:\s*(#.*)?$"%re.escape(u))

# ---------- yaml helpers (text based, only touch his own blocks) ----------
def blocks(lines,u):
    out=[];r=keyre(u)
    for i,l in enumerate(lines):
        m=r.match(l)
        if m:
            k=len(m.group(1)); j=i+1
            while j<len(lines) and (lines[j].strip()=='' or ind(lines[j])>k): j+=1
            while j>i+1 and lines[j-1].strip()=='': j-=1
            out.append((i,j,k))
    return out
def sibling(lines,i,k,u):
    """header index of uuid u at indent k within the same parent map as line i"""
    r=keyre(u); a=i
    while a>0 and (lines[a-1].strip()=='' or ind(lines[a-1])>=k): a-=1
    b=i
    while b<len(lines) and (lines[b].strip()=='' or ind(lines[b])>=k): b+=1
    for x in range(a,b):
        m=r.match(lines[x])
        if m and len(m.group(1))==k: return x
    return None
def fields(lines,i,j):
    d={}
    for l in lines[i+1:j]:
        m=re.match(r'^\s*([\w-]+):\s*(.*)$',l)
        if m: d[m.group(1)]=m.group(2)
    return d
def render(k,u,d,order):
    pad=' '*k; return [f"{pad}{u}:"]+[f"{pad}  {f}: {d[f]}" for f in order if f in d]
def yaml_merge(path,merge,label):
    if not os.path.exists(path): log(f'  - {label}: file missing, skipped'); return
    lines=open(path,encoding='utf-8').read().split('\n'); orig=list(lines); n=0
    while True:
        bl=blocks(lines,OU)
        if not bl: break
        i,j,k=bl[0]; old=fields(lines,i,j); order=[re.match(r'^\s*([\w-]+):',l).group(1) for l in lines[i+1:j] if re.match(r'^\s*([\w-]+):',l)]
        x=sibling(lines,i,k,NU); new=None
        if x is not None:
            xj=x+1
            while xj<len(lines) and (lines[xj].strip()=='' or ind(lines[xj])>k): xj+=1
            while xj>x+1 and lines[xj-1].strip()=='': xj-=1
            new=fields(lines,x,xj)
        res=merge(old,new)
        keep_old = MODE=='copy'
        newblock=render(k,NU,res,order+[f for f in res if f not in order])
        if x is not None:
            lines[x:xj]=newblock
            if x<i: d=len(newblock)-(xj-x); i+=d; j+=d
        else:
            lines[j:j]=newblock
        if not keep_old: del lines[i:j]
        n+=1
        if keep_old: break
    if lines!=orig: open(path,'w',encoding='utf-8').write('\n'.join(lines)); log(f'  ✅ {label}: {n} entr(y/ies) moved')
    else: log(f'  - {label}: nothing to do')
def num(v):
    try: return float(v) if '.' in v else int(v)
    except: return 0
def summer(sums=(),maxes=(),old_wins=()):
    def m(o,n):
        if n is None: r=dict(o)
        else:
            r=dict(n)
            for f in o:
                if f in sums: r[f]=str(num(o[f])+num(n.get(f,'0')))
                elif f in maxes: r[f]=str(max(num(o[f]),num(n.get(f,'0'))))
                elif f in old_wins or f not in r: r[f]=o[f]
        if 'name' in r: r['name']=NN
        return r
    return m
def line_map(path,label,how):
    """single-line maps '  <uuid>: N'. how: sum | copy"""
    if not os.path.exists(path): log(f'  - {label}: file missing'); return
    lines=open(path,encoding='utf-8').read().split('\n'); orig=list(lines)
    ro=re.compile(r"^(\s*)['\"]?%s['\"]?:\s*(\S+)\s*$"%re.escape(OU)); rn=re.compile(r"^(\s*)['\"]?%s['\"]?:\s*(\S+)\s*$"%re.escape(NU))
    for i,l in enumerate(lines):
        m=ro.match(l)
        if not m: continue
        x=next((y for y,ll in enumerate(lines) if rn.match(ll) and len(rn.match(ll).group(1))==len(m.group(1))),None)
        val=m.group(2)
        if how=='sum' and x is not None: lines[x]=f"{m.group(1)}{NU}: {num(lines[x].split(':')[1].strip())+num(val)}"
        elif x is None: lines.insert(i+1,f"{m.group(1)}{NU}: {val}")
        if how=='sum' and MODE=='move': lines=[ll for ll in lines if not ro.match(ll)]
        break
    if lines!=orig: open(path,'w',encoding='utf-8').write('\n'.join(lines)); log(f'  ✅ {label}')
    else: log(f'  - {label}: nothing to do')

# ---------- files named after the uuid ----------
def move_file(src,dst,label,retarget_nbt=False):
    if not os.path.exists(src): log(f'  - {label}: none'); return
    if retarget_nbt: nbt.retarget(src,dst,NU,NN)
    else: shutil.copy2(src,dst)
    try: shutil.copystat(src,dst); os.chown(dst,os.stat(src).st_uid,os.stat(src).st_gid)
    except Exception: pass
    if MODE=='move': os.remove(src)
    log(f'  ✅ {label}')

for root,name in (((S,'SMP'),) if S!='none' else ()) + (((F,'FFA'),) if F!='none' else ()):
    log(f'== {name}')
    w=f'{root}/world'
    for ext in ('.dat','.dat_old'): 
        if os.path.exists(f'{w}/playerdata/{NU}{ext}'): os.remove(f'{w}/playerdata/{NU}{ext}')
    move_file(f'{w}/playerdata/{OU}.dat',f'{w}/playerdata/{NU}.dat','player file (inventory, ender chest, XP, position, effects)',True)
    if MODE=='move' and os.path.exists(f'{w}/playerdata/{OU}.dat_old'): os.remove(f'{w}/playerdata/{OU}.dat_old')
    move_file(f'{w}/stats/{OU}.json',f'{w}/stats/{NU}.json','vanilla stats')
    move_file(f'{w}/advancements/{OU}.json',f'{w}/advancements/{NU}.json','advancements')
    mv=f'{root}/plugins/Multiverse-Inventories'
    for sub in ['groups/default','worlds/world','worlds/world_nether','worlds/world_the_end','worlds/koth']:
        if os.path.exists(f'{mv}/{sub}/{ON}.json'): move_file(f'{mv}/{sub}/{ON}.json',f'{mv}/{sub}/{NN}.json',f'Multiverse-Inventories {sub}')
    if os.path.exists(f'{mv}/players/{OU}.json'):
        d=json.load(open(f'{mv}/players/{OU}.json')); d.get('playerData',{})['lastKnownName']=NN
        json.dump(d,open(f'{mv}/players/{NU}.json','w'),separators=(',',':')); 
        if MODE=='move': os.remove(f'{mv}/players/{OU}.json')
        log('  ✅ Multiverse-Inventories player profile')
    yaml_merge(f'{root}/plugins/pvpstats/pvpstats.yml',summer(sums=('kills','deaths'),maxes=('streak','time'),old_wins=('elo',)),'PvPStats (kills/deaths added together)')

if S!='none':
    log('== SMP plugins')
    P=S+'/plugins'
    yaml_merge(f'{P}/finality-classes/players.yml',lambda o,n:dict(o),'Classes (his class replaces the new account\'s)')
    yaml_merge(f'{P}/FinalityChallenges/data.yml',summer(sums=('score',),maxes=('updated',)),'Challenges scores (added together)')
    yaml_merge(f'{P}/FinalityBans/mining.yml',summer(sums=('stone','netherrack','diamonds','diamond-veins','debris'),maxes=('since',)),'Anti-xray mining stats')
    line_map(f'{P}/FinalityPvP/playtime.yml','Playtime (added together)','sum')
    line_map(f'{P}/FinalityBans/data.yml','Ban offence count (carried over)','copy')
if F!='none': yaml_merge(f'{F}/plugins/FinalityFFA/stats/FFA.yml',summer(sums=('kills','deaths'),maxes=('best-streak',),old_wins=('elo',)),'FFA stats (FFA server)')

def db(path,label,fn):
    if not os.path.exists(path): log(f'  - {label}: missing'); return
    c=sqlite3.connect(path); 
    try: fn(c); c.commit(); log(f'  ✅ {label}')
    except Exception as e: c.rollback(); log(f'  ❌ {label}: {e}')
    finally: c.close()
def cmi(c):
    o=c.execute('select Homes,nickname,ChatColor,NameColor,TotalPlayTime,LogOutLocation,DeathLocation,TeleportLocation,Kits,DisplayName from users where player_uuid=?',(OU,)).fetchone()
    n=c.execute('select TotalPlayTime from users where player_uuid=?',(NU,)).fetchone()
    assert o and n, 'user row missing'
    c.execute('update users set Homes=?,nickname=?,ChatColor=?,NameColor=?,TotalPlayTime=?,LogOutLocation=?,DeathLocation=?,TeleportLocation=?,Kits=?,DisplayName=? where player_uuid=?',
              (o[0],o[1],o[2],o[3],(o[4] or 0)+(n[0] or 0),o[5],o[6],o[7],o[8],o[9],NU))
    if MODE=='move': c.execute('update users set Homes=NULL where player_uuid=?',(OU,))
if S!='none': db(f'{P}/CMI/cmi.sqlite.db','CMI: homes, nickname, chat colour, playtime, kit cooldowns',cmi)
def coins(c):
    o=c.execute('select coins from coinsengine_users where uuid=?',(OU,)).fetchone()[0]
    c.execute('update coinsengine_users set coins=coins+? where uuid=?',(o,NU))
    if MODE=='move': c.execute('update coinsengine_users set coins=0 where uuid=?',(OU,))
    log(f'    coins moved: {o}')
if S!='none': db(f'{P}/CoinsEngine/data.db','CoinsEngine coins',coins)
open('/tmp/transfer-log.txt','w').write('\n'.join(LOG)+'\n')
