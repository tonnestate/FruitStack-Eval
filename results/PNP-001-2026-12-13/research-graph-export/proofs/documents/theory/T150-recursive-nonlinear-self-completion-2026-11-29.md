# T150 — Recursive nonlinear self-completion: decisive test (2026-11-29)

Status (corrected 2026-11-30: Lemma W wording in §4, PC degree in §6):
- **PROVED:** Lemma U (unsatisfiability of the family), Lemma W (width bound of the coupling), Lemma S (soundness).
- **CONFIRMED:** measurements (checks/T150a_counting_family.py, T150_nonlinear_self_completion.py, T150b_pc_degree4.py).
- **MINIMAL BREAK POINT:** the coupling rule cannot raise the degree; growth needs weakening.
- **No new proof class:** the mechanism is a Res(⊕) subsystem.
- Not FruitStack-verified. T127.B(b), (40a), (8) remain OPEN.

## 1. Decisive instance (provably unsat, no enumeration)
Family CNT_t(p):
- Clauses P_1..P_p and N_1..N_q, with q = p − t.
- z_k ∈ P_{3k−2}, P_{3k−1}, P_{3k} for k = 1..t.
- All other variables have degree 2 and lie in one P and one N clause (random slot matching).

**Lemma U (PROVED).** Σ_{C∈P} Σ_{v∈C} x_v − Σ_{D∈N} Σ_{v∈D} x_v = 3(z_1+…+z_t) holds as an integer identity, checked exactly per instance. 1-in-3 forces the left side to equal p − q = t. Hence 3 | t is necessary, and for t ∉ 3ℤ the instance is unsat.

On the F2 side, the sum of all rows gives Σz = t mod 2. For t even, no unit is forced.

T149 to a genuine fixpoint (last probe round with 0 successes, no cap):
- Small sizes (p ≤ 24, t = 1, 2, 4): all instances REFUTED (135 of 135).
- **FIXPOINT without refutation:**
  - CNT2_p36_s0: n = 104, d = 34, 28,056 probes, 25 successful, 22 s.
  - CNT2_p36_s1.
  - CNT4_p36_s0.
  - CNT2_p48_s0/s1.
  - CNT4_p48_s0/s1.
  - CNT2_p64, CNT4_p64.
- Controls BAL_p (satisfiable by Hall, since a regular bipartite multigraph has a perfect matching): all FIXPOINT, never refuted.

## 2. Mechanism (as instructed)
- Relation R = ∏_{g∈G} g = 0 with affine g, stored only as F(R) = span{1+g} (echelon basis). R is the indicator of A(R) = {F = 0}, and deg R mod Boolean = dim F exactly.
- Imports:
  - clause relations x_a x_b = 0;
  - all T149 memberships (F = L + ⟨1+f+v⟩);
  - all T148 zeros (F = W).
- Coupling: PQ = Q(aP) + P((1+a)Q), an ordinary polynomial identity.
  - Gauss elimination with provenance yields 1 = f1 + f2 (f_i ∈ F_i) without enumerating combinations.
  - Basis change: F_i = G_i ⊕ ⟨f_i⟩ with G_i ⊇ F1∩F2 (Zassenhaus intersection).
  - New relation F = G1 + G2.
- Subsumption only by proved implication (F′ ⊆ F).
- Given-clause saturation with no width cap, plus control runs with caps 3/4/5/6/8.

**Lemma S (PROVED, checked).** A(new) ⊆ A(R1) ∪ A(R2). Check: 441/441 random resolvents (d = 5 test spaces; rule test, not an instance enumeration).

## 3. Result on the decisive instances
| Instance | Relations | Derived | Pair tests | Max width | Time | Result |
|---|---|---|---|---|---|---|
| CNT2_p36_s0 | 300 | 28 (all width ≤ 2) | 42,778 | 2 | 0.37 s | SATURATED, no refutation |
| CNT4_p36_s0 | 171 | 0 | 13,530 | 3 (one imported T148 zero) | — | SATURATED, no refutation |

- CNT2_p48_s0: SATURATED, no refutation.
- Width caps change nothing.
- Controls BAL_p6/12/36: 0/3 refuted.

## 4. Why: Lemma W (PROVED; corrected 2026-11-30 at the owner's request)
Exact formula: **w_new = dim(F1+F2) − 2 = w1 + w2 − dim(F1∩F2) − 2**, so in particular w_new ≤ w1 + w2 − 2.

