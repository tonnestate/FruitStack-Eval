# A delayed sieve without logarithmic density

**JSP-000394 · Erdős problem 486 · Lean 4.34.1**

For each positive modulus q choose a set of forbidden residues. Apply its
restriction to integers m only once m exceeds q. Must the surviving integers
have logarithmic density?

**No.** One fixed system has arbitrarily late logarithmic averages of at least
0.99 followed by averages arbitrarily close to zero. The same system works
if the restriction starts at m = q. The construction allows multiple residues
per modulus. The single-residue question (Erdős 25) is outside its scope.

## What to check

| Declaration | Result |
| --- | --- |
| [Erdos486.erdos_486](JSP000394.lean) | The exact [Formal Conjectures statement](https://github.com/google-deepmind/formal-conjectures/blob/9ffa7bd5a460631db90ce965bf3121f3d66d31fb/FormalConjectures/ErdosProblems/486.lean#L55-L57) with strict activation |
| [Sieve.printed](JSP000394.lean) | The printed question with inclusive activation, infinitely many nonempty residue sets, and a real upper cutoff |
| [Sieve.counterexample](JSP000394.lean) | Failure of both limits for every survivor set between the two conventions |
| [Sieve.oscillation](JSP000394/Oscillation.lean) | For every bound i there are i < n < N with averages at n and N respectively at least 99/100 and at most 2/(n+1) |

The last row uses the sum of reciprocals from 1 through the integer cutoff
divided by its natural logarithm. Formal Conjectures distributes the division
over the sum. Lean's reciprocal of zero is zero. The lemma `density_iff`
checks these details, and `of_real_limit` bounds the missing endpoint for
the strict real cutoff.

## Proof

1. [Weights](JSP000394/Weights.lean) assigns a weight of 4/5 to the first
   floor(p/2) residues modulo each of k distinct primes p greater than 100,
   and 3/2 to the others. Multiply these weights to form F with period D,
   the product of the primes. At an endpoint m, choose a step congruent
   to zero at each cheap coordinate and one at each expensive coordinate.
   The former stay fixed and the latter run through every residue.
   Let G be the product of 4/5 and 29/25 respectively, bounding the mean
   forward weight. Both 1/F and G have period mean at most (99/100)^k.
   The factorization uses coprimality and finite permutations.
2. [Counting](JSP000394/Counting.lean) bounds prefix sums by a constant
   plus a linear term. These bounds add, pull back along progressions and
   yield the corresponding harmonic estimate by summation by parts.
3. [Block](JSP000394/Block.lean) chooses one common translation b by
   averaging the weighted costs G(m+b)/m. For each L < m ≤ N with L ≥ 4D,
   fit the required step q strictly between m/2 and m and forbid m modulo q.
   All active hits from that residue lie on the forward progression from m.
   At x the hit indicator is bounded by 1/F(x+b) plus F(x+b) summed once
   per hitting progression. This handles overlaps even when the moduli
   themselves share factors. The linear coefficient is at most
   (99/100)^k times (3 + 2 log N).
4. [Epoch](JSP000394/Epoch.lean) takes L = 2^((k+7)^2) and N = L^r.
   Bertrand's postulate controls D. For fixed r the coefficient tends
   to zero with k. At each stage choose a late recovery cutoff n for the
   old system. Append a block with L > 2n and r = n+1 while keeping the
   total coefficient below 1/100.
5. [Oscillation](JSP000394/Oscillation.lean) takes the union over stages.
   Later moduli exceed every earlier recovery cutoff. Every integer in
   each deletion interval remains excluded. These two facts prove the
   bounds for one infinite system.

## Reproduce

With elan installed, run the following in a fresh checkout. The
[toolchain](lean-toolchain), [Lake configuration](lakefile.toml) and
[manifest](lake-manifest.json) pin Lean and Mathlib v4.34.1.
Mathlib is at `d13f23b723b8a846827a245b89c10fc7d3f11612`.

```sh
lake exe cache get
lake build
lake env leanchecker --verbose
lake env leanchecker --fresh --verbose
probe=$(mktemp --suffix=.lean)
cat > "$probe" <<'LEAN'
import JSP000394
#print axioms Erdos486.erdos_486
#print axioms Sieve.printed
#print axioms Sieve.counterexample
#print axioms Sieve.oscillation
LEAN
lake env lean "$probe"
```

All four declarations use only `propext`, `Classical.choice`, and
`Quot.sound`. The fresh replay checks imported declarations too and can
take several minutes. Both replay modes use Lean's kernel.

## Sources and credit

- Paul Erdős posed the question in [1957, p. 48](https://users.renyi.hu/~p_erdos/1957-05.pdf#page=4)
  and [1961, problem I.26, p. 236](https://users.renyi.hu/~p_erdos/1961-22.pdf#page=16).
  See [Erdős 486](https://www.erdosproblems.com/486) and
  [JSP-000394](https://github.com/TheJustinSunPrize/awards/blob/f6ef7124a8569d2549c2614c6cf64e8da9b32d5e/problems/catalog-0301-0400.md#JSP-000394).
- The negative solution is credited to **Shouqiao Wang**,
  [A Proposed Solution to Erdős Problem 486, Theorem 1.1](https://github.com/ShouqiaoW/erdos/blob/1b1acc32a856fa94a598b5c1bb0ae29c8086714d/486/paper.pdf)
  (July 2026). Wang credits GPT-5.6 with finding the proposed solution.
  This proof follows the idea of delayed blocks separated by recovery gaps.
  It uses deterministic multiplicative weights to delete entire intervals.
- Earlier Lean work includes [Wang's companion project](https://github.com/ShouqiaoW/erdos/tree/b43def81f902a087cc0f27cd8a270986a84aa0f5/486/lean),
  the [plby entry](https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos486.lean#L20)
  and the [Konamiu adaptation](https://github.com/Konamiu/formal-conjectures/blob/c69df0584ca9767090f5a68c8f09f1ff3c93ab80/FormalConjectures/ErdosProblems/486.lean#L39).
  This project imports only Mathlib and its own files.
- OpenAI Codex developed the deterministic argument and wrote the Lean
  implementation and documentation for `lluiseriksson`. No priority is
  claimed for the solution, method or formalization. The original code
  is [MIT licensed](LICENSE). The copied statement and definition retain
  their [Apache 2.0 terms](LICENSES/Apache-2.0.txt) as detailed in [NOTICE](NOTICE).
