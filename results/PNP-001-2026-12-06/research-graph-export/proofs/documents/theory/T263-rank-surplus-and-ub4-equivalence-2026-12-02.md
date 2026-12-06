# T263 — Rank surplus Δ = 2r − n, coverage of the V12 operators, and the status of UB-4 (V12 integration contract, 2026-12-02)

Labels as in T183. Base: V12 (`PNP-001_Evolutionary_Universal_Blow_Up_Hypergraph_v12_EN.md`, owner upload 2026-12-02), T261, T262.
Check: `checks/delta_surplus.py` (bounded: 120 s, 1 GB; exhaustive n₀ ≤ 7, m ≤ 5 = 384 167 families; 2000 random; cones h ≤ 5; 9 reductions).

## 0. Independent verification of the V12 results

| V12 result | Verdict | Evidence |
|---|---|---|
| Thm 1.1 (mask(E) = 0x16, CSP({0x16}) NP-complete) | PROVED. Bits at j = 1, 2, 4 give 2+4+16 = 22 = 0x16, and E = a⊕b⊕c⊕abc agrees on all 8 points. NP-hardness is Schaefer 1978 (established, not original). | by hand |
| Def 1.2 (τ_exist = 0) | Consistent as a **denotational accounting convention**. It carries no machine-time content, and V12 itself says so (l. 81, 97). | — |
| Thm 9.18 (r ≥ ⌈n/2⌉) | PROVED; identical to T261.1. | `rank_bound.py`, `delta_surplus.py` |
| Thm 9.21 (n = 2r ⇒ [I∣cycle incidence], extra rows only duplicates or triangle sums, always SAT) | PROVED. I re-derived every step: the equality chain (ER-1); a 2-set has cut ≥ 2 in a simple 2-regular graph; a 3-set with empty cut is a triangle component; the witness satisfies both the basis rows and the triangle rows as integer equations. | 1050 extremal families exhaustive (n₀ ≤ 7): all match the form and all are SAT |
| Thm 9.22 (cone: nullity 2(h+1), SAT ⇔ H bipartite, XOR decision) | PROVED. "G = cone(H) is 3-colourable ⇔ H bipartite" is folklore, not original; the rank/nullity computation of the encoding is V12's own. | all graphs with h ≤ 5 and ≤ 3 edges |
| Prop 11.6 (schedule) | PROVED as a correct, total algorithm. Polynomial on branches 1–3; step 4 is 2^{⌊n/2⌋}·poly. | — |
| Prop 11.7 (UB-4 on branches 1–3) | PROVED, with u_j = L(N) − j, Ψ = 0, L = C₁N³, Q = C₂N⁴. Its strength is exactly "these branches run in polynomial time"; see T263.6. | — |

Novelty (owner item 9): Theorems 9.18 and 9.21 are elementary double counting plus cut parity. Literature on GF(2) ranks of 3-sparse incidence matrices and on cycle-space characterisations has **NOT been REVIEWED**, so no originality claim is made yet.

## 1. Transformation laws of the rank surplus

Setting as in V12 Thm 9.18: after the occupancy quotient, A ∈ 𝔽₂^{m×n} has r = rank A and d = n − r. Define **Δ := 2r − n ≥ 0**.

Fix a basis R of r original rows and the restricted columns. Let:
- s = the number of weight-1 columns;
- a = Σ_{i∈R} (3 − |row_i|) (row-weight deficit);
- b = Σ_{non-singleton columns} (w_c − 2) (column excess);
- c = r − s (basis rows without a private unit column).

All three are ≥ 0.

**T263.1 (surplus decomposition; PROVED).** For every basis, 2Δ = a + b + c.

*Proof.* Count the nonzero entries of the restricted basis matrix twice:
- by rows, I = 3r − a;
- by columns, I = s + 2(n − s) + b = 2n − s + b.

Substituting s = r − c gives 3r − a = 2n − r + c + b, i.e. 4r − 2n = a + b + c. ∎

V12 (ER-1) is the case a = b = c = 0. VERIFIED on 384 167 + 2000 instances with random basis order.

