import re,sys,glob,shutil,time
vol=sys.argv[1]
def letters(l): return re.sub(r'[&§][0-9a-fk-orA-FK-OR]|<[^>]*>|[\s\'"\-]','',l)
for f in glob.glob(vol+'/plugins/TAB/*.yml'):
    L=open(f,encoding='utf-8').read().split('\n')
    if not any('ɴᴇᴛᴡᴏʀᴋ' in l for l in L): continue
    shutil.copy(f,f+'.bak-%d'%time.time())
    plain=next((re.match(r"^\s*-\s*(['\"]?)(.*?)\1\s*$",l).group(2) for l in L if re.match(r'^\s*-\s',l) and '&m' in l and not letters(l.split('-',1)[1].replace('&m',''))),"&8&m                                        ")
    i=0
    while i<len(L):
        if 'ɴᴇᴛᴡᴏʀᴋ' in L[i]:
            prev=L[i-1]
            if '&m' in prev and letters(prev.split('-',1)[1]):        # events-style divider was copied by mistake
                new=re.sub(r'(?i)events|ᴇᴠᴇɴᴛꜱ','ɴᴇᴛᴡᴏʀᴋ',prev)
                new=re.sub(r'&[0-9a-f](&l)?(?=ɴᴇᴛᴡᴏʀᴋ)',lambda m:'&b'+(m.group(1) or ''),new)
                L[i-1]=new; del L[i]
                # the closing divider after the command line
                for k in range(i,min(i+4,len(L))):
                    if '&m' in L[k] and letters(L[k].split('-',1)[1]) and re.search(r'(?i)events|ᴇᴠᴇɴᴛꜱ',L[k]):
                        pre=re.match(r'^(\s*-\s*)',L[k]).group(1); L[k]=f"{pre}'{plain}'"; break
                # make sure the section is closed by a plain divider after the command line
                c=next((k for k in range(i-1,min(i+5,len(L))) if '/ꜰꜰᴀ' in L[k] or '/ꜱᴍᴘ' in L[k]),None)
                if c is not None and not (c+1<len(L) and '&m' in L[c+1]):
                    pre=re.match(r'^(\s*-\s*)',L[c]).group(1); L.insert(c+1,f"{pre}'{plain}'")
                print('fixed',f)
            break
        i+=1
    open(f,'w',encoding='utf-8').write('\n'.join(L))
    for l in L:
        if any(s in l for s in ('ɴᴇᴛᴡᴏʀᴋ','bungee','/ꜰꜰᴀ','/ꜱᴍᴘ')): print('  ',l.strip())
