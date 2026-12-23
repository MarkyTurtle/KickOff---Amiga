#!/usr/bin/env python3
"""build_disk.py filesdir builddir out.adf: a bootable OFS disk with the assembled kload and game."""
import os,subprocess,sys,tempfile
files,build,out=sys.argv[1:4]
ASSEMBLED=('kick-off','kload')          # taken from builddir, not from the original disk
LEFT_OUT=('backup.pic',)                # the game never loads it
def path(n): return os.path.join(build if n in ASSEMBLED else files,n)
top=[n for n in os.listdir(files) if os.path.isfile(os.path.join(files,n)) and n not in LEFT_OUT]
# kload and the game first, then the rest by name: fewer head movements while loading
order=['kload','kick-off']+sorted((n for n in top if n not in ASSEMBLED),key=str.lower)
if os.path.exists(out): os.remove(out)
cmd=['xdftool',out,'create','+','format','KickOff','ofs','+','boot','install','boot1x']
for d in ('s','c'):
    cmd+=['+','makedir',d]
    for n in sorted(os.listdir(os.path.join(files,d))): cmd+=['+','write',os.path.join(files,d,n),d+'/'+n]
for n in order: cmd+=['+','write',path(n),n]
subprocess.run(cmd,check=True)
