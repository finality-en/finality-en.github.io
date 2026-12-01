import sys,re,shutil,time
p=sys.argv[1]
s=open(p,encoding='utf-8').read()
if 'vip_rank_voucher:' in s: print('rank vouchers already added'); sys.exit(0)
shutil.copy(p,p+'.bak-%d'%time.time())
ranks=[('vip_rank_voucher','vip','&e&lVIP','#FFD84D'),('mvp_rank_voucher','mvp','&d&lMVP','#FF66CC'),('finality_rank_voucher','finality','&b&lFINALITY','#6EE7FF')]
block=''
for key,group,label,hexc in ranks:
    block+=f'''  {key}:
    type: bundle
    required-slots: 1
    material: NAME_TAG
    glow: true
    name: "&#{hexc[1:]}&l{label[4:]} Rank Voucher"
    lore:
      - "&7Unlocks the {label} &7rank &fpermanently&7."
      - "&7100% chance — no roll."
      - ""
      - "&8Already have this rank or higher?"
      - "&8Don't use it — trade it to another player!"
      - ""
      - "&eRight-click to redeem"
    claim-title: "{label} &a&lUNLOCKED!"
    claim-message: "&aYou now have the {label} &arank. Enjoy!"
    commands:
      - "lp user {{player}} parent add {group}"
      - "broadcast &6✦ &e{{player}} &6redeemed a {label} &6Rank Voucher!"
'''
s=re.sub(r'^vouchers:\n',lambda m:m.group(0)+block,s,count=1,flags=re.M)
open(p,'w',encoding='utf-8').write(s); print('added 3 rank vouchers')
