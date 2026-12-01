import sys,os,random; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from kcons import mink,col_ok
g={'__file__':os.path.abspath('groetzsch.py')}; src=open('groetzsch.py').read(); exec(src[:src.index("print('graph")],g)
r=dict(__file__=os.path.abspath('ns_repr.py')); s2=open('ns_repr.py').read(); exec(s2[:s2.index("print('graph col")],r)
random.seed(4)
for _ in range(120):
    n=random.randint(6,10); m=round(random.uniform(1.5,2.6)*n); E=set()
    while len(E)<m:
        u,w=sorted(random.sample(range(n),2)); E.add((u,w))
    E=sorted(E)
    if g['colorable'](n,E) or g['nulla'](n,E): continue
    # shrink to a vertex-minimal non-3-colourable subgraph that still defeats d1? report both
    print('n',n,'|E|',len(E),'E',E)
    Ec=list(E); i=0
    while i<len(Ec):
        F=Ec[:i]+Ec[i+1:]
        if not g['colorable'](n,F): Ec=F
        else: i+=1
    print('critical core |E|',len(Ec),Ec,'core NulLA d1:',g['nulla'](n,Ec),'k_G core:',mink(n,3,col_ok(Ec),6))
    Nx,Px=r['system'](n,E,False); print('full graph Boolean X d2:',r['ns'](Nx,Px,2))
