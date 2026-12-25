#!/usr/bin/env python3
"""List every routine and data item of a source tree with its comment, and check that none is without.
usage: index.py directory-with-src [INDEX.md "title"]     Without INDEX.md it only checks."""
import re,glob,os,sys
root=sys.argv[1]; bad=[]; L=[]; n=[0,0]
main=open(root+'/src/main.s').read()
order=re.findall(r'include\s+"game/([^"]+)"\s*; *(.*)',main)
for f,what in order:
    p=root+'/src/game/'+f
    if not os.path.exists(p): continue          # shared with another version
    rows=[]; note=[]
    for l in open(p):
        m=re.match(r'^(\w+):',l)
        if m and not re.match(r'loc_[0-9a-f]{5}$',m[1]):
            if not note: bad.append(f+': '+m[1])
            elif not m[1].startswith('txt_'): rows.append((m[1],' '.join(note)))
            n[f.startswith('data/')]+=1
        if l.startswith(';'): note.append(l[1:].strip())
        elif l.strip(): note=[]
    for t in ('sub_','dat_','bss_'):
        for x in re.findall(r'(?m)^(%s\w+):'%t,open(p).read()): bad.append(f+': '+x+' has no name')
    if rows:
        L+=['','## `%s`'%f,'',what[0].upper()+what[1:]+'.','','| Name | |','|---|---|']
        clean=lambda t: re.sub(r'^\S+\.s - .*?tools/annotations\.txt ','',t).replace('|','\\|').replace('<','&lt;').replace('*','\\*').replace('_','\\_').replace('[','\\[')
        L+=['| `%s` | %s |'%(a,clean(b)) for a,b in rows]
if len(sys.argv)>2:
    open(sys.argv[2],'w').write('# %s\n\nEvery routine and data item, in the order of the source, with the comment it has there. The texts in the five\nlanguages are left out. Made by `kick-off/original/tools/index.py`; change the comments in `tools/annotations.txt`.\n'%sys.argv[3]+'\n'.join(L)+'\n')
print('%d names in the code, %d in the data, %d without a comment'%(n[0],n[1],len(bad)))
if bad: print('\n'.join(bad)); sys.exit(1)
