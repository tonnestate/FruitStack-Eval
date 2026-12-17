# Exact k=2 decision for N=s^2 via (sY-X)(sY+X)=s^2-1, X=2m+3, Y=2n+3.
import sys
def k2(s):
    M=s*s-1; out=[]
    for d in range(1,int(M**.5)+1):
        if M%d: continue
        e=M//d
        if (d+e)%2: continue
        sY=(d+e)//2; X=(e-d)//2
        if sY%s: continue
        Y=sY//s
        if X%2 and Y%2 and Y>=3:
            m,n=(X-3)//2,(Y-3)//2
            if m>=n+2: out.append((m,n))
    return out
S=int(sys.argv[1])
bad=[s for s in range(2,S+1) if not k2(s)]
print("k=2 fails for", len(bad), "of", S-1, "; s mod 4 of failures:", sorted(set(s%4 for s in bad)))
print("first failures:", bad[:30])
print("s≡2 mod4 failing:", [s for s in bad if s%4==2][:10])
