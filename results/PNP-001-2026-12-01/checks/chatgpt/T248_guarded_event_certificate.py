"""T248: partial-map guarded output certificate, original T246 model and metric."""
from itertools import product
from collections import Counter, defaultdict
from T246_event_projection import trace, encode, metric, C
from T247_interval_event_algebra_original import event_map, word_product, I, N, Z

def descriptor(M, beta):
    # Return (required input or None, output). None means no read restriction.
    if M == Z: raise ValueError('empty transition')
    if M in (I, N): return beta ^ (M == N), beta
    if M[0] == M[1]: return None, M[0]
    a = 0 if M[0] >= 0 else 1
    return a, M[a]

def valid(q, prog, steps, beta):
    # Reconstruct the positions from the supplied control trace.
    p=0; s=0; rows=[]
    for (ns,d),z in zip(steps,beta):
        if not 0 <= s < q: return False
        M=event_map(prog,s,ns,d)
        if M == Z: return False
        a,b=descriptor(M,z); rows.append((p,a,b)); p+=d; s=ns
    if s != q or len(steps)!=len(beta): return False
    # Direct implementation of the guarded A/B laws from T245.
    for t,(p,a,b) in enumerate(rows):
        if a is None: continue
        prev=[u for u in range(t) if rows[u][0]==p]
        if a != 0 and not prev: return False
        for u in prev:
            if rows[u][2] != a and not any(u<v<t for v in prev): return False
    return True

def gates(e):
    if e[0] in ('in','const'): return set()
    return {e}|gates(e[1])|gates(e[2])

def flexible_metric(cols, t, beta, req):
    n=max(1,(t-1).bit_length()); cost,expr=C[n]; mask=(1<<t)-1
    chosen=[]
    for col in cols:
        v=sum(b<<i for i,b in enumerate(col))
        chosen.append(min((f for f in cost if f&mask==v),key=lambda f:(cost[f],f)))
    keep=sum(1<<i for i,x in enumerate(req) if x)
    value=sum(b<<i for i,b in enumerate(beta))&keep
    bf=min((f for f in cost if f&keep==value),key=lambda f:(cost[f],f))
    base=set().union(*(gates(expr[f]) for f in chosen))
    # Same deterministic individual formula minimization as T246; beta has don't-cares.
    chosen.append(bf)
    return len(base|gates(expr[bf])),cost[bf],tuple((bf>>i)&1 for i in range(t))

def run():
    q=2; opts=[[(q,b,0),(q+1,b,0)]+[(s,w,d) for s,w,d in product(range(q),range(2),(-1,1))] for b in range(2)]
    stats=defaultdict(Counter); root=Counter(); mut=0; det=0; flipmut=0; flipdet=0; root_hidden=0; guarded_not=0; all_beta=0; accepted_beta=0
    for prog in product(*(opts[i%2] for i in range(2*q))):
        e=trace(q,prog)
        if not e: continue
        t=len(e); p,s,a,b,d,ns,L=zip(*e); st=stats[t]; st['runs']+=1
        K=encode([x+t for x in p],(2*t).bit_length())+encode(s,1)+encode([{-1:1,0:0,1:2}[x] for x in d],2)+encode(ns,2)
        lc=encode([x+1 for x in L],t.bit_length())
        M=[event_map(prog,ss,nn,dd) for ss,nn,dd in zip(s,ns,d)]
        req=[m in (I,N) for m in M]
        steps=list(zip(ns,d)); assert valid(q,prog,steps,b)
        m,beta_cost,beta=flexible_metric(K,t,b,req)
        assert valid(q,prog,steps,beta)
        st['K']+=metric(K,t)[2]; st['J_L']+=metric(K+[a,b]+lc,t)[2]; st['J']+=metric(K+[a,b],t)[2]
        st['K_beta']+=m; st['beta_formula']+=beta_cost; st['perm_events']+=sum(req); st['perm_runs']+=any(req)
        # Verify every beta assignment for this fixed valid skeleton.
        for z in product((0,1),repeat=t):
            good=all(not r or x==y for r,x,y in zip(req,z,b)); all_beta+=1; accepted_beta+=good
            assert valid(q,prog,steps,z)==good
        for i,r in enumerate(req):
            if r:
                z=list(beta); z[i]^=1; flipmut+=1; flipdet+=not valid(q,prog,steps,z)
        for i,old in enumerate(steps):
            for new in product(range(q+2),(-1,0,1)):
                if new==old: continue
                bad=steps.copy();bad[i]=new;mut+=1
                # Existentially quantify beta on the mutated control trace.
                ok=any(valid(q,prog,bad,z) for z in product((0,1),repeat=t))
                det+=not ok
        for pos in set(p):
            word=[mm for pp,mm in zip(p,M) if pp==pos]
            g=word_product(word); root[g]+=1
            if N in word and g!=N:root_hidden+=1
            # A NOT preceding a later guarded reset since last reset affects a domain condition.
            parity=0
            for mm in word:
                if mm==N:parity^=1
                elif mm!=I:
                    if -1 in mm and parity:guarded_not+=1
                    parity=0
    for t,st in sorted(stats.items()):print(t,dict(st))
    print('total',dict(sum(stats.values(),Counter())))
    print('long',dict(sum((s for t,s in stats.items() if t>=4),Counter())))
    print('beta assignments',all_beta,accepted_beta,'bit mutations',flipmut,flipdet,'control mutations',mut,det)
    print('root hidden NOT',root_hidden,'guarded odd parity',guarded_not,'roots',dict(root))
    assert mut==det and flipmut==flipdet
if __name__=='__main__':run()
