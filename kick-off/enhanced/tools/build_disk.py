#!/usr/bin/env python3
"""build_disk.py filesdir builddir out.adf: a bootable OFS disk with the assembled game."""
import os,struct,subprocess,sys
files,build,out=sys.argv[1:4]
from disk_profile import *
def path(n): return os.path.join(build if n in ASSEMBLED else files,n)
top=[n for n in os.listdir(files) if os.path.isfile(os.path.join(files,n)) and n not in LEFT_OUT]
top=[n for n in top if not n.lower().startswith(START+FORMATIONS)]+['START.DAT','LEAGUE.DAT']
order=sorted(top,key=lambda n:(LOADING.index(n.lower()) if n.lower() in LOADING else 99,n.lower()))
if os.path.exists(out): os.remove(out)
subprocess.run(['xdftool',out,'create','+','format',LABEL,'ofs','+','boot','install','boot1x'],check=True)

# The game knows this disk from a league data disk by the checksum of block 2, where the original has the
# protection's filler. Put a signature there and mark the block used, or a blank disk would look the same.
# This comes before the files, so that none of them is put there.
d=bytearray(open(out,'rb').read())
d[2*512:3*512]=(SIGNATURE*12)[:512]
bm=struct.unpack('>I',d[880*512+316:880*512+320])[0]
w=list(struct.unpack('>128I',d[bm*512:bm*512+512]))
w[1]&=~1                                # bit 0 of the first long = block 2; 0 = used
w[0]=0; w[0]=-sum(w)&0xffffffff
d[bm*512:bm*512+512]=struct.pack('>128I',*w)
open(out,'wb').write(d)

cmd=['xdftool',out,'makedir','s','+','write',OWN+'/s/startup-sequence','s/startup-sequence',
     '+','makedir','c','+','write',files+'/c/echo','c/echo']
cmd+=['+','makedir','LEAGUES']          # saved leagues, if this disk is used for them
for n in order: cmd+=['+','write',path(n),n]
subprocess.run(cmd,check=True)
