# T269 — XOR-compensated defect representation: interpolation, Bonferroni hierarchy and Möbius compensation (2026-12-02)

Labels as in T183. Owner direction: return to recursive hyperedge composition, interpolation, XOR compensation and the Universal Blow-Up Theorem. The object of study is alternative computational representations of an NP-complete language.

Check (one-off, bounded): `checks/xor_defect_identity.py` (60 s, 512 MB, n ≤ 12, 300 instances).

## 1. The representation

Apply the occupancy quotient Q first: it removes variable twins exactly (Thm 3.1). (Corrected by T270 §1: the clique blow-up G[K_{2^t}] does not create variable twins.) Write:
- A := {x : Ax ≡ 1 (mod 2)} (V12 Thm 9.18; dim A = d);
- B_j := {x ∈ A : x_a = x_b = x_c = 1} for each 3-clause j = {a, b, c}.

Each B_j is affine, as the intersection of A with three coordinate equations.

**Theorem 269.1 (XOR-defect identity; PROVED, VERIFIED 300/300).** Sol(F) = A ∖ ⋃_j B_j.

*Proof.* On A every clause has odd weight. A clause has ≤ 3 variables, so its weight is 1 or 3. Exact-One fails iff the weight is 3, iff all three variables are 1, iff x ∈ B_j. Clauses of size ≤ 2 have no odd weight other than 1. ∎

Every intersection B_S := ⋂_{j∈S} B_j = A ∩ {x_{V(S)} = 1} is affine, and its size (0 or a power of 2) is computed by Gaussian elimination in poly(N).

## 2. Interpolation in XOR-compensated coordinates

**Proposition 269.2 (PROVED).** Combine MI-3 with 269.1:

F̃(½, …, ½) = #F/2ⁿ = (|A|/2ⁿ) · Pr_{x∼U(A)}[x ∉ ⋃_j B_j].

The XOR layer removes the factor 2^{n−d} exactly: every non-parity point is a non-solution. What remains is the defect probability under the uniform measure on A. That measure is a product measure in the d free coordinates z of a parametrisation x = x₀ + Gz.

## 3. The Bonferroni hierarchy: polynomial sound deciders of every fixed order

Let S_k := Σ_{|S|=k} |B_S|. Each S_k is computed with O(m^k) eliminations.

**Proposition 269.3 (PROVED, VERIFIED for k ≤ 2).** For every odd k and even k′:

|A| − S₁ + S₂ − … − S_k ≤ #F ≤ |A| − S₁ + S₂ − … + S_{k′}.

Hence the level-K decider runs in O(m^K · poly(N)) and is sound:
- it answers SAT if some lower bound of order ≤ K is ≥ 1;
- it answers UNSAT if some upper bound of order ≤ K is < 1;
- otherwise it answers UNDECIDED.

At K = m it is exact.

*Proof.* These are the Bonferroni inequalities for |⋃ B_j|, applied to #F = |A| − |⋃ B_j|. ∎

**Proposition 269.4 (derandomised witness; PROVED, VERIFIED on 119 instances).** If |A| − S₁ > 0, then a witness is found deterministically with n·O(m) eliminations.

*Proof.* Use the pessimistic estimator φ := |A_fix| − Σ_j |B_j ∩ A_fix|. Fixing x_v to 0 or 1 partitions both A_fix and every B_j ∩ A_fix, so φ(x_v = 0) + φ(x_v = 1) = φ. Hence some branch keeps φ > 0. At a full assignment, φ > 0 forces x ∈ A with no defect. ∎

The same estimator extends to every odd Bonferroni level, because each S_k splits additively under fixing.

**Sufficient condition (PROVED).** Σ_j 2^{−c_j} < 1 implies SAT with a polynomial witness. Here c_j is the codimension of B_j in A (≤ 3; c_j = 0 makes F UNSAT immediately, since B_j = A).

On dense instances (m ≫ 8) this fails. Nothing is claimed about which level K suffices.

## 4. Möbius compensation (algebraic cancellation)

Group the inclusion–exclusion terms by the pinned set U = V(S).

**Proposition 269.5 (PROVED).** Let 𝓛 be the family of unions of clause triples. Then

#F = Σ_{U∈𝓛} c_U · |A ∩ {x_U = 1}|, with c_U = Σ_{S : V(S)=U} (−1)^{|S|}.

c_U is a Möbius-type coefficient of the union-closed family 𝓛 and is in general **not** ±1: distinct clause sets with the same union cancel.

The exact compensation therefore has |{U : c_U ≠ 0}| terms, each polynomial. Whether this support is polynomial is a property of the instance's clause-union lattice. It is not bounded by m^k.

## 5. Recursive composition

- The pair (A; list of pinned triples) is closed under conjunction at linear size: intersect the affine spaces and concatenate the lists.
- It is **not** closed under ∃-projection in general: ∃y(A ∖ ⋃B) ≠ π(A) ∖ ⋃π(B).
- At the root no projection is needed. So the whole recursive tree collapses into one conjunction, and the decision becomes:

> **Affine Pin Cover (APC).** Given an affine A ⊆ GF(2)ⁿ (by equations) and triples T₁, …, T_m, decide whether A ⊆ ⋃_j {x : x_{T_j} = 111}.

APC is the (EVAL) of V15 Thm 9.41 for this representation class. By 269.1 it is equivalent to CSP({0x16}). Its polynomial sub-branches:
- Bonferroni level K (269.3);
- the estimator witness (269.4);
- the parity-inconsistent case (A = ∅);
- the extremal case Δ = 0 (always SAT, Thm 9.21).

## 6. Result

**New and proved:**
- the XOR-defect identity (269.1);
- XOR-compensated interpolation (269.2);
- a polynomial sound Bonferroni hierarchy of every fixed order (269.3);
- derandomised witnesses (269.4);
- Möbius compensation with its exact term support (269.5).

**Precise unresolved implication.** APC ∈ P, equivalently a uniform bound on either of:
- the Bonferroni level K(F) needed to separate #F from the opposite decision;
- the Möbius support |{U : c_U ≠ 0}| (or a compressed evaluation of Σ c_U |A ∩ {x_U = 1}|).

Neither bound is derived. **P = NP is NOT established. P ≠ NP is NOT established.**
