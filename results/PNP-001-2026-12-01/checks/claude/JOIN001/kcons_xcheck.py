import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import random
from kcons import refutes
src=open('tiles.py').read(); g={}; exec(src[:src.index('random.seed(5)')],g)
random.seed(11); n=agree=0
for _ in range(60):
    N=random.choice((8,10,12)); C=[tuple(random.sample(range(N),3)) for _ in range(round(0.8*N))]
    occ={}
    for c in C:
        for v in c: occ.setdefault(v,[]).append(c)
    def ok(h):
        d=dict(h)
        for v,_ in h:
            for c in occ.get(v,()):
                vals=[d[u] for u in c if u in d]
                if sum(vals)>=2 or (len(vals)==3 and sum(vals)!=1): return False
        return True
    for k in (2,3,4):
        n+=1; agree+= refutes(N,2,ok,k)==g['refutes'](N,C,k)
print('kcons vs tiles agreement',agree,'/',n)