**T263.2 (closed forms; PROVED).** Each identity follows directly from the definitions or from additivity:
- d = (n − Δ)/2.
- The fallback (RB-4) is therefore 2^{(n−Δ)/2}·poly(N).
- Δ ≡ n (mod 2).
- Additivity over disjoint unions: Δ(F ⊔ G) = Δ(F) + Δ(G) and d(F ⊔ G) = d(F) + d(G). Twins never cross components, and rank is additive.

**T263.3 (padding invariance; PROVED).** Let C_h be the V12 cycle family (Prop 9.20), for which Δ = 0. Then F ⊔ C_h has:
- the same Δ and the same satisfiability as F;
- n and d each larger by h.

Hence Δ/n and d/n can be pushed toward 0 and ½ respectively without changing the decision. Only absolute Δ is a structural invariant under padding; ratios are not.

**T263.4 (the extremal class is decision-trivial; PROVED from 9.21).** If n = 2r > 0, the answer is SAT. A uniform poly-time map Φ into the class Δ = 0 that preserves satisfiability therefore cannot exist for UNSAT inputs. The only UNSAT targets are the parity-inconsistent instance and the empty clause. Reducing "towards Δ = 0" is not a decision strategy. The classification of Δ = 0 does not propagate monotonically to Δ ≥ 1.

**T263.5 (where the reduction family lives; VERIFIED finite + PROVED bound).**
- On the 3-SAT reduction, d ≥ 0.276·n′ (Thm 4.3, PROVED), so Δ ≤ 0.448·n′.
- Measured: Δ/n ∈ [0.443, 0.446] and d/n ∈ [0.277, 0.278] for n₃ ≤ 30.
- So the NP-hard instances lie in the band where **Δ and d are both Θ(N)**.
- A matching linear *lower* bound on Δ for the whole family is NOT PROVED.

## 2. Coverage of the remaining region Δ ≥ 1 by the V12 operators

The V12 operators cover:
- Δ = 0 (Thm 9.21);
- parity-inconsistent instances;
- degree ≤ 2 parts (matching, Thm 3.2);
- twin classes (Prop 9.16);
- recognised cone encodings (Thm 9.22).

Everything else enters step 4 of Prop 11.6, at 2^{(n−Δ)/2}·poly. With T263.3 and T263.5: **the operators do NOT cover Δ ≥ 1.** The uncovered part contains the full reduction family at linear Δ and d. No operator in the list maps that band polynomially into a covered class (T261 §3, T262 §4, and here T263.4).

**Hypothesis H263 (OPEN; testable).** Positive 1-in-3-SAT is fixed-parameter tractable in Δ: T(F) ≤ 2^{O(Δ)}·poly(N).

*Heuristic.* By T263.1, at most 2Δ basis rows or columns are defective. All other basis rows have weight 3 with one private unit column, and their other columns have weight 2. That is the cycle/matching structure of 9.21, with O(Δ) defect points.

*Missing step.* A bound on how non-basis original rows (integer constraints not implied over 𝔽₂) attach to the defects, i.e. the generalisation of the |S| ≤ 3 cut argument of 9.21.

*Consequence if proved.* T ≤ min(2^{(n−Δ)/2}, 2^{cΔ})·poly ≤ 2^{c·n/(2c+1)}·poly. This is still exponential on the reduction family (Δ = Θ(N)) and fully consistent with ETH (T261.6). **H263 does not imply P = NP.**

**T263.7 (reduction of H263 to a degree lemma; PROVED).** Let N₃ be the number of occupancy variables of full degree ≥ 3, with duplicate clauses removed. Then

T(F) ≤ 2^{N₃}·poly(N).

*Proof.*
- Branch on the N₃ variables: setting one to 1 forces its clause partners to 0, and setting one to 0 deletes it.
- In every branch, every remaining variable has degree ≤ 2.
- Theorem 3.2 (matching) then decides the branch in polynomial time. ∎

**T263.8 (independent-row case; PROVED).** If all m distinct rows are linearly independent (m = r), then N₃ ≤ b ≤ 2Δ, so T ≤ 2^{2Δ}·poly(N). H263 therefore holds on this class.

*Proof.* The basis is all rows, so restricted columns equal full columns. Each column of weight ≥ 3 contributes ≥ 1 to b, and b ≤ 2Δ by T263.1. Then apply T263.7. ∎

Combined with (RB-4): T ≤ min(2^{(n−Δ)/2}, 2^{2Δ})·poly ≤ 2^{2n/5}·poly on this class.

