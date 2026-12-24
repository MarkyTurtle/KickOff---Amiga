# pitch map, sound bank, tactics and in-memory tile sheets from the extracted files. assets.py gamedir outdir
import sys,struct,wave,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from ilbm2png import ilbm
from PIL import Image,ImageDraw
G,O=sys.argv[1:3]
d=open(G+'/pitch.dat','rb').read(); W,H=struct.unpack('>HH',d[:4]); m=d[4:]
t,i=ilbm(G+'/fbgraph4.iff'); im=Image.new('P',(W*16,H*16)); im.putpalette(t.getpalette())
used=set()
for y in range(H):
    for x in range(W):
        n=m[y*W+x]-1; used.add(n); im.paste(t.crop((n%20*16,n//20*16,n%20*16+16,n//20*16+16)),(x*16,y*16))
im.save(O+'/gfx/pitch_map_full.png'); print('pitch',W,H,'tiles used',len(used),'range',min(used),max(used))
s=open(G+'/sounds','rb').read(); a=struct.unpack('>I',s[:4])[0]; n=struct.unpack('>H',s[a:a+2])[0]; print('sound table at %x count %d file %x'%(a,n,len(s)))
offs=struct.unpack('>%dI'%n,s[a+2:a+2+4*n])
for k,o in enumerate(offs):
    per,ln=struct.unpack('>HI',s[o:o+6]); pcm=s[o+6:o+6+ln]
    if not per: print(k+1,'period 0');continue
    r=int(3546895/per); print('sample %2d @%05x period %4d (%5d Hz) len %6d (%.2fs)'%(k+1,o,per,r,ln,ln/r))
    w=wave.open(O+'/sounds/sample_%02d.wav'%(k+1),'wb'); w.setnchannels(1);w.setsampwidth(1);w.setframerate(r);w.writeframes(bytes((c+128)&255 for c in pcm));w.close()
for f in ('424','433','442','532'):
    b=open(G+'/TACT%s.DAT'%f,'rb').read(); P=[struct.unpack('>32H',b[64*k:64*k+64]) for k in range(10)]
    sh=im.convert('RGB').resize((W*16//4,H*16//4)); tiles=[]
    pal=['#e33','#39f','#fd3','#f7f','#3ee','#fff','#f80','#8f8','#c8f','#aaa']
    big=Image.new('RGB',(sh.width*6+50,sh.height*2+10),'black')
    for z in range(12):
        c=sh.copy();dr=ImageDraw.Draw(c); col,row=z//4,z%4
        x0=(192+col*304)/4;y0=(80+row*348)/4; dr.rectangle([x0,y0,x0+76,y0+87],outline='yellow')
        for k in range(10):
            x=(P[k][2*z]+192)/4;y=(P[k][2*z+1]+80)/4; dr.ellipse([x-5,y-5,x+5,y+5],fill=pal[k],outline='black'); dr.text((x-3 if k<8 else x-6,y-6),str(k+2),fill='black')
        big.paste(c,((z%6)*(sh.width+10),(z//6)*(sh.height+10)))
    big.save(O+'/gfx/tactics_%s.png'%f); print(f,'set-piece slots 12-15 of player 2:',P[0][24:32],'tail',b[640:660].hex())
