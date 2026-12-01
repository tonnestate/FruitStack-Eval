import itertools as it
import random
import numpy as np

def k_consistency(n, q, constraints, k):
    # Full k-local relations. Closure projects from every k-scope to every
    # (k-1)-scope and intersects all incoming projections. Empty => UNSAT.
    k=min(k,n)
    a=np.array(list(it.product(range(q),repeat=k)),dtype=np.int8)
    powers=q**np.arange(k-2,-1,-1,dtype=np.int64)
    maps=[a[:,[j for j in range(k) if j!=i]]@powers for i in range(k)]
    scopes=list(it.combinations(range(n),k)); si={s:i for i,s in enumerate(scopes)}
    low={s:i for i,s in enumerate(it.combinations(range(n),k-1))}
    lowarr=np.ones((len(low),q**(k-1)),dtype=bool)
    links=np.array([[low[s[:i]+s[i+1:]] for i in range(k)] for s in scopes],dtype=np.int32)
    allowed=np.ones((len(scopes),len(a)),dtype=bool)
    cache={}
    for scope,rel in constraints:
        assert len(scope)<=k
        for idx in it.combinations(range(k),len(scope)):
            if (rel,idx) not in cache:cache[(rel,idx)]=np.array([tuple(row[list(idx)]) in rel for row in a],dtype=bool)
        rest=set(range(n))-set(scope)
        for extra in it.combinations(sorted(rest),k-len(scope)):
            s=tuple(sorted(scope+extra)); idx=tuple(s.index(v) for v in scope)
            allowed[si[s]]&=cache[(rel,idx)]
    if not allowed.any(axis=1).all():return False,0
    rounds=0
    while True:
        rounds+=1; old=lowarr.copy()
        for i in range(k): allowed &= lowarr[links[:,i,None],maps[i][None,:]]
        if not allowed.any(axis=1).all():return False,rounds
        for i in range(k):
            proj=np.zeros((len(scopes),q**(k-1)),dtype=bool)
            for j in range(q**(k-1)):proj[:,j]=allowed[:,maps[i]==j].any(axis=1)
            np.logical_and.at(lowarr,links[:,i],proj)
        if not lowarr.any(axis=1).all():return False,rounds
        if np.array_equal(old,lowarr):return True,rounds

NE=frozenset((a,b) for a,b in it.product(range(3),repeat=2) if a!=b)
EO=frozenset(a for a in it.product(range(2),repeat=3) if sum(a)==1)
AMO=frozenset(a for a in it.product(range(2),repeat=2) if sum(a)<=1)
def graph_constraints(E):return [(e,NE) for e in E]
def exact(n,E,aux=False):
    C=[(tuple(range(3*v,3*v+3)),EO) for v in range(n)]
    for i,(u,v) in enumerate(E):
        for c in range(3):
            C.append(((3*u+c,3*v+c,3*n+3*i+c),EO) if aux else ((3*u+c,3*v+c),AMO))
    return 3*n+3*len(E)*aux,C

def colorable(n,E):
    adj=[set() for _ in range(n)]
    for u,v in E:adj[u].add(v);adj[v].add(u)
    col=[-1]*n
    def go():
        if -1 not in col:return True
        v=max((v for v in range(n) if col[v]<0),key=lambda v:(len({col[u] for u in adj[v] if col[u]>=0}),len(adj[v])))
        seen={col[u] for u in adj[v] if col[u]>=0}
        for c in range(3):
            if c not in seen:
                col[v]=c
                if go():return True
                col[v]=-1
        return False
    return go()
def wheel(r):return sorted({tuple(sorted((i,(i+1)%r))) for i in range(r)}|{(i,r) for i in range(r)})
def critical(n,seed):
    rng=random.Random(seed)
    for _ in range(200):
        E=[e for e in it.combinations(range(n),2) if rng.random()<.48]
        if colorable(n,E):continue
        rng.shuffle(E)
        for e in E[:]:
            F=[f for f in E if f!=e]
            if not colorable(n,F):E=F
        used=sorted({v for e in E for v in e})
        if len(used)!=n:continue
        assert all(colorable(n,[f for f in E if f!=e]) for e in E)
        return sorted(E)
    return None

def mycielski(n,E):
    return 2*n+1, sorted(set(E)|{(u,v+n) for u,v in E}|{(v,u+n) for u,v in E}|{(i+n,2*n) for i in range(n)})

def main():
    cases=[(f'W{r}',r+1,wheel(r)) for r in [3,4,5,6,7,9]]
    for n in [7,8,9,10,11,12]:
        E=critical(n,20261201+n)
        if E:cases.append((f'C{n}',n,E))
    for r in [5,7,9]:
        n,E=mycielski(r,sorted({tuple(sorted((i,(i+1)%r))) for i in range(r)}))
        cases.append((f"M{r}",n,E))
    for name,n,E in cases:
        truth=colorable(n,E); cg=graph_constraints(E)
        g=[k_consistency(n,3,cg,k) for k in range(3,min(n,5)+1)]
        b,C=exact(n,E)
        x=[k_consistency(b,2,C,k) for k in [3,4]]
        full=None
        if name in {"W3","W4","W5","W7","M5"}:
            b2,C2=exact(n,E,True);full=[k_consistency(b2,2,C2,k) for k in [3,4]]
        if name.startswith("M"):
            assert all(colorable(n,[f for f in E if f!=e]) for e in E)
        print(name,n,len(E),'SAT',truth,'G',g,'X',x,'full',full,'edges',E,flush=True)
if __name__=='__main__':main()
