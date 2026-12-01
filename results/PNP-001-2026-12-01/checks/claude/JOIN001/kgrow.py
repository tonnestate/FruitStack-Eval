"""JOIN001 kgrow: minimal refuting k on 3COL(G) and on Omega(G).
Low-treewidth control: odd wheels W_r (planar, tw 3). Expander side: random UNSAT graphs reduced to a
4-critical subgraph (greedy edge deletion), K4-free variants preferred."""
import sys,os,random,time; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from kcons import refutes,col_ok,colorable,omega,mink
def wheel(r): return r+1,[(i,(i+1)%r) for i in range(r)]+[(i,r) for i in range(r)]
def critical(n,E):
    E=list(E); random.shuffle(E); i=0
    while i<len(E):
        F=E[:i]+E[i+1:]
        if not colorable(n,F): E=F
        else: i+=1
    used=sorted({v for e in E for v in e}); m={v:j for j,v in enumerate(used)}
    return len(used),[(m[u],m[w]) for u,w in E]
def hasK4(n,E):
    s={frozenset(e) for e in E}; import itertools
    return any(all(frozenset(p) in s for p in itertools.combinations(q,2)) for q in itertools.combinations(range(n),4))
def tw_ub(n,E):  # min-degree elimination upper bound
    adj=[set() for _ in range(n)]
    for u,w in E: adj[u].add(w); adj[w].add(u)
    alive=set(range(n)); w=0
    while alive:
        v=min(alive,key=lambda x:len(adj[x]&alive)); nb=adj[v]&alive; w=max(w,len(nb))
        for a in nb: adj[a]|=nb-{a}
        alive.discard(v)
    return w
print('ODD WHEELS: r n |E| tw<= k_G k_Omega(N)',flush=True)
for r in (3,5,7,9,11,13,15):
    n,E=wheel(r); kg=mink(n,3,col_ok(E),6)
    ko='-'
    if r<=5:
        N,ok=omega(n,E); ko=(mink(N,2,ok,4),N)
    print(r,n,len(E),tw_ub(n,E),kg,ko,flush=True)
random.seed(int(sys.argv[1]) if len(sys.argv)>1 else 7)
print('RANDOM 4-CRITICAL: n0 crit_n crit_|E| K4 tw<= k_G',flush=True)
for n0 in (10,14,18,22,26):
    got=0; tries=0
    while got<5 and tries<300:
        tries+=1; m=round(3.3*n0)
        E=set()
        while len(E)<m:
            u,w=sorted(random.sample(range(n0),2)); E.add((u,w))
        if colorable(n0,list(E)): continue
        n,Ec=critical(n0,E)
        k4=hasK4(n,Ec)
        if k4 and tries<250: continue   # prefer K4-free critical cores
        t=time.time(); kg=mink(n,3,col_ok(Ec),5)
        print(n0,n,len(Ec),k4,tw_ub(n,Ec),kg if kg else '>5',round(time.time()-t,1),flush=True); got+=1
