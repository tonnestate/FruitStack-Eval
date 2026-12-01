"""JOIN001 canon: owner 2026-12-01 canonical-kernel Nullstellensatz. Coordinates a_v,b_v (2|V|),
x_v0=a_v, x_v1=b_v, x_v2=1+a_v+b_v over F2, Boolean quotient. Polys: a_v b_v; per edge a_ua_v, b_ub_v,
(1+a_u+b_u)(1+a_v+b_v). Checks: (i) table, (ii) identities z^3+1=ab and edge identity over F4 on all
Boolean points, (iii) soundness on 3-colourable graphs, (iv) 7-vertex core that defeated NulLA d1."""
import sys,os,itertools,random; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
g={'__file__':os.path.abspath('groetzsch.py')}; s=open('groetzsch.py').read(); exec(s[:s.index("print('graph")],g)
r={'__file__':os.path.abspath('ns_repr.py')}; s=open('ns_repr.py').read(); exec(s[:s.index("print('graph col")],r)
ns=r['ns']
def mul(p,q):
    out={}
    for x in p:
        for y in q: out[x|y]=out.get(x|y,0)^1
    return {t for t,c in out.items() if c}
def canon(n,E):
    A=lambda v:1<<2*v; B=lambda v:1<<2*v+1
    P=[{A(v)|B(v)} for v in range(n)]
    for u,w in E:
        P+=[{A(u)|A(w)},{B(u)|B(w)},mul({0,A(u),B(u)},{0,A(w),B(w)})]
    return 2*n,P
# (ii) F4 identities: F4 = {0,1,w,w2} as ints 0..3 with w=2,w2=3; add=xor
MUL=[[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]]
def m(*a):
    r_=1
    for x in a: r_=MUL[r_][x]
    return r_
W=[1,2,3]  # omega^0, omega^1, omega^2
ok=True
for a,b in itertools.product((0,1),repeat=2):
    x=(a,b,1^a^b); z=0
    for c in range(3): z^=m(W[c],x[c])
    ok&= (m(z,z,z)^1)==(a&b)
for a1,b1,a2,b2 in itertools.product((0,1),repeat=4):
    xu=(a1,b1,1^a1^b1); xv=(a2,b2,1^a2^b2); zu=zv=0
    for c in range(3): zu^=m(W[c],xu[c]); zv^=m(W[c],xv[c])
    lhs=m(zu,zu)^m(zu,zv)^m(zv,zv); rhs=0
    for c in range(3): rhs^=m(W[(2*c)%3],xu[c]&xv[c])
    ok&= lhs==rhs
print('F4 identities on all Boolean points:',ok)
core=[(0,2),(0,4),(0,6),(1,2),(1,3),(1,7),(2,3),(3,7),(4,6),(4,7),(6,7)]
cases=dict(g['G']); cases['core7']=(8,core)
print('graph col coords d1 d2')
for name,(n,E) in cases.items():
    N,P=canon(n,E); d1=ns(N,P,1); d2=ns(N,P,2) if (not d1 and N<=24) else '-'
    print(name,g['colorable'](n,E),N,d1,d2,flush=True)
random.seed(8); col=bad=unc=hit=hitF4=0
for _ in range(150):
    n=random.randint(6,9); mm=round(random.uniform(1.6,2.6)*n); E=set()
    while len(E)<mm:
        u,w=sorted(random.sample(range(n),2)); E.add((u,w))
    E=sorted(E); c=g['colorable'](n,E); N,P=canon(n,E); d=ns(N,P,1)
    if c: col+=1; bad+=d
    else: unc+=1; hit+=d; hitF4+=g['nulla'](n,E); assert d or not g['nulla'](n,E)  # transfer: F4 d1 => canon d1
print('soundness: colourable',col,'wrongly refuted',bad,'| uncolourable',unc,'canon d1',hit,'F4 NulLA d1',hitF4)
