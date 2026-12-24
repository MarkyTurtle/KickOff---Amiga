#!/usr/bin/env python3
"""check_disk.py disk.adf filesdir builddir: boot block and every file read back correctly."""
import struct,sys,os
d=open(sys.argv[1],'rb').read(); files,build=sys.argv[2:4]
OWN=os.path.join(os.path.dirname(os.path.abspath(__file__)),'../disk')
B=lambda s:d[s*512:s*512+512]; W=lambda s:struct.unpack('>128I',B(s))
assert len(d)==901120 and d[:4]==b'DOS\0'
s=0
for v in struct.unpack('>256I',d[:1024]): s+=v; s=(s&0xffffffff)+(s>>32)
assert s==0xffffffff,'boot block checksum'
n=[0,0]
def walk(b,path):
    for h in W(b)[6:78]:
        while h:
            x=W(h); assert sum(x)&0xffffffff==0; nm=path+B(h)[433:433+B(h)[432]].decode('latin1')
            if x[127]==2: walk(h,nm+'/')
            else:
                k=h;o=b''
                while k:
                    y=W(k)
                    for q in reversed(y[6:78]):
                        if q: assert sum(W(q))&0xffffffff==0; o+=B(q)[24:24+W(q)[3]]
                    k=y[126]
                p=os.path.join(build if nm in ('kick-off','START.DAT','LEAGUE.DAT') else OWN if nm[:2]=='s/' else files,nm)
                assert o==open(p,'rb').read(),nm; n[0]+=1; n[1]+=len(o)
            h=x[124]
walk(880,'')
assert d[1024:1032]==b'KICK OFF','block 2 signature'
assert sum(struct.unpack('>128I',d[1024:1536]))&0xffffffff,'signature must not look like a blank disk'
bm=W(880)[79]; assert sum(W(bm))&0xffffffff==0 and not W(bm)[1]&1
print('disk: %d files, %d bytes, all correct'%tuple(n))
