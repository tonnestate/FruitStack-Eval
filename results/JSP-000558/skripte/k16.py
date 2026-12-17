from sympy import symbols, expand, prod, Rational, Poly
u,n=symbols('u n')
F=expand(prod([u-Rational(j*(j+1),2) for j in range(8)]))
Q=u**4-42*u**3+483*u**2-1562*u-732
R=expand(Q**2-F)
print("Q^2-F =",R)
print("claimed  =",expand(65280*u**3-1045568*u**2+3874368*u+535824))
t=2*n+17
print("P16(n)==2^8 F(u(n)):", expand(prod([n+i for i in range(1,17)])-2**8*F.subs(u,(t**2-1)/8))==0)
print("Q mod 8 over u=0..63:", sorted({int(Q.subs(u,k))%8 for k in range(64)}))
