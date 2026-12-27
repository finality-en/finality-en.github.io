#!/usr/bin/env bash
# Read-only: KOTH, ban and vote Discord settings on Diamond. Links and secrets are masked.
python3 - <<'P'
import re, os, glob
P = '/var/lib/pterodactyl/volumes/71ff3aec-d103-4466-a9cd-58c06500b906/plugins/'
def m(s): s = re.sub(r'https?://\S*webhooks\S*', '<webhook>', s); s = re.sub(r'\b\d{1,3}(\.\d{1,3}){3}\b', '<ip>', s); return re.sub(r'(?i)((?:token|secret|password|key)\s*:\s*)\S{16,}', r'\1<hidden>', s)
def rd(f):
    try: return m(open(P + f, encoding='utf-8', errors='replace').read())
    except Exception as e: return 'missing: ' + f
def block(t, name):
    L = t.split('\n')
    for i, l in enumerate(L):
        if re.match(r'\s*' + name + r'\s*:', l):
            n = len(l) - len(l.lstrip()); j = i + 1
            while j < len(L) and (not L[j].strip() or len(L[j]) - len(L[j].lstrip()) > n or L[j].lstrip().startswith('-') and len(L[j]) - len(L[j].lstrip()) >= n): j += 1
            return '\n'.join(L[i:j])
    return name + ': not found'
print('== jars', [os.path.basename(x) for x in glob.glob(P + '*.jar') if re.search('PvP|Bans|Koth|Voting', x)])
print('== PvP'); print(block(rd('FinalityPvP/config.yml'), 'koth.*'))
print('== AxKoth schedulers'); print('\n'.join(l for l in rd('AxKoth/schedulers.yml').split('\n') if l.strip() and not l.strip().startswith('#')))
print('== FinalityBans'); print('\n'.join(l for l in rd('FinalityBans/config.yml').split('\n') if re.search('(?i)discord|channel|webhook', l)))
print('== Voting'); t = rd('VotingPlugin/Config.yml').split('\n'); print('\n'.join(t[1085:1125]))
print('== launch'); print('\n'.join(l for l in rd('FinalityUnlocks/config.yml').split('\n')[:60] if re.search('launch', l)))
P
