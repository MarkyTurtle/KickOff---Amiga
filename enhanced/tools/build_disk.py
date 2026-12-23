#!/usr/bin/env python3
"""build_disk.py filesdir builddir out.adf: a bootable OFS disk with the assembled game."""
import os,subprocess,sys,tempfile
files,build,out=sys.argv[1:4]
ASSEMBLED=('kick-off',)                 # taken from builddir, not from the original disk
LEFT_OUT=('backup.pic','kload')         # never loaded; no longer needed
OWN=os.path.join(os.path.dirname(os.path.abspath(__file__)),'../disk')   # our startup-sequence
def path(n): return os.path.join(build if n in ASSEMBLED else files,n)
top=[n for n in os.listdir(files) if os.path.isfile(os.path.join(files,n)) and n not in LEFT_OUT]
# the game first, then the rest by name: fewer head movements while loading
order=['kick-off']+sorted((n for n in top if n not in ASSEMBLED),key=str.lower)
if os.path.exists(out): os.remove(out)
cmd=['xdftool',out,'create','+','format','KickOff','ofs','+','boot','install','boot1x']
cmd+=['+','makedir','s','+','write',OWN+'/s/startup-sequence','s/startup-sequence',
      '+','makedir','c','+','write',files+'/c/echo','c/echo']
for n in order: cmd+=['+','write',path(n),n]
subprocess.run(cmd,check=True)

# The game knows this disk from a league data disk by the checksum of block 2, where the original has the
# protection's filler. Put a signature there and mark the block used, or a blank disk would look the same.
import struct
d=bytearray(open(out,'rb').read())
assert not any(d[2*512:3*512]),'block 2 is in use'
d[2*512:3*512]=(b'KICK OFF PROGRAM DISK. League saves must not go here. '*10)[:512]
bm=struct.unpack('>I',d[880*512+316:880*512+320])[0]
w=list(struct.unpack('>128I',d[bm*512:bm*512+512]))
w[1]&=~1                                # bit 0 of the first long = block 2; 0 = used
w[0]=0; w[0]=-sum(w)&0xffffffff
d[bm*512:bm*512+512]=struct.pack('>128I',*w)
open(out,'wb').write(d)
