#!/usr/bin/env python3
"""disk_layout.py original.adf outdir: record which blocks each file uses, keep every other block, and
recover the deleted copy of the game from blocks that no file owns."""
import struct,json,sys
d=open(sys.argv[1],'rb').read(); out=sys.argv[2]
B=lambda s:d[s*512:s*512+512]; W=lambda s:struct.unpack('>128I',B(s))
files={}
def walk(b,path):
    for h in W(b)[6:78]:
        while h:
            x=W(h); n=B(h)[432]; nm=path+B(h)[433:433+n].decode('latin1')
            if x[127]==2: walk(h,nm+'/')
            else:
                blk=[];k=h
                while k: y=W(k); blk+=[q for q in reversed(y[6:78]) if q]; k=y[126]
                files[nm]={'key':h,'size':x[81],'blocks':blk}
            h=x[124]
walk(880,'')
# unused tail of each file's last block: AmigaDOS writes whatever was in its buffer
slack=b''.join(B(f['blocks'][-1])[24+(f['size']-1)%488+1:] for _,f in sorted(files.items()))
open(out+'/slack.bin','wb').write(slack)
live={b for f in files.values() for b in f['blocks']}
json.dump(files,open(out+'/layout.json','w'),indent=1,sort_keys=True)
open(out+'/other_blocks.bin','wb').write(b''.join(B(s) for s in range(1760) if s not in live))
dead=sorted((W(s)[2],s,W(s)[3]) for s in range(2,1760) if W(s)[0]==8 and s not in live)
b=b''.join(B(s)[24:24+n] for _,s,n in dead)
print('files',len(files),'blocks',len(live),'orphans',len(dead),'from block',dead[0][0],'bytes',len(b))
open(out+'/deleted_kick-off_from_byte_488.bin','wb').write(b)
