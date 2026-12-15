# Competition audit and mathematical proof reconstruction — 2026-12-15

All 1,072 index entries screened. All 293 solved entries without confirmed Lean record matched against titles of all 555 publicly open award PRs: 220 IDs matched, 73 did not. Title matches are risk signals only, not verified claims; repeated mentions can duplicate a PR in the CSV. Closed PRs, claim issues, independent formal libraries, precise source statements, private priority and individual award tiers have not been exhaustively audited. No full financial clearance.

## Revised priorities

1. JSP-000653 (Erdos 795): PR #2192 explicitly covers a finite N=48 counterexample to the secondary exact formula, NOT the main asymptotic theorem. Retain for main theorem audit. Published complete result by Rushil Raghavan, https://arxiv.org/abs/2501.02695v2 , Theorem 1.3. Main theorem not yet independently checked in Lean here.
2. JSP-000388: no open title match; catalog attributes quadratic obstruction and even-power constructions, but no standalone proof paper identified. Exact scope and independent prior proof audit required.
3. JSP-000643 (Erdos 783): no open title match; Tao's asymptotic solution requires sieve/Dickman dependencies. Not a simple finite CRT problem. https://erdosproblems.ai/wiki/problems/integer_sequences/E0783/claims/2026_02_20_tao
4. JSP-000208 (Erdos 235): no open title match; target is Hooley's exponential limiting distribution, not merely finite gap counting. https://thsis.org/problems/erdos-235
5. JSP-001019 (Erdos 1214): no open title match but external Lean file is reported; hold pending audit. https://erdosproblems.ai/wiki/problems/diophantine_problems/E1214
6. JSP-000725: no open title match; interval-host question and arbitrary-host question must not be conflated. https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/789.lean

## Downgrade previous shortlist

- JSP-000513: PR #1038 claims complete pinned counterexample formalization.
- JSP-000632: PR #5508 claims full asymptotic result; catalog wording mismatch noted.
- JSP-000266: PR #5070 discloses earlier complete formalizations.
- JSP-000399: PR #1466 claims the general eventual-uniqueness theorem; #4592 covers finite counterexample.
- JSP-000690: independent checked chromatic version reported 2026-11-26, https://lefttosolve.com/p/Erdos834.erdos_834.parts.ii
- JSP-000679: external formal proof annotation even though no open title match, https://thsis.org/problems/erdos-823

## JSP-000653: independent reconstruction of published lower-bound construction

This is a proof of a known mathematical result, not a novelty or award claim. Let g(N) be the largest size of a subset of [1,N] with injective subset products. Let pi count primes. Then

g(N) >= pi(N) + pi(sqrt(N)) + floor(pi(cuberoot(N))/3).

Proof. Start with all primes <=N and their squares <=N. For each disjoint triple p,q,r of primes <= N^(1/3), replace the six elements p,q,r,p^2,q^2,r^2 by seven elements p^2 q,p^2 r,p^2,qr,p^3,q^3,r^3. All seven are <=N. Distinct triples use disjoint prime supports. For a collision on a triple, the difference vector d in {-1,0,1}^7 satisfies:

2d1+2d2+2d3+3d5=0
d1+d4+3d6=0
d2+d4+3d7=0.

The last two equations imply d6=d7=0 and d1=d2=-d4, because each sum of two ternary coefficients has magnitude <=2. The first equation modulo 2 gives d5=0. Substituting gives d3=2d4, hence d3=d4=0 and all coefficients vanish. Thus each block has injective subset products. Remaining single-prime blocks are injective by binary digits 0,1,2,3 (or 0,1). Unique factorization combines the blocks. Each replacement adds one element, proving the bound.

For N=1000: pi(1000)=168, pi(31)=11, pi(10)=4, so g(1000)>=180, yielding 2^180 distinct products.

The main target g(N)=pi(N)+pi(sqrt N)+O(N^(5/12)) remains unformalized by us; upper bound requires the valuation-fiber estimate, graph construction, cycle removal and girth bound. No Lean executable available in the current runtime; no kernel verification claimed. No submission or proprietary research published.

Primary source: Raghavan, theorem 1.3 and 1.4, https://arxiv.org/html/2501.02695v2 . This proof reconstructs the known seven-element block by elementary integer equations.
