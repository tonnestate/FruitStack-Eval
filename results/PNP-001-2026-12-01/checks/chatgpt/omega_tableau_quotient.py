"""JOIN003: exact elimination of occurrence-copy chains in scaled_du.
The input is a fixed counter machine, not the universal diagonalizer.
"""
from itertools import product
import scaled_du as src

Original = src.Builder

class Capture(Original):
    instance = None
    def __init__(self):
        super().__init__()
        Capture.instance = self


def measure(k, bits, want):
    src.Builder = Capture
    try:
        expanded, nv, gates = src.encode(bits, 2**k, want)
    finally:
        src.Builder = Original
    raw = Capture.instance.rows
    m = len(raw)
    used = {v for row in raw for v in row}
    v = len(used)
    occ = {}
    for i, row in enumerate(raw):
        for j, x in enumerate(row):
            occ.setdefault(x, []).append(3*i+j)
    assert expanded[:m] == [tuple(range(3*i, 3*i+3)) for i in range(m)]
    expected = []
    n = 3*m
    for ids in occ.values():
        for a,b in zip(ids, ids[1:]):
            expected += [tuple(sorted((a,n,n+1))), tuple(sorted((b,n,n+1)))]
            n += 2
    assert expanded[m:] == expected and n == nv
    assert nv == 9*m-2*v and len(expanded) == 7*m-2*v
    # Verify the syntactic quotient by reconstructing the address map.
    # The copy auxiliaries must be projected out, not merely merged.
    owner = {i:x for x,ids in occ.items() for i in ids}
    projected = [tuple(owner[i] for i in row) for row in expanded[:m]]
    assert projected == raw
    rr, merges_raw, rounds_raw = src.ident(projected, Capture.instance.n)
    _, _, conflict = src.local_transfers(rr)
    assert not conflict or src.simulate(bits,2**k)[0] != want
    return nv,len(expanded),v,m,len({x for row in rr for x in row}),len(rr),int(conflict)


def main():
    assert {(x,y) for x,y,a,b in product((0,1),repeat=4)
            if x+a+b==y+a+b==1} == {(0,0),(1,1)}
    print('k,bits,want,expanded_vars,expanded_rows,raw_vars,raw_rows,closed_vars,closed_rows,unit_conflict')
    for k in range(2,8):
        for bits in [(0,)*k,(1,)*k]:
            for want in (0,1):
                out = measure(k,bits,want)
                print(','.join(map(str,(k,''.join(map(str,bits)),want,*out))),flush=True)

if __name__ == '__main__':
    main()
