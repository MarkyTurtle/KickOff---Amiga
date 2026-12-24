#!/usr/bin/env python3
"""build_adf.py filesdir layoutdir out.adf [name=path ...]: rebuild the disk image, block for block."""
import struct,json,sys
F,L,O=sys.argv[1:4]; over=dict(x.split('=',1) for x in sys.argv[4:])
files=json.load(open(L+'/layout.json')); disk=[None]*1760
slack=open(L+'/slack.bin','rb').read(); p=0
for nm,f in sorted(files.items()):
    data=open(over.get(nm,F+'/'+nm),'rb').read()
    if len(data)!=f['size']: sys.exit('%s: %d bytes, the original has %d'%(nm,len(data),f['size']))
    for i,s in enumerate(f['blocks']):
        c=data[i*488:i*488+488]; nx=f['blocks'][i+1] if i+1<len(f['blocks']) else 0
        if len(c)<488: k=488-len(c); pad=slack[p:p+k]; p+=k
        else: pad=b''
        b=struct.pack('>6I',8,f['key'],i+1,len(c),nx,0)+c+pad
        k=-sum(struct.unpack('>128I',b))&0xffffffff; disk[s]=b[:20]+struct.pack('>I',k)+b[24:]
o=open(L+'/other_blocks.bin','rb').read(); n=0
for s in range(1760):
    if disk[s] is None: disk[s]=o[n:n+512]; n+=512
open(O,'wb').write(b''.join(disk))
