# Runge data for H_k(X)=prod_{j odd<k}(X^2-j^2)=4H_k(Y), k even, X,Y odd (X=2m+k+1, Y=2n+k+1).
# G = polynomial part of sqrt(H) (deg r=k/2), R = G^2-H. G(X)^2-4G(Y)^2 = R(X)-4R(Y).
# On odd X: G(X)=sum g_j*C((X-1)/2, j) (Newton basis, step 2). D = lcm denominators -> D*G integer-valued.
# M = gcd(D*g_j, j>=1); c = D*g_0 mod M. Then D*(G(X)-2G(Y)) ≡ -c (mod M): if M∤c, |G(X)-2G(Y)| >= e0/D, e0=dist(c,MZ).
# Leading-term threshold (estimate, not rigorous): |Delta| ~ |rho|(a^s+4)Y^s/(4Y^r), a=4^(1/k).
from fractions import Fraction as Fr
from math import gcd, lcm, comb, log
import sys
def mul(a,b):
    out=[Fr(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): out[i+j]+=x*y
    return out
def ev(p,x):  # descending coeffs
    v=Fr(0)
    for c in p: v=v*x+c
    return v
for k in range(4, int(sys.argv[1])+1, 2):
    r=k//2
    H=[Fr(1)]
    for j in range(1,k,2): H=mul(H,[Fr(1),Fr(0),Fr(-j*j)])
    g=[Fr(1)]
    for i in range(1,r+1):
        s=sum(g[a]*g[i-a] for a in range(1,i))
        g.append((H[i]-s)/2)
    G=g  # descending, degree r
    G2=mul(G,G); Rf=[G2[i]-H[i] for i in range(len(H))]
    # R = trailing part
    while Rf and Rf[0]==0: Rf.pop(0)
    s=len(Rf)-1; rho=Rf[0]
    # Newton coefficients on odd X: values at X=1,3,...,2r+1
    vals=[ev(G,2*t+1) for t in range(r+1)]
    nc=[]; cur=vals[:]
    for j in range(r+1):
        nc.append(cur[0]); cur=[cur[i+1]-cur[i] for i in range(len(cur)-1)]
    D=1
    for x in nc: D=lcm(D,x.denominator)
    ints=[int(x*D) for x in nc]
    M=0
    for x in ints[1:]: M=gcd(M,abs(x))
    c=ints[0]%M if M else ints[0]
    e0=min(c, M-c) if M else abs(c)
    a=4**(1/k)
    if e0==0:
        print(f"k={k:3d} r={r} FAIL: congruence trivial (M={M}, c≡0)"); continue
    # |Delta| < e0/D  <=  |rho|(a^s+4)Y^s/(4Y^r) < e0/D  -> Y > Y0
    Y0=(abs(float(rho))*(a**s+4)*D/(4*e0))**(1/(r-s))
    n0=(Y0-k-1)/2; lower=k*k/3-k
    print(f"k={k:3d} r={r} D=2^{D.bit_length()-1} M={M} c={c} deg R={s} log10|rho|={log(abs(float(rho)),10):.1f} "
          f"n_threshold≈{n0:.3g}  lower bound k²/3-k={lower:.0f}  ratio={n0/lower:.3g}")
