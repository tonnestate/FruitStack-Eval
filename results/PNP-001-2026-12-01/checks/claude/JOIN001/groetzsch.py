"""JOIN001 groetzsch: reproduce owner 2026-12-01 table (k on G, X at k=4) and test degree-1 NulLA over F2
(3-colouring as x^3=1, x_i^2+x_ix_j+x_j^2=0; colours = cube roots of unity in F4; 1 in F2-span of
{m*f : deg m <= d} certifies non-3-colourability)."""
import sys,os,itertools; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from kcons import refutes,col_ok,colorable,mink
def wheel(r): return r+1,[(i,(i+1)%r) for i in range(r)]+[(i,r) for i in range(r)]
def mycielski(n,E):
    F=list(E)+[(u,n+w) for a,b in E for u,w in ((a,b),(b,a))]+[(n+i,2*n) for i in range(n)]
    return 2*n+1,[tuple(sorted(e)) for e in F]
C5=(5,[(i,(i+1)%5) for i in range(5)]); C7=(7,[(i,(i+1)%7) for i in range(7)]); C9=(9,[(i,(i+1)%9) for i in range(9)])
G={'W3':wheel(3),'W5':wheel(5),'W7':wheel(7),'W9':wheel(9),'W4(even)':wheel(4),'W6(even)':wheel(6),
   'Groetzsch=M(C5)':mycielski(*C5),'M(C7)':mycielski(*C7),'M(C9)':mycielski(*C9)}
def X_ok(n,E):  # slack-eliminated Exact-One: EO per vertex over 3 colour bits, AMO(x_uc,x_wc) per edge/colour
    cl=[(tuple(3*v+c for c in range(3)),'eo') for v in range(n)]+[((3*u+c,3*w+c),'amo') for u,w in E for c in range(3)]
    occ={}
    for s,t in cl:
        for v in s: occ.setdefault(v,[]).append((s,t))
    def ok(h):
        d=dict(h)
        for v,_ in h:
            for s,t in occ[v]:
                vals=[d[u] for u in s if u in d]
                if sum(vals)>=2: return False
                if t=='eo' and len(vals)==3 and sum(vals)!=1: return False
        return True
    return 3*n,ok
def nulla(n,E,d=1):
    # polynomials over F2 as sets of exponent tuples
    def mono(**e):
        x=[0]*n
        for k,v in e.items(): x[int(k[1:])]+=v
        return tuple(x)
    def var(i,p=1): x=[0]*n; x[i]=p; return tuple(x)
    one=tuple([0]*n)
    polys=[{var(i,3),one} for i in range(n)]
    for i,j in E:
        a=[0]*n;a[i]=1;a[j]=1
        polys.append({var(i,2),tuple(a),var(j,2)})
    mults=[one]+[var(i) for i in range(n)] if d>=1 else [one]
    if d>=2: mults+=[tuple(x+y for x,y in zip(var(i),var(j))) for i in range(n) for j in range(i,n)]
    rows=[]
    for f in polys:
        for m in mults:
            rows.append({tuple(a+b for a,b in zip(t,m)) for t in f})
    idx={}; vecs=[]
    for r in rows:
        v=0
        for t in r: v|=1<<idx.setdefault(t,len(idx))
        vecs.append(v)
    target=1<<idx.setdefault(one,len(idx))
    basis={}  # pivot bit -> vec
    for v in vecs:
        while v:
            p=v.bit_length()-1
            if p in basis: v^=basis[p]
            else: basis[p]=v; break
    t=target
    while t:
        p=t.bit_length()-1
        if p not in basis: return False
        t^=basis[p]
    return True
print('graph n |E| 3col k_G X:k=4refutes NulLA_d1_F2')
for name,(n,E) in G.items():
    col=colorable(n,E); kg=mink(n,3,col_ok(E),5 if n<=19 else 4)
    N,ok=X_ok(n,E); x4=refutes(N,2,ok,4) if N<=33 else '-'
    print(name,n,len(E),col,kg,x4,nulla(n,E),flush=True)
