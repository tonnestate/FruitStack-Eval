"""Exact integral observation closure on the clocked T232 control model.
Run next to the original T232_clocked_diagonal_control.py (Python, sympy).
The original is imported without executing its enumeration.
"""
from pathlib import Path
import ast
from itertools import combinations
from sympy import Matrix, zeros
from sympy.matrices.normalforms import hermite_normal_form
from time import perf_counter

source = Path(__file__).with_name('T232_clocked_diagonal_control.py')
tree = ast.parse(source.read_text())
# Preserve original definitions, excluding the top-level test loop.
tree.body = [node for node in tree.body if not isinstance(node, ast.For)]
ns = {}
exec(compile(tree, str(source), 'exec'), ns)


def observations(S, a, k):
    masks = [sum(1 << i for i in J) for j in range(1, k+1)
             for J in combinations(range(a), j)]
    # The constant monomial cancels in every difference.
    return [tuple(int(ns['address'](s) & mask == mask) for mask in masks) for s in S]


def closure(phi, F, start):
    d = len(phi[0])
    base = phi[start]
    vectors = [tuple(x-y for x, y in zip(v, base)) for v in phi]
    H = zeros(d, 0)
    updates = 0
    rank_steps = 0
    while True:
        cols = [tuple(map(int, H[:, j])) for j in range(H.cols)]
        pivots = [max(i for i, x in enumerate(col) if x) for col in cols]
        assert pivots == sorted(set(pivots))
        def member(v):
            v = list(v)
            for col, p in reversed(list(zip(cols, pivots))):
                q, rem = divmod(v[p], col[p])
                if rem: return False
                if q:
                    v = [x-q*y for x,y in zip(v,col)]
            return not any(v)
        I = {i for i,v in enumerate(vectors) if member(v)}
        assert start in I
        w = next((F[i] for i in sorted(I) if F[i] not in I), None)
        if w is None:
            return I, updates, rank_steps
        H2 = hermite_normal_form(H.row_join(Matrix(vectors[w])))
        assert H2 != H
        rank_steps += H2.cols > H.cols
        H = H2
        updates += 1


def run():
    m = 4; a=m+4
    S=ns['states'](m); idx={s:i for i,s in enumerate(S)}
    B={i for i,s in enumerate(S) if s[1]==3}
    accepted=[]
    for c in range(1<<m):
        F=[idx[ns['trans'](m,c,s)] for s in S]
        start=idx[(0,0,c.bit_count()%2)]
        R=set(); i=start
        while i not in R:
            R.add(i); i=F[i]
        if S[i][1]==2:
            assert not (R&B)
            accepted.append((c,F,start,R))
    print('states',len(S),'B',len(B),'accepted',len(accepted))
    for k in (1,2,3):
        phi=observations(S,a,k)
        print('order',k,'dimension including constant',len(phi[0])+1,flush=True)
        for c,F,start,R in accepted:
            I,K,rank=closure(phi,F,start)
            assert R<=I and all(F[i] in I for i in I)
            print(f'{c:04b} reach={len(R)} I={len(I)} forbidden={len(I&B)} K={K} rank_steps={rank}',flush=True)
    # Explicit time/program-counter indexed cell relation, a set of allowed b.
    # Because t and pc identify the cells, each (t,pc,b) occurs exactly once.
    # This is an exact relational representation of the reachable configurations.
    print('exact indexed relation:')
    for c,F,start,R in accepted:
        rows={}
        for i in sorted(R):
            t,p,b=S[i]; rows.setdefault((t,p),set()).add(b)
        decoded={i for i,(t,p,b) in enumerate(S) if b in rows.get((t,p),set())}
        assert decoded==R and not(decoded&B) and all(F[i] in decoded for i in decoded)
        print(f'{c:04b}',len(rows),sum(map(len,rows.values())),sorted((t,p,sorted(bs)) for (t,p),bs in rows.items()))

if __name__=='__main__': run()
