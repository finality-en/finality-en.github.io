import re,sys,glob,shutil,time
vol,kind=sys.argv[1],sys.argv[2]
files=[f for f in glob.glob(vol+'/plugins/TAB/*.yml') if '%bungee_ffa%' in open(f,encoding='utf-8').read()]
if not files: print('no TAB file with player counts found'); sys.exit(1)
cmd={'smp':"&f/ꜰꜰᴀ &7- &cᴘʟᴀʏ ꜰɪɴᴀʟɪᴛʏ ꜰꜰᴀ",'ffa':"&f/ꜱᴍᴘ &7- &bᴘʟᴀʏ ꜰɪɴᴀʟɪᴛʏ ꜱᴍᴘ"}[kind]
title="&b&lɴᴇᴛᴡᴏʀᴋ"
counts="&7ꜰꜰᴀ: &b%bungee_ffa% &8| &7ꜱᴍᴘ: &b%bungee_smp%"
for f in files:
    shutil.copy(f,f+'.bak-%d'%time.time())
    L=open(f,encoding='utf-8').read().split('\n')
    sep=next((re.match(r"^\s*-\s*(['\"]?)(.*?)\1\s*$",l).group(2) for l in L if re.match(r'^\s*-\s',l) and '&m' in l),"&8&m                                    ")
    # drop old counts line and the /ffa or /smp lines added earlier
    L=[l for l in L if not (re.match(r'^\s*-\s',l) and ('%bungee_ffa%' in l or re.search(r"&f/(smp|ffa) &7- ",l)))]
    out=[];i=0
    while i<len(L):
        l=L[i]; out.append(l)
        m=re.match(r'^(\s*)footer:\s*$',l)
        if m:
            ki=len(m.group(1)); j=i+1; items=[]
            while j<len(L) and (re.match(r'^\s*-\s',L[j]) and len(L[j])-len(L[j].lstrip())>=ki):
                items.append(L[j]); j+=1
            if items:
                pre=re.match(r'^(\s*-\s*)',items[-1]).group(1)
                last_is_sep='&m' in items[-1]
                add=([title,counts,cmd,sep] if last_is_sep else [sep,title,counts,cmd])
                out.extend(items+[f"{pre}'{a}'" for a in add]); i=j; continue
        i+=1
    open(f,'w',encoding='utf-8').write('\n'.join(out))
    print('updated',f)
    for l in out:
        if 'ɴᴇᴛᴡᴏʀᴋ' in l or 'bungee' in l or '/ꜰꜰᴀ' in l or '/ꜱᴍᴘ' in l: print('  ',l.strip())
