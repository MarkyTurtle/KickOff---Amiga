import sys,struct,os
from PIL import Image
def ilbm(p):
    d=open(p,'rb').read(); q=12; pal=[];body=None;hd=None
    while q+8<=len(d):
        t=d[q:q+4]; n=struct.unpack('>I',d[q+4:q+8])[0]; b=d[q+8:q+8+n]
        if t==b'BMHD': hd=struct.unpack('>HHhhBBBBHBBhh',b[:20])
        elif t==b'CMAP': pal=[tuple(b[i:i+3]) for i in range(0,len(b)-2,3)]
        elif t==b'BODY': body=b
        q+=8+n+(n&1)
    w,h,_,_,np,msk,cmp=hd[:7]; rb=((w+15)//16)*2; need=rb*np*h
    if cmp==1:
        o=bytearray();i=0
        while len(o)<need and i<len(body):
            c=body[i];i+=1
            if c<128:o+=body[i:i+c+1];i+=c+1
            elif c>128:o+=body[i:i+1]*(257-c);i+=1
        body=bytes(o)
    im=Image.new('P',(w,h));px=bytearray(w*h)
    for y in range(h):
        for pl in range(np):
            r=body[(y*np+pl)*rb:(y*np+pl+1)*rb]
            for x in range(w):
                if x>>3<len(r) and r[x>>3]>>(7-(x&7))&1: px[y*w+x]|=1<<pl
    im.putdata(bytes(px)); im.putpalette([c for t in (pal+[(0,0,0)]*256)[:256] for c in t]); return im,(w,h,np,cmp,len(pal))
if __name__=='__main__':
    src,dst=sys.argv[1:3]
    for f in sorted(os.listdir(src)):
        p=os.path.join(src,f)
        if os.path.isfile(p) and open(p,'rb').read(4)==b'FORM':
            im,i=ilbm(p); im.save(os.path.join(dst,f.replace('.','_')+'.png')); print('%-14s %dx%d %d planes cmp%d pal%d'%((f,)+i))
