"""Symbol-set certificates in the original T240/T241 machine model.
Exhaustive support minimization for t<=3; constructive upper bounds otherwise.
Run alongside T240_local_causal_certificates.py.
"""
from itertools import product,combinations
from functools import lru_cache
from collections import Counter,defaultdict
from time import perf_counter
from random import Random
from T240_local_causal_certificates import direct,evaluate

def analyze(q,prog,t,exact=False):
    alphabet=tuple(product(range(2),range(-1,q+2)))
    S=len(alphabet); full=(1<<S)-1; blank=(0,-1)
    def move(s):
        b,h=s
        return prog[2*h+b] if 0<=h<q else (h,b,0)
    def rule(l,c,r):
        b,h=c
        if h>=0:
            nh,nb,d=move(c); return (nb,nh if d==0 else -1)
        lh,_,ld=move(l); rh,_,rd=move(r)
        if ld==1:return (b,lh)
        if rd==-1:return (b,rh)
        return c
    rows=[{0:(0,0)}]
    for j in range(1,t+1):
        prev=rows[-1]; rows.append({p:rule(*(prev.get(p+d,blank) for d in (-1,0,1))) for p in range(-j,j+1)})
    p=next(p for p,s in rows[-1].items() if s[1]==q)
    cells=[(j,i) for j in range(t+1) for i in range(p-(t-j),p+t-j+1)]
    idx={c:i for i,c in enumerate(cells)}; N=len(cells)
    actual=[1<<alphabet.index(rows[j].get(i,blank)) for j,i in cells]
    table=[[[1<<alphabet.index(rule(a,b,c)) for c in alphabet] for b in alphabet] for a in alphabet]
    @lru_cache(None)
    def bits(m):return tuple(i for i in range(S) if m>>i&1)
    @lru_cache(None)
    def image(a,b,c):
        out=0
        for i,j,k in product(bits(a),bits(b),bits(c)):
            out|=table[i][j][k]
            if out==full:break
        return out
    parents=[None if j==0 else tuple(idx[j-1,i+d] for d in (-1,0,1)) for j,i in cells]
    def test(mask,goal):
        vals=[]
        for i,pa in enumerate(parents):
            v=full if not(mask>>i&1) else actual[i] if pa is None else image(*(vals[j] for j in pa))
            assert actual[i]&v
            vals.append(v)
        return not(vals[-1]&~goal),vals
    def verify(mask,goal):
        ok,vals=test(mask,goal);assert ok
        for i,pa in enumerate(parents):
            if pa is not None:
                assert all(table[a][b][c]&vals[i] for a,b,c in product(*(bits(vals[j]) for j in pa)))
        return sum(v!=full for v in vals)
    target=actual[-1]; accept=sum(1<<i for i,s in enumerate(alphabet) if s[1]==q)
    def optimize(goal):
        if exact:
            for k in range(1,N+1):
                for combo in combinations(range(N-1),k-1):
                    mask=(1<<(N-1))|sum(1<<i for i in combo)
                    if test(mask,goal)[0]:return verify(mask,goal)
        rng=Random(42); orders=[list(range(N-1)),list(reversed(range(N-1)))]
        for _ in range(10):
            order=list(range(N-1));rng.shuffle(order);orders.append(order)
        best=N
        for order in orders:
            mask=(1<<N)-1
            for i in order:
                trial=mask^(1<<i)
                if test(trial,goal)[0]:mask=trial
            best=min(best,verify(mask,goal))
        return best
    return optimize(target),optimize(accept)

def run():
    start=perf_counter(); totals=defaultdict(Counter); ranges={}
    q=2;T=16
    opts=[[(q,b,0),(q+1,b,0)]+[(s,w,d) for s,w,d in product(range(q),range(2),(-1,1))] for b in range(2)]
    for prog in product(*(opts[i%2] for i in range(2*q))):
        t=direct(q,prog,T)
        if t is None:continue
        base=evaluate(q,prog,T)[1]
        x,y=analyze(q,prog,t,exact=t<=3)
        # Original exact-symbol certificate is also valid in the extended class.
        x=min(base,x);y=min(x,y)
        z=totals[t];z['count']+=1;z['base']+=base;z['exact_symbol']+=x;z['accept']+=y;z['improved']+=x<base;z['accept_improved']+=y<base
        if t>=5:print('long',t,base,x,y,prog,flush=True)
    for t,z in sorted(totals.items()):print(t,dict(z), 'optimal' if t<=3 else 'upper bounds',flush=True)
    print('elapsed',perf_counter()-start)
if __name__=='__main__':run()
