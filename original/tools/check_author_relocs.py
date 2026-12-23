#!/usr/bin/env python3
"""Compare the addresses in our source with the author's own relocation table.
usage: check_author_relocs.py build/main.bin build/main_1c000.bin data/disk/deleted_kick-off_relocs.bin"""
import sys,struct,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from relocs import decode
A,M=(open(f,'rb').read() for f in sys.argv[1:3]); r,_=decode(open(sys.argv[3],'rb').read())
R={x for x in r if x>=0x1b000}|{0x1b01c+r[0]}   # the first entry lies before the ORG
mine=set(); i=0
while i<len(A):
    if A[i]!=M[i]:
        for s in range(i-3,i+1):
            if s>=0 and s%2==0 and struct.unpack('>I',M[s:s+4])[0]-struct.unpack('>I',A[s:s+4])[0]==0x1000: break
        mine.add(0x1b000+s); i=s+4
    else: i+=1
v=lambda a:struct.unpack('>I',(A[a-0x1b000:a-0x1afffc]+b'\0'*4)[:4])[0]
print("author's table: %d addresses   our source: %d   in both: %d"%(len(R),len(mine),len(R&mine)))
for n,s in (("author's only",R-mine),('ours only',mine-R)):
    if s: print(n,len(s),' '.join('%05x->%05x'%(a,v(a)) for a in sorted(s)))
sys.exit(R!=mine)
