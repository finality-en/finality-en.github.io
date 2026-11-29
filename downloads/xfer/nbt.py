import struct,gzip,io
def rd(f,n): b=f.read(n); assert len(b)==n; return b
def pl(f,t):
    if t==1: return struct.unpack('>b',rd(f,1))[0]
    if t==2: return struct.unpack('>h',rd(f,2))[0]
    if t==3: return struct.unpack('>i',rd(f,4))[0]
    if t==4: return struct.unpack('>q',rd(f,8))[0]
    if t==5: return struct.unpack('>f',rd(f,4))[0]
    if t==6: return struct.unpack('>d',rd(f,8))[0]
    if t==7: n=struct.unpack('>i',rd(f,4))[0]; return rd(f,n)
    if t==8: n=struct.unpack('>H',rd(f,2))[0]; return rd(f,n)
    if t==9:
        et=rd(f,1)[0]; n=struct.unpack('>i',rd(f,4))[0]; return (et,[pl(f,et) for _ in range(n)])
    if t==10:
        d=[]
        while True:
            tt=rd(f,1)[0]
            if tt==0: return d
            n=struct.unpack('>H',rd(f,2))[0]; k=rd(f,n); d.append([k,tt,pl(f,tt)])
    if t==11: n=struct.unpack('>i',rd(f,4))[0]; return list(struct.unpack('>%di'%n,rd(f,4*n)))
    if t==12: n=struct.unpack('>i',rd(f,4))[0]; return list(struct.unpack('>%dq'%n,rd(f,8*n)))
    raise ValueError(t)
def wp(o,t,v):
    if t==1: o.write(struct.pack('>b',v))
    elif t==2: o.write(struct.pack('>h',v))
    elif t==3: o.write(struct.pack('>i',v))
    elif t==4: o.write(struct.pack('>q',v))
    elif t==5: o.write(struct.pack('>f',v))
    elif t==6: o.write(struct.pack('>d',v))
    elif t==7: o.write(struct.pack('>i',len(v))); o.write(v)
    elif t==8: b=v if isinstance(v,bytes) else v.encode(); o.write(struct.pack('>H',len(b))); o.write(b)
    elif t==9:
        et,items=v; o.write(bytes([et])); o.write(struct.pack('>i',len(items)))
        for x in items: wp(o,et,x)
    elif t==10:
        for k,tt,x in v:
            o.write(bytes([tt])); b=k if isinstance(k,bytes) else k.encode(); o.write(struct.pack('>H',len(b))); o.write(b); wp(o,tt,x)
        o.write(b'\0')
    elif t==11: o.write(struct.pack('>i',len(v))); o.write(struct.pack('>%di'%len(v),*v))
    elif t==12: o.write(struct.pack('>i',len(v))); o.write(struct.pack('>%dq'%len(v),*v))
def load(path):
    raw=gzip.open(path).read(); f=io.BytesIO(raw); t=rd(f,1)[0]; n=struct.unpack('>H',rd(f,2))[0]; name=rd(f,n); return name,pl(f,t)
def save(path,name,root):
    o=io.BytesIO(); o.write(b'\x0a'); o.write(struct.pack('>H',len(name))); o.write(name); wp(o,10,root)
    with gzip.open(path,'wb') as g: g.write(o.getvalue())
def uuid_ints(u):
    h=u.replace('-',''); return [struct.unpack('>i',bytes.fromhex(h[i:i+8]))[0] for i in range(0,32,8)]
def retarget(src,dst,new_uuid,new_name):
    name,root=load(src)
    for e in root:
        if e[0]==b'UUID' and e[1]==11: e[2]=uuid_ints(new_uuid)
        if e[0]==b'bukkit' and e[1]==10:
            for x in e[2]:
                if x[0]==b'lastKnownName': x[2]=new_name.encode()
    save(dst,name,root)
    n2,r2=load(dst); assert [x for x in r2 if x[0]==b'UUID'][0][2]==uuid_ints(new_uuid)
