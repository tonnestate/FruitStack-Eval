# For squares s^2 (s<=S) not solvable with k=2: search k=3..K, m<=X. Prints first hit per s.
import sys
from math import prod
sys.path.insert(0,'.')
S,K,X=map(int,sys.argv[1:4])
exec(open('k2.py').read().split('S=int')[0])
todo=[s for s in range(2,S+1) if not k2(s)]
hit={}
for k in range(3,K+1):
    P=[prod(range(x+1,x+k+1)) for x in range(X+1)]
    idx={v:x for x,v in enumerate(P)}; top=P[-1]
    for s in todo:
        if s in hit: continue
        N=s*s
        for n in range(X+1):
            v=N*P[n]
            if v>top: break
            m=idx.get(v)
            if m is not None and m>=n+k:
                assert prod(range(m+1,m+k+1))==N*prod(range(n+1,n+k+1))
                hit[s]=(k,m,n); break
    del P,idx
    print(f"after k={k}: {len(hit)}/{len(todo)} solved", flush=True)
print("UNSOLVED:", [s for s in todo if s not in hit])
print("hits:", sorted(hit.items())[:60])
