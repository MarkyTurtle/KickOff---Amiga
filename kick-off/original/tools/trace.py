# Recursive-descent tracer for the unpacked KICK-OFF program (loads at $1B000).
# Used by gen_main.py; argv[1] = binary, argv[3] = annotations.
import sys,struct,re,collections
from capstone import *
BASE=0x1b000
from tables import CODE_END,RELOCS
from relocs import decode
ADDRESSES={a for a in decode(open(RELOCS,'rb').read())[0] if a>=BASE} if RELOCS else set()   # never the start of an instruction
b=open(sys.argv[1],'rb').read(); END=BASE+len(b)
md=Cs(CS_ARCH_M68K,CS_MODE_BIG_ENDIAN|CS_MODE_M68K_000)
def w(a): return struct.unpack('>H',b[a-BASE:a-BASE+2])[0]
def l(a): return struct.unpack('>I',b[a-BASE:a-BASE+4])[0]
names={};notes=collections.defaultdict(list);extra=[];notcode=set();RAW=set();
try:
    for ln in open(sys.argv[3]):
        ln=ln.rstrip('\n')
        if not ln.strip() or ln[0]=='#': continue
        k,a,r=(ln.split(None,2)+[''])[:3]; a=int(a,16)
        if k=='name': names[a]=r.strip()
        elif k=='note': notes[a].append(r)
        elif k=='code': extra.append(a)
        elif k=='data': notcode.add(a)   # looks like code but is not
        elif k=='raw': RAW.update(range(a,int(r,16)))   # leave these bytes alone
        elif k=='table':   # table of longs to code: count
            for i in range(int(r)): extra.append(l(a+4*i))
except IndexError: pass
ins={};refs=collections.defaultdict(set);todo=[0x1b01c]+extra;datarefs=collections.defaultdict(set);bad=[]
def one(a):
    if a in ADDRESSES or a in RAW: return None
    for i in md.disasm(b[a-BASE:a-BASE+10],a): return i
calls=set(extra)
while todo:
    a=todo.pop()
    while BASE<=a<END and a not in ins and not a&1:
        i=one(a)
        if i is None: bad.append(a);break
        ins[a]=i; m=i.mnemonic; n=a+i.size; o=i.op_str
        t=re.search(r'\$([0-9a-f]+)(\.l|\.w|\(pc\))?$',o)
        if re.match(r'(b(ra|sr|hi|ls|cc|cs|ne|eq|vc|vs|pl|mi|ge|lt|gt|le|hs|lo)|db\w+|jmp|jsr)(\.|$)',m.split()[0]) and t and '(a' not in o:
            T=int(t[1],16); refs[T].add(a)
            if m.startswith(('jsr','bsr')): calls.add(T)
            if BASE<=T<END: todo.append(T)
        for x in re.finditer(r'\$([0-9a-f]{5,6})\b',o):
            datarefs[int(x[1],16)].add(a)
        if m.startswith(('bra','jmp','rts','rte','rtr')): break
        a=n
def drain():
    while todo:
        a=todo.pop()
        while BASE<=a<END and a not in ins and not a&1:
            i=one(a)
            if i is None: bad.append(a);break
            ins[a]=i; m=i.mnemonic; n=a+i.size; o=i.op_str
            t=re.search(r'\$([0-9a-f]+)(\.l|\.w|\(pc\))?$',o)
            if re.match(r'(b(ra|sr|hi|ls|cc|cs|ne|eq|vc|vs|pl|mi|ge|lt|gt|le|hs|lo)|db\w+|jmp|jsr)(\.|$)',m.split()[0]) and t and '(a' not in o:
                T=int(t[1],16); refs[T].add(a)
                if m.startswith(('jsr','bsr')): calls.add(T)
                if BASE<=T<END: todo.append(T)
            for x in re.finditer(r'\$([0-9a-f]{5,6})\b',o): datarefs[int(x[1],16)].add(a)
            if m.startswith(('bra','jmp','rts','rte','rtr')): break
            a=n
def plausible(a,seen=None):
    # decodes cleanly to a flow end without illegal ops / odd targets
    if a in notcode or a&1 or not BASE+0x1c<=a<CODE_END or w(a)<0x400: return False
    for _ in range(400):
        if a in ins: return True
        i=one(a)
        if i is None or i.mnemonic.startswith('dc'): return False
        for x in re.finditer(r'\$([0-9a-f]{4,8})\.l',i.op_str):
            v=int(x[1],16)
            if not (0x1b000<=v<0x7d000 or 0xbfd000<=v<0xbff000 or 0xdff000<=v<0xdff200): return False
        if i.mnemonic.startswith(('bra','jmp','rts','rte')): return True
        a+=i.size
    return False
tabs=[]
while 1:
    cov={x for a,i in ins.items() for x in range(a,a+i.size)}
    new=set()
    for t,src in datarefs.items():
        if BASE<=t<CODE_END and t not in cov and plausible(t): new.add(t)
        # pointer tables referenced by code
        if BASE<=t<END-4 and t not in cov and not t&1 and l(t)<END:
            q=t;c=0
            while q<END-4 and q not in cov and (l(q)==0 or plausible(l(q))): c+=l(q)!=0; q+=4
            if c>=2 or (c==1 and q==t+4):
                for z in range(t,q,4):
                    if l(z) and l(z) not in ins: new.add(l(z))
                if c>=2: tabs.append((t,(q-t)//4))
    # any long anywhere in data pointing at code just after an rts/bra
    for z in range(CODE_END,END-4,2):
        v=l(z)
        if BASE+0x1c<=v<CODE_END and v not in cov and not v&1 and w(v-2) in (0x4e75,) and plausible(v): new.add(v)
    if not new: break
    calls|=new; todo+=list(new); drain()
cov=set()
for a,i in ins.items(): cov.update(range(a,a+i.size))
