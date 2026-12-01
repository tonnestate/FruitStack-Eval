from itertools import product
from functools import lru_cache
from collections import Counter
from time import perf_counter

# symbols (tape bit, head tag) tag -1 = no head, 0..q-1 states, q=accept, q+1=reject
# instruction (next tag, write bit, movement), A/R preserve tape and stay

def evaluate(q,prog,T):
    alphabet=tuple(product(range(2),range(-1,q+2)))
    def move(s):
        b,h=s
        return prog[2*h+b] if 0<=h<q else (h,b,0)
    def rule(l,c,r):
        b,h=c
        if h>=0:
            nh,nb,d=move(c)
            return (nb,nh if d==0 else -1)
        lh,_,ld=move(l); rh,_,rd=move(r)
        if ld==1:return (b,lh)
        if rd==-1:return (b,rh)
        return c
    blank=(0,-1)
    row={0:(0,0)}; rows=[row]; target=None
    for t in range(1,T+1):
        row={p:rule(row.get(p-1,blank),row.get(p,blank),row.get(p+1,blank)) for p in range(-t,t+1)}
        rows.append(row)
        acc=[p for p,s in row.items() if s[1]==q]
        if acc:target=(t,acc[0]);break
        if any(s[1]==q+1 for s in row.values()):return None
    if target is None:return None
    t,p=target
    @lru_cache(None)
    def supports(actual):
        out=rule(*actual); good=[]
        for mask in sorted(range(8),key=int.bit_count):
            if any(mask & m == m for m in good):continue
            choices=[(actual[i],) if mask>>i&1 else alphabet for i in range(3)]
            if all(rule(*triple)==out for triple in product(*choices)):good.append(mask)
        return tuple(good)
    @lru_cache(None)
    def dp(j,needed):
        if j==0:return len(needed)
        unions={frozenset()}
        for i in needed:
            actual=tuple(rows[j-1].get(i+d,blank) for d in (-1,0,1))
            opts=[frozenset(i+d-1 for d in range(3) if mask>>d&1) for mask in supports(actual)]
            cand={a|b for a in unions for b in opts}
            unions=set()
            for s in sorted(cand,key=lambda x:(len(x),tuple(sorted(x)))):
                if not any(z<=s for z in unions):unions.add(s)
        return len(needed)+min(dp(j-1,tuple(sorted(s))) for s in unions)
    cost=dp(t,(p,))
    return t,cost,(t+1)**2

def run(q,T):
    # A/R instructions preserve current bit; distinct moving transitions.
    opts=[[(q,b,0),(q+1,b,0)]+[(s,w,d) for s,w,d in product(range(q),range(2),(-1,1))] for b in range(2)]
    total=0; cnt=Counter(); sums=Counter(); ranges={}; first={}; start=perf_counter()
    for prog in product(*(opts[i%2] for i in range(2*q))):
        total+=1; res=evaluate(q,prog,T)
        if res is None:continue
        t,k,cone=res; cnt[t]+=1;sums[t]+=k
        ranges[t]=(min(ranges.get(t,(k,k))[0],k),max(ranges.get(t,(k,k))[1],k))
        if t not in first or k<first[t][0]:first[t]=(k,prog)
    print('q,T,total,accept,sec',q,T,total,sum(cnt.values()),round(perf_counter()-start,3),flush=True)
    print('t,count,min,max,sum,full_cone',[(t,cnt[t],*ranges[t],sums[t],(t+1)**2) for t in sorted(cnt)],flush=True)
    print('examples',first,flush=True)
def direct(q,prog,T):
    p=0; state=0; tape={}
    for t in range(1,T+1):
        b=tape.get(p,0)
        state,w,d=prog[2*state+b]
        tape[p]=w; p+=d
        if state==q:return t
        if state==q+1:return None
    return None

def verify(q,T):
    opts=[[(q,b,0),(q+1,b,0)]+[(s,w,d) for s,w,d in product(range(q),range(2),(-1,1))] for b in range(2)]
    n=0
    for prog in product(*(opts[i%2] for i in range(2*q))):
        res=evaluate(q,prog,T)
        assert (None if res is None else res[0])==direct(q,prog,T),prog
        n+=1
    print('Independent simulation verified:', n, 'programs; zero mismatches')

if __name__=='__main__':
    for q in (1,2):
        run(q,16)
        verify(q,16)
