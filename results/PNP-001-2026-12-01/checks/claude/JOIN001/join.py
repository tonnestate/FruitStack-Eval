"""JOIN001: positive 1-in-3, join of XOR space A and AMO space B.
Strategies: |A| = 2^(N-rank), |B| = #independent sets (N<=32), DPLL with clause-local
propagation (baseline), JOIN = same DPLL + Gaussian elimination of the XOR system at every node.
Reported: median search nodes; satisfiability cross-checked between both solvers."""
import random, statistics, sys
def rank_f2(rows):
    rows=[r for r in rows]; r=0; piv={}
    for row in rows:
        for b,pr in piv.items():
            if row>>b&1: row^=pr
        if row:
            b=row.bit_length()-1; piv[b]=row; r+=1
            for k in list(piv):
                if k!=b and piv[k]>>b&1: piv[k]^=row
    return r
def solve(N,C,use_xor):
    nodes=0
    def propagate(val):
        changed=True
        while changed:
            changed=False
            for c in C:
                vs=[val[v] for v in c]; ones=vs.count(1)
                if ones>=2: return False
                if ones==1:
                    for v in c:
                        if val[v] is None: val[v]=0; changed=True
                elif vs.count(0)==3: return False
                elif vs.count(0)==2:
                    for v in c:
                        if val[v] is None: val[v]=1; changed=True
            if use_xor and not changed:
                # rows: mask of free vars | rhs at bit N
                piv={}
                for c in C:
                    m=0; rhs=1
                    for v in c:
                        if val[v] is None: m|=1<<v
                        else: rhs^=val[v]
                    row=m|(rhs<<N)
                    for b,pr in piv.items():
                        if row>>b&1: row^=pr
                    low=row&((1<<N)-1)
                    if not low:
                        if row>>N&1: return False
                        continue
                    b=low.bit_length()-1
                    for k in list(piv):
                        if piv[k]>>b&1: piv[k]^=row
                    piv[b]=row
                for b,pr in piv.items():
                    low=pr&((1<<N)-1)
                    if low&(low-1)==0 and val[b] is None:
                        val[b]=pr>>N&1; changed=True
        return True
    deg=[0]*N
    for c in C:
        for v in c: deg[v]+=1
    def rec(val):
        nonlocal nodes
        nodes+=1
        if not propagate(val): return False
        free=[v for v in range(N) if val[v] is None and deg[v]]
        if not free: return True
        v=max(free,key=lambda x:deg[x])
        for b in (1,0):
            w=val.copy(); w[v]=b
            if rec(w): return True
        return False
    sat=rec([None]*N)
    return sat,nodes
def count_indep(N,adj):
    from functools import lru_cache
    @lru_cache(None)
    def f(mask):
        if not mask: return 1
        v=(mask&-mask).bit_length()-1
        return f(mask&~(1<<v)) + f(mask&~(1<<v)&~adj[v])
    return f((1<<N)-1)
random.seed(1)
alphas=[0.5,0.62,0.75]; Ns=[16,20,24,28,32,40,48]; R=30
print('N alpha  sat%  med_log2|A|  med_log2|B|  med_nodes_DPLL  med_nodes_JOIN',flush=True)
for a in alphas:
    for N in Ns:
        la=[];lb=[];nd=[];nj=[];sats=0
        for _ in range(R):
            M=round(a*N); C=[tuple(random.sample(range(N),3)) for _ in range(M)]
            r=rank_f2([sum(1<<v for v in c) for c in C]); la.append(N-r)
            if N<=32:
                adj=[0]*N
                for c in C:
                    for u in c:
                        for v in c:
                            if u!=v: adj[u]|=1<<v
                import math; lb.append(math.log2(count_indep(N,adj)))
            s1,n1=solve(N,C,False); s2,n2=solve(N,C,True); assert s1==s2
            sats+=s1; nd.append(n1); nj.append(n2)
        med=statistics.median
        print(N,a,round(100*sats/R),med(la),round(med(lb),1) if lb else '-',med(nd),med(nj),flush=True)
