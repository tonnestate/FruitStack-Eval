"""ANF degree / support of the address function f(t,p) = cell value of a tableau.
Scope: canonical trace data of concrete local systems (CA rules, counter), NOT D_U, NOT an arbitrary certificate C."""
import numpy as np, sys

def mobius(v):  # F2 Moebius transform: values -> ANF coefficients, in place
    v = v.copy(); n = v.size.bit_length() - 1; h = 1
    while h < v.size:
        v = v.reshape(-1, 2*h); v[:, h:] ^= v[:, :h]; v = v.reshape(-1); h *= 2
    return v

def ca(rule, tau, w, seed):
    T, W = 1 << tau, 1 << w
    row = np.zeros(W, np.uint8)
    if seed == 'single': row[W//2] = 1
    else: row = np.random.default_rng(1).integers(0, 2, W, dtype=np.uint8)
    tab = np.zeros((T, W), np.uint8); tab[0] = row
    tbl = np.array([(rule >> i) & 1 for i in range(8)], np.uint8)
    for t in range(1, T):
        r = tab[t-1]; idx = (np.roll(r, 1).astype(int) << 2) | (r.astype(int) << 1) | np.roll(r, -1)
        tab[t] = tbl[idx]
    return tab

def counter(tau, w):
    T, W = 1 << tau, 1 << w
    return np.array([[(t >> p) & 1 for p in range(W)] for t in range(T)], np.uint8)

def stats(tab):
    v = tab.reshape(-1)               # address = (t bits high, p bits low)
    c = mobius(v); b = v.size.bit_length() - 1
    idx = np.nonzero(c)[0]
    deg = max((bin(i).count('1') for i in idx), default=-1)
    return b, deg, idx.size

def check():  # self-test: Moebius is an involution and recovers a known ANF
    x = np.random.default_rng(0).integers(0, 2, 1 << 10, dtype=np.uint8)
    assert (mobius(mobius(x)) == x).all()
    v = np.array([((i & 3) == 3) for i in range(16)], np.uint8)  # x0*x1
    c = mobius(v); assert list(np.nonzero(c)[0]) == [3]

if __name__ == '__main__':
    check()
    print('system tau w | b deg deg/b support support/2^b')
    for name, f in [('rule110-single', lambda t, w: ca(110, t, w, 'single')),
                    ('rule110-random', lambda t, w: ca(110, t, w, 'random')),
                    ('rule30-single', lambda t, w: ca(30, t, w, 'single')),
                    ('rule90-single', lambda t, w: ca(90, t, w, 'single')),
                    ('counter', counter)]:
        for tau, w in [(4, 4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9)]:
            if name == 'counter' and w > 6: continue
            b, d, s = stats(f(tau, w))
            print(f'{name} {tau} {w} | {b} {d} {d/b:.2f} {s} {s/2**b:.3f}', flush=True)
