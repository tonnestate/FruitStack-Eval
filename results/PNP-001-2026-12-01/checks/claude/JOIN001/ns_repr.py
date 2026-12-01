"""JOIN001 ns_repr: does the algebraic certificate degree survive a change of representation?
Same graph, three encodings, multilinear/F4 Nullstellensatz over F2 with multipliers of degree <= d:
  F4 : x^3=1, x_i^2+x_ix_j+x_j^2=0 (NulLA, groetzsch.py)
  X  : Boolean exact-one, x^2=x: per vertex 1+x0+x1+x2, x_a x_b (a<b); per edge/colour x_uc x_wc
  Om : Boolean exact-one with slack variable per edge/colour (owner Omega, 3|V|+3|E| variables)
1 in F2-span(m*f) <=> degree-d certificate of non-3-colourability."""
import sys,os,itertools; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
g={'__file__':os.path.abspath(__file__)}
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'groetzsch.py')).read(); exec(src[:src.index("print('graph")],g)
def eo(c):  # exact-one over F2, multilinear
    a,b,d=c; return [{0,1<<a,1<<b,1<<d}]+[{(1<<x)|(1<<y)} for x,y in ((a,b),(a,d),(b,d))]
def system(n,E,slack):
    P=[]; N=3*n
    for v in range(n): P+=eo((3*v,3*v+1,3*v+2))
    for u,w in E:
        for c in range(3):
            if slack: P+=eo((3*u+c,3*w+c,N)); N+=1
            else: P.append({(1<<3*u+c)|(1<<3*w+c)})
    return N,P
def ns(N,P,d):
    mults=[0]+[sum(1<<v for v in S) for k in range(1,d+1) for S in itertools.combinations(range(N),k)]
    idx={}; basis={}
    def vec(p):
        v=0
        for t in p: v^=1<<idx.setdefault(t,len(idx))
        return v
    for f in P:
        for m in mults:
            prod={}
            for t in f: prod[t|m]=prod.get(t|m,0)^1
            v=vec([t for t,c in prod.items() if c])
            while v:
                p=v.bit_length()-1
                if p in basis: v^=basis[p]
                else: basis[p]=v; break
    t=1<<idx.setdefault(0,len(idx))
    while t:
        p=t.bit_length()-1
        if p not in basis: return False
        t^=basis[p]
    return True
print('graph col F4_d1 | X_d1 X_d2 X_d3 | Om_d1 Om_d2',flush=True)
for name in ['W3','W5','W7','W4(even)','Groetzsch=M(C5)']:
    n,E=g['G'][name]; col=g['colorable'](n,E)
    Nx,Px=system(n,E,False); No,Po=system(n,E,True)
    row=[name,col,g['nulla'](n,E),'|']+[ns(Nx,Px,d) for d in (1,2)]
    row.append(ns(Nx,Px,3) if Nx<=18 else '-'); row.append('|'); row.append(ns(No,Po,1))
    row.append(ns(No,Po,2) if No<=48 else '-')
    print(*row,flush=True)