Proof: F1+F2 = G1+G2+⟨f1,1⟩, and f1, 1 are independent modulo G1+G2. Otherwise 1 ∈ G1+G2 + ⟨f1⟩ would give a decomposition of 1 that contradicts f1 ∉ G1 ⊇ F1∩F2.

**Correction.** The earlier wording "the coupling never exceeds the maximum input width" is **not true in general**. Lemma W allows:
- 2 and 2 → ≤ 2;
- 2 and 3 → ≤ 3;
- 3 and 3 → up to 4;
- 4 and 4 → up to 6.

Constructive condition: the resolvent is wider than both parents iff min(w1,w2) − dim(F1∩F2) ≥ 3. For example, two width-3 relations with F1∩F2 = 0 and 1 ∈ F1+F2 give width 4.

**Possible vs. reachable.**
- Reachable here: every imported relation has width ≤ 2, except isolated T148 zeros of dim 3. By induction, 2+2−2 = 2, so the closure of the width-2 axioms stays at width 2.
- A width-3 relation combined with a width-2 one gives at most 3.
- Width 4 would need two width-3 relations with trivial intersection and complementary forms. On CNT4_p36 the imported width-3 relations produced no resolvent at all.
- So the statement "no degree increase" holds **for these starting relations**, not for the rule as such.

## 5. Classification
- Relation ↔ linear clause ∨_{f∈F}(f = 1); coupling ↔ the resolution rule of Res(⊕) / Res(lin_F2).
- Literature from memory, not re-checked in this session: Raz–Tzameret 2008; Itsykson–Sokolov 2014.
- T147–T150 are therefore deterministic, subsumption-pruned strategies of Res(⊕) **without weakening**. No new proof class.
- Degree only grows through weakening: C ⊢ C ∨ (ℓ = b), i.e. a case split on a new form ℓ. T149 probes are a one-sided version of this. Choosing ℓ is exactly the proof-search problem of Res(⊕).
- Lower bounds for general DAG-like Res(⊕) are, as far as I know, open (tree-like and regular are known). Not re-checked in this session.

## 6. Degree bookkeeping (§8 of the order)
For CNT2_p36_s0:
1. Stored factorized relations: width ≤ 2 (3).
2. Degree mod Boolean = width.
3. Complete derivation: PC degree ≤ w1 + w2 − 1 ≤ 3 per coupling step. T149 imports ≤ 4.
4. Proof graph: 300 relations, each ≤ 3 basis vectors of 35 bits.
5. Cost: 42,778 pair tests, 0.37 s.

**Necessary degree (exact, analysis only; CORRECTED 2026-11-30):** degree-D PC over F2 in y (multilinear), computed by Macaulay closure over at most C(34,≤D) monomials (no assignments).
- D = 2: no refutation (closure dimension 291 of 596).
- **D = 3: refuted** (closure = the whole space, 6,580 monomials, 13.5 s).
- D = 4: refuted (52,956 monomials, 2,603 s).

The earlier entry "D ≤ 3: no refutation" was **wrong**. The tool multiplied unreduced vectors and therefore under-approximated the closure. It is fixed in checks/T150b_pc_degree4.py and in pc_degree of T150. The PC entries for CNT4_p36 and CNT2_p48 in T150_nonlinear_self_completion_results.json come from the faulty version and are invalid.

**Consequence:** the T149/T150 fixpoint on CNT2_p36 is **not** a degree barrier. A degree-3 PC refutation exists, and T149 (permanent degree ≤ 3, probes ≤ 4) simply does not find it. That is incompleteness of the strategy within its own degree, i.e. an unused low-degree derivation (§10 of the T150 order: "bislang ungenutzte niedriggradige Herleitung").

## 7. Minimal break point and next step
The only degree-raising operation is weakening/splitting on a new form ℓ. A sound and complete demand-driven choice of ℓ (from relations and centers, without enumeration) is the open point.

Candidate: nested temporary centers S = L̂ + ⟨a_1,…,a_k⟩.
- Result: a width-(k+1) relation.
- The coupling (Lemma W) then lowers it again.
- This is DAG-like Res(⊕) with splits.

No asymptotic claim.

## 8. Degree 4 (T150b)
CNT2_p36_s0: refuted at D = 4 as well (closure = the whole space). Minimal PC degree is exactly 3.
