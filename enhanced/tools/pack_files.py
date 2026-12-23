#!/usr/bin/env python3
"""pack_files.py filesdir builddir: START.DAT, LEAGUE.DAT and their sizes (see src/game/amiga/files.s)."""
import os,struct,sys
files,build=sys.argv[1:3]
def pack(out,paths):
    base=2+24*len(paths); table=body=b''
    for p in paths:
        x=open(p,'rb').read(); n=os.path.basename(p).upper(); assert len(n)<16
        table+=n.encode().ljust(16,b'\0')+struct.pack('>2I',base+len(body),len(x)); body+=x+b'\0'*(len(x)&1)
    open(os.path.join(build,out),'wb').write(struct.pack('>H',len(paths))+table+body); return base+len(body)
def find(*starts):
    r=sorted((n for n in os.listdir(files) if n.lower().startswith(starts)),key=str.lower); assert r
    return [os.path.join(files,n) for n in r]
formations=pack('FORMATIONS.DAT',find('tact'))
start=pack('START.DAT',find('pitch.dat','panel.iff','fonts.bl3','cornsel')+[os.path.join(build,'FORMATIONS.DAT')])
league=pack('LEAGUE.DAT',find('lmenu','topleague','mainleague'))
with open(os.path.join(build,'pack_sizes.i'),'w') as f:
    f.write('FORMATION_PACK_SIZE\tequ\t%d\nSTART_PACK_SIZE\tequ\t%d\nLEAGUE_PACK_SIZE\tequ\t%d\n'%(formations,start,league))
