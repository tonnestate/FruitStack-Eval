"""JOIN001 tiles: k-consistency (existential k-pebble game) on positive 1-in-3.
Partial assignment = (varmask, onesmask), |vars| <= k, violating no clause on its variables.
Fixpoint: drop h with |h|<k lacking an extension to some variable; drop h with a dropped
one-variable restriction. Refuted iff the empty assignment is dropped.
Measures the minimal refuting k on UNSAT instances (UNSAT verified by DPLL)."""
import random, itertools, sys, statistics
src=open('join.py').read(); g={}; exec(src[:src.index('random.seed(1)')],g); solve=g['solve']
def ok(vm,om,C):
    for c in C:
        a=[(vm>>v&1, om>>v&1) for v in c]
        ones=sum(1 for s,o in a if s and o)
        if ones>=2: return False
        if all(s for s,_ in a) and ones!=1: return False
    return True
def refutes(N,C,k):
    F=set()
    for j in range(k+1):
        for S in itertools.combinations(range(N),j):
            vm=sum(1<<v for v in S)
            for bits in itertools.product((0,1),repeat=j):
                om=sum(1<<v for v,b in zip(S,bits) if b)
                if ok(vm,om,C): F.add((vm,om))
    changed=True
    while changed:
        changed=False
        for h in list(F):
            vm,om=h; size=bin(vm).count('1')
            # down-closure
            m=vm; bad=False
            while m:
                b=m&-m; m^=b
                if (vm^b,om&~b) not in F: bad=True; break
            if not bad and size<k:
                for v in range(N):
                    if vm>>v&1: continue
                    if (vm|1<<v,om) not in F and (vm|1<<v,om|1<<v) not in F: bad=True; break
            if bad: F.discard(h); changed=True
        if (0,0) not in F: return True
    return False
random.seed(5)
alpha=float(sys.argv[1]) if len(sys.argv)>1 else 0.8
KMAX={10:5,12:5,14:4,16:4,18:4,20:3}
print('alpha',alpha,'N: #UNSAT, distribution of minimal refuting k (None = > kmax)',flush=True)
for N in (10,12,14,16,18,20):
    res=[]; tries=0
    while len(res)<12 and tries<400:
        tries+=1; M=round(alpha*N); C=[tuple(random.sample(range(N),3)) for _ in range(M)]
        if solve(N,C,False)[0]: continue
        kmin=None
        for k in range(1,KMAX[N]+1):
            if refutes(N,C,k): kmin=k; break
        res.append(kmin)
    cnt={}
    for r in res: cnt[r]=cnt.get(r,0)+1
    print(N,len(res),'kmax',KMAX[N],sorted(cnt.items(),key=lambda x:(x[0] is None,x[0] or 0)),flush=True)
