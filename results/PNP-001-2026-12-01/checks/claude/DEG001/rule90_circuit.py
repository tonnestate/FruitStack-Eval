"""Rule 90 from one seed: full ANF degree in the address bits, yet a poly(b) circuit (Lucas).
Checks f(t,p) == [t+p-c even] and [m & ~t == 0], m=(t+p-c)/2, for t < W/2 (no wrap)."""
import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from anf_tableau import ca
w = 9; W = 1 << w; c = W // 2
tab = ca(90, w, w, 'single'); bad = 0
for t in range(W // 2):
    for p in range(W):
        s = t + p - c
        val = 1 if (0 <= s <= 2 * t and s % 2 == 0 and ((s // 2) & ~t) == 0) else 0
        bad += val != tab[t, p]
print('rule90 Lucas circuit mismatches (t<W/2, w=9):', bad); assert bad == 0
