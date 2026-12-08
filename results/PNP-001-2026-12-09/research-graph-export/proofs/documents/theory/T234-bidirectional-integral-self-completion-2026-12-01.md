# T234 — Bidirectional integral self-completion; leak lemma; two proof directions; moment-matching pairs (2026-12-01)

**Source.** Owner message of 2026-12-01 (owner proposed the name "T233 – Bidirectional Integral Self-Completion"; T233 was already used for the deformation filter, so this is T234).

**Worked by** Claude (Opus 5.5). Check: `checks/T234/leak.py` → `leak.out`. The owner's LFSR runs (n = 3..7) were not re-run; the leak lemma below proves their outcome.

## 1. Bidirectional closure (owner)

| Claim | Status |
|---|---|
| Backward closure B ← B ∪ Pre(B) from the forbidden set; I, B closed and I ∩ B = ∅ ⇒ UNSAT (reachability) | PROVED (¬B is an inductive invariant containing the start) |
| LFSR family (all nonzero states on one cycle, forbidden 0): forward lattice closure with local gate observations leaks to 0, n = 3..7 | Owner run; explained by the lemma below |
| **Leak lemma**: if every component of φ depends on a proper subset of the n bits, φ(0) = Σ_{x≠0}(−1)^{\|x\|+1}φ(x), coefficients summing to 1; so 0 lies in the ℤ-affine hull of φ(nonzero states) | PROVED (the alternating sum over the free bits vanishes); check n = 2..8, 0 deviations. Local fill-in profiles do not help either (same argument, profile indicators are such components) |
| F(0) = 0, B = {0} closed; ψ = OR of all bits as extra observation; exclusion achieved, same extension count | PROVED (ψ = indicator of ¬B) |
| C_decision ≤ O(min(C_V, C_R)) by interleaving two sound procedures | PROVED (dovetailing) |
| Polynomial configuration size of D_U is not implied by its definition | AGREED (multitape tableau rows are poly(n) only for the space used; D_U's clocks allow space up to its time) |

**Classification (PROVED).**
- The backward route produces a compact B closed under Pre; its complement is again a compact inductive invariant. Bidirectionality enlarges the invariant class (forward class ∪ complements of backward class), it does not leave the T225 framework. Prior art (from memory, NOT REVIEWED): backward reachability, interpolation-based model checking (McMillan 2003), IC3/PDR (Bradley 2011).
- The leak lemma is a clean per-class obstruction: observations of bounded locality cannot exclude a single state whose complement is entirely reachable. Global observations (here OR, degree n) are required; T224/T225: degree is no cost obstacle.
- For D_U: under P = NP both directions fail on infinitely many rejected inputs for subdiagonal size (T232 argument applies to the enlarged class). Unconditionally OPEN.

## 2. Two proof directions (owner)

| Claim | Status |
|---|---|
| H_Ω(z) = Σ_{x∈A} z^{h(x)}, H_Ω(0) = #SAT, non-negative integer coefficients | PROVED |
| Poly evaluation of H_Ω at M+1 points for all explicit instances ⇒ Positive 1-in-3 ∈ P ⇒ P = NP | PROVED (implication; premise open) |
| Under P = NP a reconstruction of H_{Ω_x}(0) = D_U(x) with 2^{o(n²)} total cost ⇒ contradiction with the hierarchy ⇒ P ≠ NP | PROVED (implication; premise = (B), OPEN). T233 filter: the cost bound must use P = NP essentially |
| H_± = ((1+z)^m ± (1−z)^m)/2: H_+ − H_− = (1−z)^m, all derivatives at z = 1 up to order m−1 agree, H_+(0) = 1, H_−(0) = 0 | PROVED; check m = 2..8 |

**Additions (from memory, NOT REVIEWED).** The pair is the one-dimensional form of the Linial–Nisan (1990) approximate inclusion–exclusion lower bound (also Kahn–Linial–Samorodnitsky 1996): from intersection sizes up to order k ≪ √M, |∪E_j| cannot be determined; Chebyshev polynomials give the matching upper bound — the same √(b/a) scaling as T228 §4. So T228's O(√M·N) degree is essentially optimal for abstract set systems. Whether positive 1-in-3 instances (affine E_j of codimension ≤ 2 in A) realise such moment-matching pairs is the open structural question the owner names.

## 3. Verdict

Bidirectional closure CONFIRMED; leak lemma PROVED (explains the T232 leak); both proof-direction skeletons are correct implications with open premises; the moment-matching counterexample is correct and matches Linial–Nisan. OPEN; neither P = NP nor P ≠ NP claimed.
