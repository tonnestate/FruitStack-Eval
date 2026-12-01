from itertools import combinations_with_replacement
from collections import Counter

def states(m):
    T=1<<m; q=m//2
    return [(t,p,b) for t in range(T+1) for p in list(range(q))+[2,3] for b in range(2)]

def address(s):
    t,p,b=s; return (t<<3)|(p<<1)|b

def make_predicates(S,m,K=4):
    A=[address(s) for s in S]; full=(1<<len(S))-1
    inputs=[sum(1<<j for j,x in enumerate(A) if x>>i&1) for i in range(m+4)]
    base=frozenset([0,full,*inputs]); levels=[set(base)]; old={base}; seen=set(base)
    for k in range(1,K+1):
        vals=set(); new=set()
        for s in old:
            for a,b in combinations_with_replacement(sorted(s),2):
                for g in (a^b,a&b):
                    if g in s: continue
                    vals.add(g)
                    if k<K: new.add(s|{g})
        levels.append(vals-seen);seen|=vals;old=new
    print('m',m,'address bits',m+4,'states',len(S),'predicates exact',list(map(len,levels)),flush=True)
    return levels,full

def trans(m,code,s):
    t,p,b=s; T=1<<m;q=m//2
    if p>=2:return s
    if t==T:return(t,3,b)
    op=(code>>(2*p))&3
    if op==0:return(t+1,2,b)
    if op==1:return(t+1,3,b)
    if op==2:return(t+1,(p+1)%q,1-b)
    if b:return(t+1,2,b)
    return(t+1,(p+1)%q,b)

def run(m):
    S=states(m); idx={s:i for i,s in enumerate(S)}; levels,full=make_predicates(S,m)
    B=sum(1<<i for i,s in enumerate(S) if s[1]==3)
    # forbidden target: reject or timeout, not simulated acceptance
    summary=Counter()
    for c in range(1<<m):
        F=[idx[trans(m,c,s)] for s in S]; start=idx[(0,0,c.bit_count()%2)]
        r=0;i=start
        while not r>>i&1:r|=1<<i;i=F[i]
        if S[i][1]!=2:continue
        assert not(r&B)
        # for each destination, bit mask of its predecessors
        pre=[0]*len(S)
        for a,b in enumerate(F):pre[b]|=1<<a
        # inductivity check sparse by enumerating selected states; reject quickly
        def induct(p):
            v=p
            while v:
                z=v&-v; v-=z
                if not(p>>F[z.bit_length()-1]&1):return False
            return True
        covered=0; coverall=0; kb=kg=ku=ke=None
        for k,ps in enumerate(levels):
            for p in ps:
                if not(p>>start&1):continue
                if not(induct(p)):continue
                covered|=B&~p; coverall|=full&~p
                if kg is None and not(p&B):kg=k
                if ke is None and p==r:ke=k
            if kb is None and covered==B:kb=k
            if ku is None and coverall==(full^r):ku=k
        summary[(kb,kg,ku,ke)]+=1
        print('code',format(c,f'0{m}b'),'path',r.bit_count(),'pointB',kb,'globalB',kg,'pointAll',ku,'exactReach',ke,flush=True)
    print('SUMMARY',m,summary,flush=True)
for m in (2,4):run(m)
