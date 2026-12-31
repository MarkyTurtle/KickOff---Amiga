#!/usr/bin/env python3
"""Checks the documents against the source: names, files, links, subsystems, features. BUILDING.md says what and why."""
import os,re,sys
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)),'..'))
SUBSYSTEMS='kick-off/original/docs/SUBSYSTEMS.md'
GENERATED=('INDEX.md',)                             # made from the source, so it is right by itself
bad=[]

files=[]
for d,sub,names in os.walk('.'):
    sub[:]=[x for x in sub if x not in ('.git','build','__pycache__')]
    files+=[os.path.relpath(os.path.join(d,n),'.') for n in names]
read=lambda p: open(p,encoding='latin-1' if p.endswith(('.s','.i')) else 'utf-8').read()
source=[f for f in files if '/src/' in f and f.endswith(('.s','.i'))]
docs=[f for f in files if f.endswith('.md')]

# every word used in the sources (comments left out) and in the tools
words=set()
for f in source: words|=set(re.findall(r'\w+',re.sub(r'(?m)^\s*[;*].*|\t;.*','',read(f))))
for f in files:
    if f.endswith(('.py','.sh')) and f!='tools/check_docs.py': words|=set(re.findall(r'\w+',read(f)))

def headings(text):
    text=re.sub(r'(?ms)^```.*?^```','',text); seen={}
    for h in re.findall(r'(?m)^#+ +(.*?)\s*$',text):
        a=re.sub(r'\[([^\]]*)\]\([^)]*\)',r'\1',h).lower()
        a=re.sub(r'[^\w\- ]','',a).replace(' ','-')
        n=seen.get(a,0); seen[a]=n+1
        yield a+('-%d'%n if n else '')
anchors={d:set(headings(read(d))) for d in docs}

names=links=0
for d in docs:
    text=read(d); plain=re.sub(r'(?ms)^```.*?^```','',text)
    for t in re.findall(r'(?<!!)\[[^\]]*\]\(([^)\s]+)\)',re.sub(r'`[^`\n]*`','',plain).replace('[]','[x]')):
        if re.match(r'\w+:',t): continue
        links+=1; path,_,anchor=t.partition('#')
        target=os.path.normpath(os.path.join(os.path.dirname(d),path)) if path else d
        if not os.path.exists(target): bad.append('%s: link to %s, which is not there'%(d,t))
        elif anchor and target in anchors and anchor not in anchors[target]: bad.append('%s: no heading for %s'%(d,t))
    if os.path.basename(d) in GENERATED: continue
    for t in re.findall(r'`([^`\n]+)`',plain):
        name=re.sub(r'\(a\d\)$','',t)
        if re.fullmatch(r'[a-z][a-z0-9]*(_[a-z0-9]+)+',name):
            names+=1
            if name not in words: bad.append('%s: %s is not in any source'%(d,name))
        elif re.fullmatch(r'[\w./-]+\.(s|i|py|sh)',t):
            names+=1; p=re.sub(r'^(\.\.?/)+','',t)
            if not any(('/'+f).endswith('/'+p) for f in files+['build/pack_sizes.i']): bad.append('%s: there is no file %s'%(d,t))

text=read(SUBSYSTEMS)
for f in sorted({os.path.basename(f) for f in source if '/src/game/' in f and '/data/' not in f}):
    if f not in text: bad.append('%s does not mention %s'%(SUBSYSTEMS,f))

text=read('ENHANCEMENTS.md')
for game in ('kick-off','extra-time'):
    f=game+'/enhanced/src/game/data/features_data.s'; t=read(f)
    switches=re.findall(r"dc\.b\s+'(.+) OFF'",t); count=int(re.search(r'FEATURES\s+equ\s+(\d+)',t)[1])
    if len(switches)!=count: bad.append('%s: %d features but %d English texts'%(f,count,len(switches)))
    for s in switches:
        if '* **%s**'%s.lower() not in text.lower(): bad.append('ENHANCEMENTS.md: the list has no entry for the switch %s (%s)'%(s,game))
for n,rest in re.findall(r'(?m)^\| (\d+) \|(.*)',text):
    if not re.search(r'(?m)^## %s\. '%n,text) and '](' not in rest: bad.append('ENHANCEMENTS.md: number %s has no section'%n)

print('%d documents: %d names and files, %d links, %d problems'%(len(docs),names,links,len(bad)))
if bad: print('\n'.join(bad)); sys.exit(1)
