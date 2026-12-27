#!/bin/bash
# Diamond SMP (copy of Finality SMP) -> its own ports, its own Discord channel, and cut off from the main SMP's
# store / website / ban list. Backs up every file it changes. Run with the Diamond server STOPPED.
D=/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906; CH=1578837181349503048; IP=${BOX_IP:?set BOX_IP}
MC=25578; VOICE=25579; VOTE=25580; PACK=25581
VEL=$(ls -d /var/lib/pterodactyl/volumes/eab5802e-* | head -1)
cd $D || { echo "❌ volume not found"; exit 1; }
B=$D/old-jars/diamond-setup-backup-$(date +%Y%m%d-%H%M); mkdir -p $B
python3 - "$D" "$B" "$CH" "$IP" $MC $VOICE $VOTE $PACK "$VEL" <<'PY'
import sys,os,re,shutil
D,B,CH,IP,MC,VOICE,VOTE,PACK,VEL=sys.argv[1:10]
def bak(f):
    dst=os.path.join(B,os.path.relpath(f,D) if f.startswith(D) else 'velocity.toml')
    os.makedirs(os.path.dirname(dst),exist_ok=True)
    if not os.path.exists(dst): shutil.copy2(f,dst)
def edit(rel,fn,label):
    f=rel if rel.startswith('/') else os.path.join(D,rel)
    if not os.path.exists(f): print(f"  - {label}: {rel} not found (skipped)"); return
    s=open(f,encoding='utf-8',errors='replace').read(); n=fn(s)
    if n==s: print(f"  · {label}: no change"); return
    bak(f); open(f,'w',encoding='utf-8').write(n); print(f"  ✅ {label}")
def sub(p,r,flags=re.M): return lambda s: re.sub(p,r,s,flags=flags)
print("== ports")
edit('server.properties',lambda s: re.sub(r'(?m)^query\.port=.*',f'query.port={MC}',re.sub(r'(?m)^server-port=.*',f'server-port={MC}',s)),f"server.properties -> {MC}")
edit('plugins/voicechat/voicechat-server.properties',lambda s: re.sub(r'(?m)^voice_host=.*',f'voice_host={IP}:{VOICE}',re.sub(r'(?m)^port=.*',f'port={VOICE}',s)),f"voice chat -> {VOICE} (voice_host {IP}:{VOICE})")
edit('plugins/Votifier/config.yml',sub(r'^port:\s*\d+',f'port: {VOTE}'),f"Votifier -> {VOTE}")
edit('plugins/Nexo/settings.yml',sub(r'^(\s+)port:\s*8082\b',rf'\g<1>port: {PACK}'),f"Nexo resource-pack server -> {PACK}")
print("== Discord channels -> "+CH)
for rel,keys in [('plugins/DiscordSRV/config.yml',['global"']),('plugins/FinalityPvP/config.yml',['channel-id']),('plugins/FinalityChallenges/config.yml',['channel-id']),
                 ('plugins/FinalityBosses/config.yml',['boss-channel','chat-channel']),('plugins/TeamEvents/config.yml',['channel-id']),('plugins/FinalityBans/config.yml',['channel-id'])]:
    def fn(s,keys=keys):
        for k in keys: s=re.sub(r'(?m)((?:^|[{,])\s*"?'+re.escape(k)+r'\s*:\s*["\']?)\d{17,20}(["\']?)',r'\g<1>'+CH+r'\2',s)
        return s
    edit(rel,fn,f"{rel.split('/')[1]} {', '.join(k.strip('\"') for k in keys)}")
print("== forget the main SMP's Discord messages (new ones get posted in the new channel)")
for rel,keys in [('plugins/FinalityPvP/data.yml',['team-vote-msg','dffb','date-msg']),('plugins/FinalityPvP/koth-data.yml',['info-msg','status-msg']),
                 ('plugins/FinalityPvP/leaderboard-data.yml',['message-id']),('plugins/FinalityBosses/data.yml',['timer-message-id']),
                 ('plugins/FinalityBosses/data-frost_king.yml',['timer-message-id']),('plugins/TeamEvents/data.yml',['team-vote-msg','date-msg'])]:
    edit(rel,lambda s,keys=keys: re.sub(r'(?m)^\s*('+'|'.join(map(re.escape,keys))+r')\s*:\s*["\']?\d{17,20}["\']?\s*\n','',s),f"{rel.split('/',1)[1]}: cleared {', '.join(keys)}")
def webhook_off(s):
    L=s.split('\n')
    for i,l in enumerate(L):
        if re.search(r'discord(app)?\.com/api/webhooks',l):
            for j in range(i-1,max(-1,i-20),-1):
                if re.match(r'^\s*Enabled:\s*true',L[j],re.I): L[j]=re.sub(r'(?i)true','false',L[j]); break
    return '\n'.join(L)
edit('plugins/VotingPlugin/Config.yml',webhook_off,"VotingPlugin Discord webhook off (it posts to the main SMP's channel)")
print("== cut off from the main SMP's store / website / ban list")
edit('plugins/FinalityWebStats/config.yml',sub(r'^enabled:\s*true','enabled: false'),"FinalityWebStats off (would overwrite the main SMP's stats on finalitymc.org)")
def bans(s):
    s=re.sub(r'(?ms)^(website:\s*\n(?:[ \t]+.*\n)*?[ \t]+enabled:\s*)true',r'\1false',s)
    s=re.sub(r'(?ms)^(network:\s*\n(?:[ \t]+.*\n)*?[ \t]+enabled:\s*)true',r'\1false',s)
    return s
edit('plugins/FinalityBans/config.yml',bans,"FinalityBans: website publish off + SMP/FFA link off (Discord kept -> new channel)")
print("== Velocity: add the server (not in the join list)")
v=os.path.join(VEL,'velocity.toml')
edit(v,lambda s: s if re.search(r'(?m)^diamond\s*=',s) else re.sub(r'(?m)^(\[servers\]\s*\n)',r'\1diamond = "'+IP+':'+MC+r'"\n',s,count=1),f'velocity.toml: diamond = "{IP}:{MC}"')
PY
if [ -f plugins/FinalityStore-1.0.0.jar ]; then mv plugins/FinalityStore-*.jar $B/ && echo "  ✅ FinalityStore disabled (same store ID as the main SMP - would steal its deliveries)"; fi
chown -R --reference=$D $D/server.properties $D/plugins 2>/dev/null; chown --reference=$VEL $VEL/velocity.toml
command -v ufw >/dev/null && ufw status | grep -q active && { ufw allow $VOICE/udp >/dev/null; ufw allow $VOTE/tcp >/dev/null; ufw allow $PACK/tcp >/dev/null; echo "  ✅ firewall: $VOICE/udp $VOTE/tcp $PACK/tcp open"; }
echo "== check"; grep -E "^(server-port|query.port)=" server.properties; grep -E "^(port|voice_host)=" plugins/voicechat/voicechat-server.properties; grep -rnoE "1578837181349503048" plugins/*/config.yml | cut -d: -f1 | sort | uniq -c
echo "backups: $B"; echo "➡ Start Diamond SMP, then 'velocity reload' in the Velocity console."
