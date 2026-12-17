# Search N=s^2 = prod_{i=1..k}(m+i)/(n+i), k>=2, m>=n+k (disjoint intervals).
import sys
from math import prod
S=int(sys.argv[1]); K=int(sys.argv[2]); X=int(sys.argv[3])
found={}
for k in range(2,K+1):
    P=[prod(range(x+1,x+k+1)) for x in range(X+1)]
    idx={v:x for x,v in enumerate(P)}
    for s in range(2,S+1):
        N=s*s
        if N in found: continue
        for n in range(0,X+1):
            if N*P[n]>P[-1]: break
            m=idx.get(N*P[n])
            if m is not None and m>=n+k:
                found[N]=(k,m,n); break
for s in range(2,S+1):
    print(s*s, found.get(s*s,"NONE"))
