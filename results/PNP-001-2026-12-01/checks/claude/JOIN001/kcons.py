"""JOIN001 kcons: worklist k-consistency (forth up to k, down-closed) for generic CSPs.
Used on 3COL(G) (domain 3, edge !=) and on Omega = Exact-One encoding of G (domain 2).
refutes(n, dom, partial_ok, k): True iff the empty partial assignment is eliminated."""
import itertools
def refutes(n, dom, partial_ok, k):
    F=set()
    for s in range(k+1):
        for S in itertools.combinations(range(n),s):
            for cs in itertools.product(range(dom),repeat=s):
                h=tuple(zip(S,cs))
                if partial_ok(h): F.add(h)
    cnt={}; work=[]
    for h in F:
        if len(h)<k:
            used={v for v,_ in h}
            for v in range(n):
                if v in used: continue
                c=sum(1 for a in range(dom) if tuple(sorted(h+((v,a),))) in F)
                cnt[(h,v)]=c
                if c==0: work.append(h)
    dead=set()
    while work:
        h=work.pop()
        if h in dead or h not in F: continue
        dead.add(h); F.discard(h)
        if h==(): return True
        used={v for v,_ in h}
        if len(h)<k:  # supersets die (down-closure)
            for v in range(n):
                if v in used: continue
                for a in range(dom):
                    g=tuple(sorted(h+((v,a),)))
                    if g in F: work.append(g)
        for i,(v,a) in enumerate(h):  # restriction loses an extension
            r=h[:i]+h[i+1:]
            if r in F:
                cnt[(r,v)]-=1
                if cnt[(r,v)]==0: work.append(r)
    return False
def col_ok(E):
    adj={}
    for u,w in E: adj.setdefault(u,set()).add(w); adj.setdefault(w,set()).add(u)
    def ok(h):
        d=dict(h)
        return all(not(w in d and d[w]==c) for v,c in h for w in adj.get(v,()))
    return ok
def colorable(n,E):
    adj=[set() for _ in range(n)]
    for u,w in E: adj[u].add(w); adj[w].add(u)
    order=sorted(range(n),key=lambda v:-len(adj[v])); col={}
    def bt(i):
        if i==n: return True
        v=order[i]
        for c in range(3):
            if all(col.get(w)!=c for w in adj[v]):
                col[v]=c
                if bt(i+1): return True
                del col[v]
        return False
    return bt(0)
def omega(n,E):
    """T138/T214 encoding: per vertex EO(v,0..2); per edge,colour EO(x_uc,x_wc,slack)."""
    var={}; x=lambda key: var.setdefault(key,len(var))
    C=[tuple(x(('v',v,c)) for c in range(3)) for v in range(n)]
    C+=[(x(('v',u,c)),x(('v',w,c)),x(('s',u,w,c))) for u,w in E for c in range(3)]
    occ={}
    for c in C:
        for v in c: occ.setdefault(v,[]).append(c)
    def ok(h):
        d=dict(h)
        for v,_ in h:
            for c in occ[v]:
                vals=[d[u] for u in c if u in d]
                if sum(vals)>=2 or (len(vals)==3 and sum(vals)!=1): return False
        return True
    return len(var),ok
def mink(n,dom,ok,kmax):
    for k in range(1,kmax+1):
        if refutes(n,dom,ok,k): return k
    return None
if __name__=='__main__':
    K4=[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
    assert not colorable(4,K4) and mink(4,3,col_ok(K4),4)==4
    C5=[(i,(i+1)%5) for i in range(5)]; assert colorable(5,C5) and not refutes(5,3,col_ok(C5),5)
    print('self-check ok')
