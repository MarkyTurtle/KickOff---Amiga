#!/usr/bin/env python3
"""collect_files.py kickoff-files extratime-files outdir: the files Extra Time read from the two disks, in one place.
Extra Time's own come first. Its title picture loses the text INSERT KICK-OFF AND PRESS ANY KEY."""
import os,shutil,struct,sys
ko,et,out=sys.argv[1:4]
FROM_KICK_OFF=('pitch.dat','fbgraph4.iff','panel.iff','FBGRAPH.new','FBGRAPH2.new','FONTS.BL3')
if os.path.exists(out): shutil.rmtree(out)
shutil.copytree(et,out)
for n in FROM_KICK_OFF:
    assert not os.path.exists(os.path.join(out,n)); shutil.copy(os.path.join(ko,n),out)

def unpack(d,n):                        # ByteRun1
    r=bytearray(); i=0
    while len(r)<n:
        c=d[i]; i+=1
        if c<128: r+=d[i:i+c+1]; i+=c+1
        elif c>128: r+=d[i:i+1]*(257-c); i+=1
    return r
def pack(row):
    r=bytearray(); i=0
    while i<len(row):
        n=1
        while i+n<len(row) and n<128 and row[i+n]==row[i]: n+=1
        if n>1: r+=bytes((257-n,row[i])); i+=n; continue
        j=i+1
        while j<len(row) and j-i<128 and not (j+1<len(row) and row[j]==row[j+1]): j+=1
        r+=bytes((j-i-1,))+row[i:j]; i=j
    return r
def clean(path,boxes):
    d=open(path,'rb').read(); p=12; body=None; head=None; q=d
    while p<len(d)-8:
        k,l=d[p:p+4],struct.unpack('>I',d[p+4:p+8])[0]
        if k==b'BMHD': w,h=struct.unpack('>2H',d[p+8:p+12]); planes=d[p+16]
        if k==b'BODY': body=p; break
        p+=8+l+(l&1)
    rb=w//8; px=unpack(d[body+8:],rb*planes*h)
    get=lambda x,y:sum((px[(y*planes+k)*rb+x//8]>>(7-x%8)&1)<<k for k in range(planes))
    def put(x,y,c):
        for k in range(planes):
            i=(y*planes+k)*rb+x//8; b=128>>x%8; px[i]=px[i]&~b|(b if c>>k&1 else 0)
    for x0,y0,x1,y1,sx,sy in boxes:
        c=get(sx,sy)                    # the plain colour round the text
        for y in range(y0,y1):
            for x in range(x0,x1): put(x,y,c)
    new=b''.join(bytes(pack(px[i:i+rb])) for i in range(0,len(px),rb))
    d=d[:body+4]+struct.pack('>I',len(new))+new+b'\0'*(len(new)&1)
    d=d[:4]+struct.pack('>I',len(d)-8)+d[8:]
    open(path,'wb').write(d)
clean(os.path.join(out,'title'),[(24,78,108,130,20,90)])
