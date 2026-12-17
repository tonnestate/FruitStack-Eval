# Finite range for k=16, N=4: no m with P16(m)=4*P16(n), n<=2000 (two-pointer, exact ints).
from math import prod
P=lambda x: prod(range(x+1,x+17))
m=0
for n in range(0,2001):
    T=4*P(n)
    while P(m)<T: m+=1
    assert P(m)!=T or m<n+16, (n,m)
print("k=16, N=4: no solution for n<=2000")
