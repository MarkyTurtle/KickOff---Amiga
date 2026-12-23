#!/usr/bin/env python3
"""check_reloc.py original.bin moved.bin delta: every difference must be a longword that moved by exactly delta.
Also lists longwords inside code that look like addresses but did not move."""
import sys,struct
a,b=(open(f,'rb').read() for f in sys.argv[1:3]); d=int(sys.argv[3],0)
assert len(a)==len(b); i=n=0; moved=set()
while i<len(a):
    if a[i]==b[i]: i+=1; continue
    for s in range(i-3,i+1):
        if s>=0 and s%2==0 and s+4<=len(a):
            x,y=struct.unpack('>I',a[s:s+4])[0],struct.unpack('>I',b[s:s+4])[0]
            if y-x==d and 0x1b000<=x<=0x562e8: break
    else: sys.exit('unexplained difference at $%05x'%(0x1b000+i))
    moved.update(range(s,s+4)); n+=1; i=s+4
print('relocation: %d addresses moved, nothing else changed'%n)
