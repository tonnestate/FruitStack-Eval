"""JOIN002: exhaustive check of owner's diamond-equality quotient (omega_inherited_quotient.quotient):
3-colourable(G) <=> quotient defined and 3-colourable, all labelled graphs on 5 and 6 vertices;
plus: on triangle-free graphs the rule never fires; Moser spindle (core7) contracts to a loop."""
import sys,os,itertools; D=os.path.join(os.path.dirname(os.path.abspath(__file__)),'owner'); sys.path.insert(0,D)
from omega_inherited_quotient import quotient
from PNP_kachel_konsistenz import colorable
for n in (5,6):
    pairs=list(itertools.combinations(range(n),2)); tot=bad=fired=0
    for mask in range(1<<len(pairs)):
        E=[p for i,p in enumerate(pairs) if mask>>i&1]; Q,steps=quotient(n,E)
        lhs=colorable(n,E); rhs=Q is not None and colorable(*Q)
        tot+=1; bad+=lhs!=rhs; fired+=bool(steps)
        if steps:
            tri=any(set(a) & set(b) and len(set(a)|set(b))==3 and tuple(sorted(set(a)^set(b))) in E for a in E for b in E if a<b)
            assert tri
    print('n',n,'graphs',tot,'rule fired',fired,'mismatches',bad,flush=True)
core=[(0,2),(0,4),(0,6),(1,2),(1,3),(1,7),(2,3),(3,7),(4,6),(4,7),(6,7)]
Q,steps=quotient(8,core); print('Moser spindle core7: quotient',Q,'steps',steps)