**Lemma L263 (OPEN; VERIFIED finite).** In general N₃ ≤ c·Δ.
- Observed: N₃ ≤ 2Δ + 2 for Δ ≥ 1, and N₃ = 0 for Δ = 0.
- Data: exhaustive over n₀ ≤ 7, m ≤ 6 (`checks/h263_degree3.py`), and hill-climbing over n₀ ≤ 30 (`checks/h263_search.py`).
- L263 together with T263.7 gives H263.
- Missing step: bounding the extra degree that non-basis rows (m > r) add to columns of basis weight ≤ 2.
- iter30 (d6e42212, 845 s, 16 steps DONE) delivered no derivation and wrote 0 proofbook entries. These results were derived by Claude as fallback.

## 3. Algorithm, potential and local work inequality (contract items 4A–4C)

**T263.6 (UB-4 is equivalent to polynomial time; PROVED).** For a fixed total deterministic D, the following are equivalent:
- (i) T_D(N) ≤ poly(N);
- (ii) there exist polynomials p, B, Q, a counter u_j ∈ {0..p(N)} and a potential Ψ ≥ 0 satisfying (UB-4) on every run.

*Proof.*
- (ii)⇒(i) is V12 Thm 11.5 / (UB-5).
- (i)⇒(ii): count elementary steps, w_j = 1. Take u_j = p(N) − j with p(N) := T_D(N) ≤ poly, Ψ ≡ 0, B = 0 and Q = 1. Then w_j + 0 = 1 = Q·(u_j − u_{j+1}), and u_j ≥ 0 because j ≤ T_D(N). ∎

**Consequence.**
- Prop 11.7 (u_j = L(N) − j, Ψ = 0) is exactly this construction on branches 1–3. It is correct, and it is equivalent to "branches 1–3 are polynomial".
- Extending UB-4 to step 4 is **the same statement** as finding a polynomial algorithm for the inputs that reach step 4. The potential method is a certificate format, not a source of polynomiality.
- No choice of Ψ can make (4C) hold for step 4 as written whenever unsatisfiable, parity-consistent inputs with d = ω(log N) exist: step 4 then tests all 2^{(n−Δ)/2} candidates, so the step count, and hence p, is superpolynomial. Such inputs exist in the reduction family. All 30 sampled UNSAT images (n₃ ∈ {14,18,20,24}, ratio 4.26–4.5) are parity-consistent (VERIFIED finite, `checks/unsat_parity_consistency.py`).
  - Structural reason (PROVED): every clause gadget (¬p,a,b), (b,q,c), (c,d,¬r) has the private variables a and d. Every variable row (x_i, x̄_i, Z) shares Z, and (Z,Z,T) gives Z+T = 1. Hence Ax = 1 is always solvable: set x̄_i = 1 + x_i + Z, then choose b and c freely and solve for a and d.
  - So on these inputs step 4 costs 2^{d}·poly with d ≥ 0.276·n′.

**4A (schedule).** Prop 11.6 is the deterministic selection rule; it is PROVED correct and total. Its work is polynomial on Δ = 0, on parity-inconsistent inputs and on cones, and 2^{(n−Δ)/2}·poly otherwise. An operator for the band "Δ, d = ω(log N)" that is neither a cone nor matching-decomposable does not exist in V12, T261 or T262.

**4B (potential).** Ψ = 0, u_j = L(N) − j extends verbatim to every branch whose step count is proved polynomial, and to nothing else (T263.6).

**4C.** PROVED on branches 1–3. For step 4 it is equivalent to the open problem.

## 4. Result

- **P = NP is NOT established. P ≠ NP is NOT established.**
- **Exact unresolved inference.** A uniform transformation (operator or composition) that decides, in polynomial work, the inputs reaching step 4 of Prop 11.6. These are the instances with Δ ≥ 1, outside the cone and matching patterns, which the 3-SAT reduction populates with Δ, d = Θ(N). This is (U) of T261 restricted to the uncovered band.
- **Equivalent form.** The local inequality w_i + Ψ_{i+1} − Ψ_i ≤ Q(N)(u_i − u_{i+1}) for step 4, with polynomial p, B and Q.
- **Next finite derivation target.** H263 (FPT in Δ) via the non-basis row attachment lemma. It would sharpen the fallback but cannot by itself close P vs NP.
