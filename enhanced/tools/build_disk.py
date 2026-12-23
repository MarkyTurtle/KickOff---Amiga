#!/usr/bin/env python3
"""build_disk.py filesdir builddir out.adf: a bootable OFS disk with the assembled game."""
import os,subprocess,sys,tempfile
files,build,out=sys.argv[1:4]
ASSEMBLED=('kick-off',)                 # taken from builddir, not from the original disk
LEFT_OUT=('backup.pic','kload')         # never loaded; no longer needed
OWN=os.path.join(os.path.dirname(os.path.abspath(__file__)),'../disk')   # our startup-sequence
def path(n): return os.path.join(build if n in ASSEMBLED else files,n)
top=[n for n in os.listdir(files) if os.path.isfile(os.path.join(files,n)) and n not in LEFT_OUT]
# Files the game wants after start-up, in one file that it keeps in memory (see src/game/amiga/files.s).
# The formations come first: a machine short of memory keeps only those. The separate files stay on the disk
# for that case.
import struct
tactics=sorted(n for n in top if n.upper().startswith('TACT'))
league=sorted((n for n in top if n.lower().startswith(('lmenu','topleague','mainleague'))),key=str.lower)
names=tactics+league; body=b''; table=b''; base=10+24*len(names)
for n in names:
    x=open(path(n),'rb').read()
    table+=n.upper().encode().ljust(16,b'\0')+struct.pack('>2I',base+len(body),len(x))
    body+=x+b'\0'*(len(x)&1)
    if n==tactics[-1]: first=base+len(body)
with open(os.path.join(build,'RESIDENT.DAT'),'wb') as f:
    f.write(struct.pack('>2IH',base+len(body),first,len(names))+table+body)
ASSEMBLED+=('RESIDENT.DAT',)
top.append('RESIDENT.DAT')
# the game first, then the rest by name: fewer head movements while loading
order=['kick-off']+sorted((n for n in top if n!='kick-off'),key=str.lower)
if os.path.exists(out): os.remove(out)
subprocess.run(['xdftool',out,'create','+','format','KickOff','ofs','+','boot','install','boot1x'],check=True)

# The game knows this disk from a league data disk by the checksum of block 2, where the original has the
# protection's filler. Put a signature there and mark the block used, or a blank disk would look the same.
# This comes before the files, so that none of them is put there.
d=bytearray(open(out,'rb').read())
d[2*512:3*512]=(b'KICK OFF PROGRAM DISK. League saves must not go here. '*10)[:512]
bm=struct.unpack('>I',d[880*512+316:880*512+320])[0]
w=list(struct.unpack('>128I',d[bm*512:bm*512+512]))
w[1]&=~1                                # bit 0 of the first long = block 2; 0 = used
w[0]=0; w[0]=-sum(w)&0xffffffff
d[bm*512:bm*512+512]=struct.pack('>128I',*w)
open(out,'wb').write(d)

cmd=['xdftool',out,'makedir','s','+','write',OWN+'/s/startup-sequence','s/startup-sequence',
     '+','makedir','c','+','write',files+'/c/echo','c/echo']
for n in order: cmd+=['+','write',path(n),n]
subprocess.run(cmd,check=True)
