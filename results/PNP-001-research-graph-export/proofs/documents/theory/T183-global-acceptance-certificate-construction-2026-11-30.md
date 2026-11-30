# T183 - Global acceptance certificate: explicit representative, complete syzygies, the residual theorem, and the exact failure point (2026-11-30)

Authors: owner (explicit representative λ*, complete syzygy generators with constructive proof; owner message 2026-11-30) and Claude (Opus 5.5): verification, the T175 sign correction, Thm 183.3 (residual theorem), Cor 183.4–183.6, and the exact finite-instance extraction. NOT independently reviewed (an independent audit has been requested; see §7). P != NP is NOT claimed.
Order: owner research directive "Global Acceptance Certificate Construction" (2026-11-30), tasks A–E.
Base: T163 Cor 163.3(v), T174, T175, T177, T180–T182.

## 0. Correction to T175 and T182 (sign)
- From F_g − F_{g−1} = (c_g−h_g)L_g, telescoping gives o − D = Σ(c_g−h_g)L_g. For D = 1 this is 1 − o = Σ_g (h_g−c_g)L_g.
- So the canonical point of Z(x) = {λ : 1 − o = Σ (h_g−c_g)λ_g} is **λ^(0) = +L**, and Z(x) = L + Syz.
- T175 Prop 175.4(b) and T182 wrote "−L + Syz". That sign is CORRECTED here; nothing else depends on it.
- The finite extraction (§5) uses +L and confirms the identity on every instance.

## 1. Task A: explicit representative and complete syzygies (owner; PROVED; checked)
- **Notation.** r_g = h_g − c_g and P_g = ∏_{i≤g}(1 − r_i²). Over F_3, P_g ∈ {0,1} is the indicator that the first g gates are error-free.
- **Explicit representative (owner).** λ*_g = (1−o)·r_g·P_{g−1}.
  - From P_{g−1} − P_g = r_g²P_{g−1} we get 1 − P_G = Σ_g r_g²P_{g−1}.
  - Hence 1 − o − Σ r_gλ*_g = (1−o)P_G.
  - Pointwise, at most one λ*_g(c) is nonzero: the first deviating gate.
- **Complete generators (owner).** Syz(r) = ⟨K_ij = r_ie_j − r_je_i, A_i = (1−r_i²)e_i⟩_R.
  - Constructive proof: with q_i = r_iP_{i−1}, every syzygy satisfies s = Σ_{i,j} q_is_jK_ij + Σ_i P_Gs_iA_i.
  - This uses (1−P_G)s from the Koszul part, and P_G(1−r_i²) = P_G because the values lie in {0,1}.
- **Independent pointwise proof (Claude).** R is the ring of all functions F_3^G → F_3, so modules are pointwise families.
  - At c ≠ c*, r(c) ≠ 0 and the Koszul vectors span r(c)^⊥.
  - At c = c*, r = 0 and the A_i span F_3^G.
  - Checked at every point of every instance in §5 (`syz_complete: True`).
- **General solution (owner).** Z(x) = (1−o)q + Σθ_ij K_ij + Σμ_i A_i, with θ, μ ∈ R, for accepted x.

## 2. Theorem 183.3 (residual theorem; PROVED; checked)
- Statement: for **every** input x, accepted or rejected, and every λ ∈ λ* + Syz(r),
  - 1 − o − Σ_g r_gλ_g = (1 − D(x))·δ_{c*}, where δ_{c*} is the indicator of the honest trace.
- Proof: syzygies do not change Σ r_gλ_g, and (1−o)P_G = (1 − o(c*))·[c = c*].
- Consequences:
  - The coset λ* + Syz is defined **uniformly for all x**: the same closed formula, the same generators.
  - For every x the residual vanishes off c*; its only possibly nonzero value is 1 − D(x) at c*. (r, o, c* and the coset depend on x.)
  - Remark (audit): the value at c* is 1 − D for *every* λ ∈ R^G, since r(c*) = 0. The only real content of the theorem is that λ* + Syz has zero residual off c*.
  - Check: `owner_residual_is_delta_cstar: True` on all 33 instances, both accepted and rejected.

## 3. Corollaries: the exact failure point (PROVED)
- **183.4 (syzygy compression is powerless for verification).** (Elementary: no λ at all changes the value at c*, because r(c*) = 0.)
  - Every transformation in Syz leaves the residual unchanged. So no choice of θ, μ, and no compression of the multipliers, changes *what must be verified*: the single value 1 − o(c*) = 1 − D(x).
  - Compressing λ shortens the *description* of the certificate, not the verification task.
  - This is the exact mathematical point where tasks A/B stop: algebraically the certificate is computed (closed formula, uniform in x, maximally sparse pointwise), but it carries no information about acceptance beyond its validity at c*.
- **183.5 (what a verifier must do).**
  - By 183.4 and T175 Lemma 175.2, a deterministic verifier of "λ ∈ Z(x)" must either
    - (i) access c*, or statements true at c*, on the support where the residual lives (LFC / trace / ranked statements, T174, T177); or
    - (ii) restrict λ to a class whose local checks *propagate* to c*.
  - The only propagating classes known here are invariant-induced certificates (T182: the induction carries truth from z_0 to c*), including the witnessed, coordinate and affine ones (T180, T181).
  - Bounded-degree classes propagate algebraically, since a nonzero function of degree ≤ d is nonzero at a point of support ≤ d. But one point check sums r_g(c)λ_g(c) over all G = 2^{O(n³)} gates, and support-≤d points are taken relative to coordinates, not to c*. Their per-point cost is not bounded by τ1.
  - (i)/(ii) is a framing of T175 Lemma 175.2, not a proved dichotomy. We reformulate OBL-Ω as the existence of a compact propagating representative; this holds by definition. Within known classes this is a compact inductive invariant for D_U (T182 182.4).
  - The owner's λ* is the trace extreme (P_{g−1} is the indicator "c agrees with the honest computation up to g"). It is the T182 certificate of the trace invariant, up to Syz.
- **183.6 (barriers any closing proof must pass).**
  - OBL-Ω ⇒ P ≠ NP by a relativizing argument (padding plus the time hierarchy).
  - (a) **Non-relativizing.** Relative to TQBF the conclusion of T163 Thm 163.2 is false (T163 Cor 163.3(v)). So compact certificates in any format whose verifier and soundness relativize (oracle gates as local transitions) do not exist for D_U^{TQBF}.
  - (b) **Non-algebrizing (heuristic barrier).** If the implication OBL-Ω ⇒ P ≠ NP holds relative to every Aaronson–Wigderson oracle pair (A, Ã), then by AW (2009) OBL-Ω has no algebrizing proof. Algebrization is asymmetric and not known to be closed under composition, so this is not a theorem as stated. In particular a proof cannot rest only on arithmetization of the gates in the IP = PSPACE style.
  - Hence the existence proof of a compact invariant must use a property of D_U's concrete, non-oracle gate structure that fails for algebraic oracles. Lemma 181.1 (forcing, tying, cancellation) is such a structural property for *affine* invariants. Whether it suffices is open.

## 4. Tasks C and E: status of the three required properties
- **Soundness: PROVED.** For any invariant-induced certificate the verifier R checks χ_0(x) = 1, inductiveness, and χ_T ⇒ o (T177, T182). For witnessed invariants it checks the witnesses (T180 §5). This holds for D_U and all x.
- **Completeness without bound: PROVED.** The trace invariant gives |u| ≈ τ3·s.
- **Completeness with |u|, |j|, |v|, T_R ≤ 2^{Cn}: OPEN.**
  - This is exactly the existence of a compact inductive invariant for D_U (183.5), and it must be non-relativizing and non-algebrizing (183.6).
  - Space: the affine/witnessed constructions need |z| ≤ 2^{O(n)}. This holds for a diagonaliser *chosen* to be space-efficient. For the concrete D_U of T171 it is not proved (T180 §2 correction (a)).
- OBL-Ω is NOT closed.

## 5. Task D: exact finite extraction (checked)
- Script `T183/certificate_extraction.py`, output `T183/certificate_extraction.out`.
- Method: exact F_3 Gaussian elimination, with no randomised identity testing.
- Instances: 30 random circuits (3–5 gates, AND/NOT, operands mostly gate wires so that AND gates are quadratic in c) and an AND/NOT chain family.
- Per instance the script computes:
  - the canonical +L and its degree and terms;
  - the minimum Nullstellensatz degree over all λ ∈ Z(x);
  - the minimum gate support, by an exact hitting set over points;
  - pointwise syzygy completeness;
  - the owner's λ* (identity residual, pointwise support, degree).
- Results (33 instances: 12 accepted, 21 rejected):
  - Rejected inputs: Z(x) is empty at every degree in all 21 cases; **no rejected input received a certificate**.
  - The residual of λ* is exactly (1−D)δ_{c*} in all 33 cases.
  - Syzygy generators are complete at every point in all cases.
  - Degrees on accepted instances:
    - canonical L: max degree 0–2;
    - minimum NS degree: 0–2 (once strictly below canonical: rand22, 1 < 2);
    - owner's λ*: degree 2G, the maximum, because P_{G−1} is the full trace indicator.
  - Pointwise support of λ* is 1 everywhere (owner §4 confirmed). The global support of λ* is all gates, while the minimum global support is 2–4.
- Reading: λ* is the sparsest certificate pointwise but has the highest degree and is a full trace indicator. The canonical and minimum-degree representatives are algebraically much smaller on these instances. Per 183.4 this does not change the verification task. Finite evidence; no asymptotic claim.

## 6. Final status
- Owner identities (λ*, complete syzygies, general solution): PROVED (checked).
- T175/T182 sign: CORRECTED (Z = L + Syz).
- Thm 183.3, Cor 183.4: PROVED (elementary). Cor 183.5: reformulation. Cor 183.6(a): PROVED, conditional on T163 Cor 163.3(v). Cor 183.6(b): heuristic barrier (conditional, see §3).
- Constructed certificate Ω_x = (u, λ*, R):
  - soundness PROVED;
  - completeness PROVED without the bound;
  - resource bound OPEN.
- Exact failure point: the residual (1−D)δ_{c*} is invariant under all syzygy transformations. Verification therefore needs a compact propagating (invariant-induced) representative, and its existence for D_U must be shown by a non-relativizing, non-algebrizing argument.
- OBL-Ω: OPEN. P != NP is NOT claimed.

## 7. Independent review
- Read-only independent audit (Claude subagent, 2026-11-30):
  - CONFIRMED: §0 sign; λ* identity and pointwise support 1 (also minimal pointwise support); Syz generators (constructive and pointwise); P_G = δ_{c*}; Thm 183.3; 183.6(a); script residual and completeness checks.
  - OVERCLAIMS corrected above: §2 wording; 183.5 as reformulation; 183.6(b) as a heuristic, conditional barrier.
  - Audit remarks: Thm 183.3 / 183.4 are elementary; the finite checks (≤ 5 gates) are a sanity check, not evidence at scale; natural proofs not discussed.
  - Same model family: not an independent verification in the INDEPENDENTLY VERIFIED sense.

COMBINATIONS: owner λ* + telescoping of P_g -> RESULT (explicit representative, pointwise support 1); owner Koszul+field generators -> RESULT (complete Syz, constructive and pointwise proofs); λ*+Syz uniform in x -> RESULT (Thm 183.3 residual = (1−D)δ_{c*}); residual invariance -> RESULT (Cor 183.4 syzygy compression cannot reduce verification); T175-Lemma175.2 + T182 -> RESULT (Cor 183.5 propagating representative = compact invariant); T163-Cor163.3(v) + Aaronson–Wigderson -> RESULT (Cor 183.6 non-relativizing; non-algebrizing heuristic); finite extraction -> RESULT (33 instances, 0 rejected certificates; degrees canonical/min-NS ≤2, λ* = 2G); compact invariant for D_U -> OPEN (OBL-Ω)

## Correction 2026-11-30 (owner review): Cor 183.4 and 183.5 weakened
- Cor 183.4 as titled ("syzygy compression is powerless for verification") is WITHDRAWN. What is proved is only this:
  - every syzygy transformation leaves the residual unchanged, so the *truth value* certified (1 − D(x) at c*) does not depend on the representative;
  - it does **not** follow that all representatives in λ* + Syz have the same verification cost. Algebraically equal functions can have very different description and verification complexity.
- Cor 183.5 is a description of the known routes, not an exclusion. T182 invariant-induced representatives are the *known* compactly checkable ones. That *only* such representatives can be compactly verifiable is NOT proved.
- So the parametrised space λ = λ* + Σθ_ij K_ij + Σμ_i A_i remains the object of attack.
- Remaining statement (OBL-Ω in certificate form, OPEN):
  ∀x ∈ D_U ∃λ ∈ Z(x) ∃u : CertCost(u, λ) ≤ 2^{Cn},
  where CertCost covers the global description length, the local witness lengths and the deterministic local check time in the existing ∃u∀j∃v format.
- Cor 183.6(b) (algebrization) stays a conditional heuristic. Its exact premises (the implication must hold relative to every AW oracle pair) are NOT checked.

## 8. Owner brute-force archive: reproduction, 4-gate extension, sensitivity lemma (2026-11-30)
- **Archive.** The owner's `pnp183_bruteforce_bundle.zip` (4 scripts and 3 results) is stored unchanged in `T183/owner_bruteforce/`.
  - Re-running `pnp183_sweep.py` gives a byte-identical result (`sweep_rerun.json`).
- **Independent re-implementation.** `T183/independent_sweep.py` (Claude) shares no code with the owner's scripts.
  - Circuit family: gate = product of two inputs from {0, 1, c_i, 1−c_i}; the output is the last gate.
  - Computed per accepted circuit:
    - minimum multiplier degree d* (exact F_3 elimination);
    - exact minimum monomial count at d*, by meet-in-the-middle, exact up to 2·CAP;
    - canonical T175 multipliers;
    - output-sensitive gates;
    - exact minimum gate support.
- **G = 3** (`independent_sweep_G3.json`): reproduces the owner exactly.
  - 630 circuits: 450 rejected, 180 accepted.
  - Histogram (degree, terms) identical to the owner's.
  - 17 representatives have fewer terms than canonical; 0 have lower degree.
- **G = 4, exhaustive** (`independent_sweep_G4_cap2.json`): 22,680 circuits, 16,380 rejected, 6,300 accepted.
  - Minimum degree: 0 for 2,013 circuits, 1 for 3,681, 2 for 606.
  - 504 have lower minimum degree than canonical.
  - Minimum term count exact up to 4 terms; 1,458 need more than 4 terms (open at CAP = 2).
- **Lemma 183.7 (sensitivity lower bound; PROVED).**
  - Definition: gate g is *sensitive* for accepted x if some v ≠ c*_g, with later gates recomputed honestly, gives output ≠ 1.
  - Statement: every λ ∈ Z(x) has λ_g ≢ 0 for every sensitive g. Hence |supp λ| ≥ s(x), the number of sensitive gates, and the monomial count is ≥ s(x).
  - Proof: at the point c′ = (c*_{<g}, v, honest continuation), only r_g(c′) ≠ 0. So 1 − o(c′) = r_g(c′)λ_g(c′) ≠ 0.
  - Checks:
    - G=3: min support = s(x) on all 180 owner circuits and on 1,980 further circuits (`sensitivity_lower_bound.py`).
    - G=4: no violation in 6,300 accepted circuits. Min support = s(x) in 6,258; min support > s(x) in 42.
  - The 42 cases are redundancy: two gates that are individually insensitive but jointly sensitive. So equality is not general.
- **Consequence for OBL-Ω (conditional; not a new obligation).**
  - If D_U has s(x) > 2^{Cn} sensitive gates for some accepted x, no explicitly listed representative (monomials, nonzero multipliers) has CertCost ≤ 2^{Cn}.
  - In that case u must describe λ implicitly, by a uniform rule g ↦ λ_g, whose validity is checked per gate in the ∀j block.
  - Whether s(x) is that large for D_U: NOT determined.
- Finite data are evidence only. OBL-Ω remains OPEN.

## 9. Owner route via blow-up / positive 1-in-3 coding (owner message 2026-11-30): assessment
- **Correct steps:**
  - The edge auxiliary variables can be eliminated.
  - The selector χ(z) = (z−2)² leaves exactly 3 vertex states, so q_v ∈ F_3.
  - The edge condition becomes (q_u − q_v)² = 1.
  - V_G = ∏_E (q_u − q_v)²; V_G = 1 ⇔ q is a proper 3-colouring.
  - Trivially, compact C_u ⇒ T_R ≤ T_E + 2T_C + O(1) ⇒ D_U ∈ Σ_2TIME(2^{O(n)}).
- **Lemma 183.8 (the DP condition of owner §5 is unsatisfiable for D_U; PROVED, given D_U ∉ DTIME(2^{O(n)})).**
  - Suppose G_x, a tree decomposition with w_B = O(n), and N_B ≤ 2^{O(n)} were computable in 2^{O(n)}.
  - Then dynamic programming decides D_U deterministically in 2^{O(n)}, which contradicts the construction.
  - Independently: N_B(w+1) ≥ |V(G_x)|. A computation-derived G_x of a 2^{n²}-time computation has |V| ≥ 2^{n²}, so N_B ≤ 2^{O(n)} together with w = O(n) is impossible anyway.
- **Lemma 183.9 (compact colouring = compact trace; PROVED for standard wire-gadget reductions).**
  - Let G_x come from D_U's computation by a reduction in which each wire has a vertex whose colour, relative to the palette triangle, is the wire value.
  - Because the computation is deterministic, every proper colouring restricted to wire vertices is the honest trace c*.
  - So C_u with |u|, T_C ≤ 2^{Cn} is a 2^{O(n)}-size circuit for the trace.
  - This is the full-trace (TT) route. By T171 Thm 171.1 it implies E ⊆ SIZE(2^{O(√N)}) almost everywhere (sweep diagonaliser), which conflicts with i.o. circuit hardness of E.
  - The mandate excludes TT. The route is therefore not a new path to OBL-Ω. It is the trace extreme of §3; compare λ* = trace indicator.
- **Contrast.** OBL-Ω asks for certificates of *acceptance* (T171 Thm 171.2: equivalent to DTIME(2^{n²}·n) ⊆ Σ_kE, OPEN, no conflict with known conjectures), not of the trace. Any compact acceptance certificate must therefore avoid determining c* locally.
  - Connection to Lemma 183.7: the multipliers must be nonzero on all sensitive gates, but need not encode c*.
- OBL-Ω remains OPEN.

## 10. Owner: minimum support = transversal number; explicit-support verifier (owner message 2026-11-30): check and refutation for D_U
- **Owner Thm (min support = τ(H_x); PROVED, checked).** Define H_x = ([G], {E(c) : o(c) ≠ 1}), where E(c) = {g : r_g(c) ≠ 0}. Then
  min_{λ∈Z(x)} |supp λ| = τ(H_x).
  - Necessity: as in Lemma 183.7.
  - Sufficiency: the owner's λ^S, the prefix telescoping restricted to a transversal S.
  - Lemma 183.7 is the singleton-edge case. The 42 G=4 cases are non-singleton edges.
  - Same object as T180's transversal.
  - `independent_sweep.py` computes exactly this hitting set, so the G=3/4 data agree by construction.
- **Owner explicit-support verifier (CORRECT as an implication).**
  - u lists S. j assigns the ≤ 3k+1 variables of S's equations and of o. R checks [∧_{g∈S} r_g = 0 ⇒ o = 1].
  - This is sound because the equations of S depend only on those variables. It is equivalent to S being a transversal, i.e. S *forces* o = 1 from x.
  - CertCost ≤ poly(n, k), so τ(H_x) ≤ 2^{O(n)} ⇒ CertCost ≤ 2^{O(n)} (Σ_2 format).
- **Lemma 183.10 (the condition τ(H_x) ≤ 2^{O(n)} FAILS for D_U infinitely often; PROVED under the standard tableau encoding).**
  - Assumption: D_U(x) = 1 − M_x(x), with M_x simulated for t(n) ≥ 2^{n²} steps. The circuit has one wire per simulated tape cell per step (standard tableau), and every machine M occurs as M_x for infinitely many lengths n.
  - Take M = a parity machine. It runs ≈ 2^{n²}/poly(n) steps, XOR-ing a self-generated bit stream into an accumulator cell, and rejects iff the final parity is 0, with the stream chosen so that the parity is 0. Then D_U(x) = 1.
  - Changing the accumulator wire at any step t and continuing honestly flips the final parity, so D_U's output becomes 0 ≠ 1. Every accumulator wire is therefore sensitive.
  - Hence s(x) ≥ 2^{n²}/poly(n), and by Lemma 183.7, τ(H_x) ≥ s(x) ≥ 2^{Ω(n²)} for infinitely many n.
  - Consequence: no explicitly listed support (owner verifier) and no representative with explicitly listed nonzero multipliers gives CertCost ≤ 2^{Cn} for all accepted x. This is **REFUTED** for D_U.
  - Not excluded: implicit, uniformly described representatives. They must
    - (a) be nonzero on ≥ 2^{Ω(n²)} gates (Lemma 183.7),
    - (b) not determine c* locally (Lemma 183.9), and
    - (c) be verified without the ∀ block assigning all variables of a forcing set: |j| ≤ 2^{Cn} < 3τ + 1.
- Owner remark (blow-up structural optimality ≠ small semantic support): agreed. Lemma 183.10 shows the semantic support is large for D_U.
- OBL-Ω: OPEN. P != NP: NOT claimed. Not independently reviewed.

## 11. Owner: chain with exponential support but poly(n) local verification; potentials Q_g (owner message 2026-11-30)
- **Owner chain example: CORRECT.**
  - Setup: c_0 = 1, c_g = c_{g−1}², λ_g = h_g + c_g (g < G), λ_G = 1.
  - Step: r_gλ_g = h_g² − c_g² = c_{g−1}² − c_g², using h_g² = h_g and c⁴ = c².
  - Sum: Σ_g r_gλ_g = 1 − c_G.
  - Result: support G = 2^{n²}, every gate sensitive, CertCost poly(n).
  - So exponential support is no obstacle *per se*. This is consistent with Lemma 183.10, which refutes only *explicitly listed* supports.
- **Identification.** The owner's λ is the canonical T175 certificate L.
  - For the chain F_g = c_g², so α = 0, β = 0, γ = 1 and L_g = c_g + h_g.
  - The owner's potentials are Q_g = F_g, the T175 telescoping functions.
- **Remark 183.11 (potential form is no restriction).**
  - Every λ ∈ Z(x) has the potentials Q_g := 1 − Σ_{i≤g} r_iλ_i, with Q_0 = 1, Q_G = o and r_gλ_g = Q_{g−1} − Q_g.
  - So the owner's §6 condition is Z(x) itself. All content lies in *compact evaluability* of the Q_g together with a local check of r_gλ_g = Q_{g−1} − Q_g.
- **Lemma 183.12 (potentials are forced on honest-suffix points; PROVED).**
  - Statement: if r_i(c) = 0 for all i > g, then Q_g(c) = o(c) = F_g(c), the honest-continuation output from the wires up to g.
  - Proof: Q_g − Q_G = Σ_{i>g} r_iλ_i vanishes there.
  - Hence a compactly evaluable potential gives a compactly evaluable future-output function F_g on the honest-suffix slice.
  - For the chain F_g = c_g², which is trivial. For D_U this is exactly the compact inductive invariant of T177/T182 (Q_g ↔ invariant χ, Cor 183.5). The potential route is therefore OBL-Ω itself, not a reduction of it. Not refuted.
- **Concrete next test case (counterexample search, no new obligation).**
  - Take the parity machine of Lemma 183.10. On the slice, F_g carries the suffix parity p_g of the self-generated stream, and p_g = p_{g+1} ⊕ s_g is locally consistent.
  - The question: does a potential exist whose evaluation needs neither p_g nor the trace up to g in time 2^{Cn}? If it needs them, T171 Thm 171.1 applies (trace route).
  - OPEN.
- OBL-Ω: OPEN.

## 12. Owner toggle chain (degree-0 alternating multipliers) and the parity test with a nontrivial stream (2026-11-30)
- **Owner toggle chain: CORRECT.**
  - Setup: c_0 = 0, c_g = 1 − c_{g−1}, G even, λ_g = (−1)^{G−g+1}.
  - Result: Σ r_gλ_g = c_G = 1 − o.
  - Checked exactly on all 3^G points for G = 2, 4, 6, 8: 0 errors.
  - This is the canonical T175 certificate of an affine chain (F_g affine ⇒ γ = 0), i.e. a T181 affine invariant.
- **But it is the trivial stream.** Here the suffix parity is p_g = (G−g) mod 2, computable from the address g. The parity test of §11 concerns a *nontrivial* stream: acc_g = acc_{g−1} ⊕ f(g) with f a poly-time predicate computed inside the simulation. Over F_3, a ⊕ b = a + b + ab on {0,1}.
- **Lemma 183.13 (cut-local potentials force ⊕-compression; PROVED; conditional consequence).**
  - Definition: a potential family Q_g is *cut-local* if Q_g depends only on the wires of the configuration at step g (acc_g, counter g, the generator state). It must also be evaluable in time 2^{Cn} from u with |u| ≤ 2^{Cn}.
  - By Lemma 183.12, Q_g(acc, state_g) = 1 − (acc ⊕ p_{g+1}) on honest points, where p_{g+1} = ⊕_{i>g} f(i).
  - Hence g ↦ p_g has circuits of size 2^{O(n)} on index length m = Θ(n²).
  - Take any L ∈ ⊕E with L(y) = ⊕_w V(y, w), V poly-time and |w| = O(|y|). Index the stream by (y, w). Then L(y) = p_{start(y)} ⊕ p_{end(y)}.
  - Universality (M_x ranges over all such stream machines) then gives ⊕E ⊆ SIZE(2^{O(√N)}) on the lengths where the construction applies. That gives E ⊆ SIZE(2^{O(√N)}), the same conflict as T171 Thm 171.1 (a.e. or i.o. according to the sweep construction).
  - So compact potentials for D_U must be **non-cut-local**: they depend on variables away from the step-g configuration. The ∀ block must then supply or check those values within |j| ≤ 2^{Cn}.
  - Not excluded: non-cut-local, uniformly described potentials. OPEN.
- Owner §3/§4 (forcing + tying + cancellation across AND gates): agreed that this is the open part. The toggle chain shows the affine case only.
- OBL-Ω: OPEN.

## 13. Owner mirror-pair certificate (non-chronological elimination) (2026-11-30)
- **Owner construction: CORRECT.**
  - Setup: palindromic stream s_g = s_{G+1−g}, with a_k = 1 − 2s_k, d_k = c_k − c_{G−k}, B_k = c_G(a_kd_{k−1} + d_k), λ_k = B_k, λ_{G+1−k} = a_kB_k.
  - Pair identity: r_k + a_kr_{G+1−k} = a_kd_{k−1} − d_k, using s(1 + a) = 0 on {0,1}.
  - Each pair contributes c_G(d_{k−1}² − d_k²), so the sum is c_G³ = c_G.
  - Checked exactly by `T183/mirror_parity_check.py` (all palindromic streams, all points, G ≤ 8): 111,150 checks, 0 errors. Same counts as the owner.
- **Significance (PROVED by the example).** This is a compact *non-cut-local* potential: the partial sums couple steps k and G−k. It is exactly the escape route left open by Lemma 183.13. It needs neither p_g nor c*. The algebraic elimination order may differ from the time order.
- **Limitation (checked).**
  - For a palindromic stream of even length the parity is 0 by symmetry, so the honest c_G = 0 for every stream (script output).
  - Acceptance is therefore *structurally forced*. The certificate certifies the symmetry, not the outcome of a computation whose result depends on the stream.
- **Remark 183.14 (relativized barrier for genuine parity instances; PROVED from standard results).**
  - Let the stream be read from an oracle A, with ≈ 2^{n²} bits per length, and accept iff the parity is 0.
  - A Σ_3TIME(2^{O(n)})^A certificate would give depth-4 circuits of size 2^{2^{O(n)}} for parity of N = 2^{n²} bits.
  - By Håstad (1986), parity needs size 2^{Ω(N^{1/3})} = 2^{2^{Ω(n²)}}. So for suitable A, no such certificate exists.
  - Hence compact certificates for *non-forced* parity streams must use non-relativizing properties of the concrete stream generator. This is consistent with Cor 183.6(a), and here it is concrete.
  - The mirror example evades the barrier only because the outcome does not depend on the stream.
- **Next exact question.**
  - Find a stream family where the outcome is *not* forced but a non-chronological pairing still cancels, e.g. pairings driven by an algebraic involution of the generator rather than of the stream.
  - Remark 183.14 says this must exploit the generator's concrete (non-oracle) structure.
  - OPEN.
- OBL-Ω: OPEN.

## 14. Rule search K1: typed pair-local uniform rules (exact; finite refutation) (2026-11-30)
- **Directive.** Owner "FINAL CLOSURE: Exhaustive Global Verification Search" §6 (enumerate verification rules). The concrete candidate is the generalisation of the mirror rule (§13) to non-forced streams.
- **Class K1** (script `T183/rulesearch/typed_pair_rules.py`).
  - Setting: the accumulator chain c_0 = 0, h_g = s_g + (1−2s_g)c_{g−1}, o = 1 − c_G, accepting iff the stream parity is 0.
  - Rule components:
    - a fixed-point-free pairing π;
    - λ_g a reduced polynomial of degree ≤ 2 in the five role variables c_{g−1}, c_g, c_{π(g)−1}, c_{π(g)}, c_G;
    - coefficients depending only on the local type (s_g, s_{π(g)}, [g < π(g)], boundary flags).
  - *Uniform* means one coefficient table valid for all accepted streams of length G.
  - Soundness on rejected streams is automatic, since the residual at c* is nonzero.
- **Results** (exact F_3 elimination, all points):
  - G = 4: every pairing admits a uniform rule. This is trivial, because almost every gate has its own type.
  - G = 6, all 15 pairings, all 32 accepted streams (24 non-forced):
    - **no pairing admits a uniform rule for all accepted streams (0/15);**
    - uniform rules for palindromic streams only: 3 pairings, namely the mirror {16,25,34} and {14,26,35}, {15,24,36};
    - per-stream rules (coefficients allowed to depend on the whole stream): feasible for 24/24 non-forced streams under 12 pairings, and 20/24 under 3 pairings (including the mirror).
- **Reading.** K1 is REFUTED (finite, G = 6) as a uniform verification rule for non-forced parity. A rule that works must carry global stream information beyond local types. This matches Remark 183.14 (relativized parity barrier), and the mirror rule's success is confined to forced outcomes.
  - Exhausting this finite class does not exclude other rule languages. It removes K1 from the search space.
- OBL-Ω: OPEN.

## 15. Owner: black-box parity bound for arbitrary local witnesses (precision of Remark 183.14) (2026-11-30)
- **Claim (owner; CHECKED).** Suppose R reads the stream s ∈ {0,1}^N, N = 2^{n²}, only by bit queries, in the format ∃u∀j∃v with |u|, |j|, |v|, T_R ≤ B.
  - Expanding the three blocks: OR over u, AND over j, OR over v, then the decision tree of depth ≤ B written as a DNF (merged into the v-OR). This gives a depth-4 circuit of size ≤ 2^{4B+O(1)} with bottom fan-in ≤ B.
  - Håstad: depth-4 parity needs size 2^{Ω(N^{1/3})}.
  - Hence B = Ω(N^{1/3}) = 2^{Ω(n²)}, which contradicts B = 2^{Cn}.
- This is Remark 183.14 in explicit black-box form, and it covers K1 with arbitrary local witnesses. §14 (K1, G = 6) is a finite refutation of a narrower class and is subsumed asymptotically.
- **Scope.** The bound covers only black-box stream access. Certificates that use the concrete generator's structure (the gates of D_U that compute s) are not covered. Any such certificate must, by this bound, use non-relativizing structure (cf. Cor 183.6(a)).
- OBL-Ω: OPEN.

## 16. Owner white-box route: generator decomposition f = ⊕_i f_i(a_{−i}) (2026-11-30)
- **Owner identities: CORRECT** (`T183/whitebox_parity_check.py`).
  - ⊕_a f(a) = α_{[m]}, the top ANF coefficient. Checked for all f with m ≤ 3.
  - f = ⊕_i f_i(a_{−i}) exists iff the parity is even.
  - The accumulator elimination c_G = (1−∏A)/2 − Σ_g r_g ∏_{i>g}A_i holds as a polynomial identity for every stream. Checked for G ≤ 7, all streams and all points: 0 errors.
  - Hence λ_g = −∏_{i>g}A_i when ∏A = 1.
- **Structure of the resulting verifier (CORRECT).** The elimination identity is uniform: proved once, valid for every stream. The only x-dependent fact is ∏A = 1. That fact is certified by ∃u = (f_1..f_m) ∀a: f(a) = ⊕_i f_i(a_{−i}), with white-box evaluation of the generator f.
  - The verifier never evaluates λ_g. Note that λ_g = −(1−2p_{g+1}) is the suffix-parity sign, so Lemma 183.13 (which concerns *evaluated* potentials) does not apply.
  - The Håstad bound (§15) does not apply either: the generator is read as gates, not queried as an oracle.
- **What is open (precisely).** CertCost ≤ poly(n, L, t_f, T_f) is correct. Everything hinges on L, t_f ≤ 2^{O(n)}.
  - Known decompositions:
    - partition of the ANF monomials: L = |ANF(f)|, exponential for typical poly-size f;
    - iterated discrete derivatives, f_k = a_1⋯a_{k−1}·(∂_{1..k−1}f)(a_k=0, ·): t_f = 2^{Θ(m)} = 2^{Θ(n²)}.
  - By universality, D_U's "actual generator" is every poly-time f on m = n² address bits, not one fixed program. So the route needs:
    every even-parity generator f_x arising from an input x (description ≤ n = √m bits, evaluation time T_f) has a decomposition with circuits of size 2^{O(√m)}.
    This *implies* (it is not equivalent to) a Σ_2 verifier for even parity of such generators within that budget. [Corrected 2026-11-30, owner: earlier wording said "i.e." and "poly(m)-size circuit"; the converse direction is not proved, and the scope is generators from D_U inputs.]
  - This is an instance of the necessary speedup of T171 Thm 171.2 (⇒). No known result excludes it. It fails relative to oracle gates (§15), so a proof must use non-relativizing circuit structure.
- **Finite test (possible, not run).** Minimum decomposition circuit size versus the circuit size of f, for all f with m ≤ 4. This gives finite evidence only; it does not decide the asymptotic statement.
- OBL-Ω: OPEN.

## 17. Owner literature synthesis: constructive decomposition, separators, Cook–Mertz/Williams (2026-11-30)
- **Correction accepted.** §16 "equivalently ⊕CircuitSAT ∈ Σ_2TIME(2^{O(√m)})" is withdrawn and replaced by "implies" (see the edit in §16). The scope is the generators f_x from D_U inputs.
- **Owner explicit decomposition: CORRECT, and identical to §16's iterated-derivative decomposition.**
  - The decomposition: f_i = (∏_{j<i}a_j)·P_{i−1}(0, a_{i+1..m}) with P_i = ⊕_{b∈{0,1}^i} f(b, ·).
  - Why identical: over F_2, ⊕_{b∈{0,1}} f(b, ·) = f(0, ·) ⊕ f(1, ·) = ∂f, so P_i is the iterated derivative.
  - Generic cost: t_f = 2^{Θ(m)}.
- **Lemma 183.16 (separator/DP construction cannot cover D_U; PROVED, given D_U ∉ DTIME(2^{O(n)})).**
  - Suppose every accepted x reduced, by a 2^{O(n)}-time map, to the parity of a generator whose compiled Exact-One system has a tree decomposition of width w = O(n) and size poly(n), computable in 2^{O(n)}.
  - Then the DP (Samer–Szeider type) computes the total parity P_m itself in 2^{O(w)}poly(s) = 2^{O(n)}. So D_U ∈ DTIME(2^{O(n)}), a contradiction.
  - Hence the owner's §5 bound (correct as stated for bounded-width generator families) holds only for families on which D_U is easy. Bounded-width DP can serve as a *verification subroutine*, never as the construction of u for all accepted x. This is consistent with T164 Thm 164.4: u is not constructible below 2^{n²}. Same pattern as Lemma 183.8.
- **Remark 183.17 (where Williams 2025 enters; PROVED as a consequence).**
  - Σ_3TIME(t) ⊆ DSPACE(t). So OBL-Ω ⇒ D_U ∈ DSPACE(2^{O(n)}). With T171 Thm 171.2 (⇒) this gives: universal simulation of 2^{n²}-time computations in space 2^{O(n)} = 2^{O(√log T)}.
  - Williams (STOC 2025, DTIME(T) ⊆ DSPACE(√(T log T))) gives 2^{n²/2+O(log n)}.
  - So OBL-Ω *implies* a time–space simulation exponentially stronger than Williams in this regime. Williams/Cook–Mertz are the strongest known tools in that direction, and they are far from sufficient.
  - This is a necessary consequence, not a new obligation. No contradiction with known results is known to us.
- **Owner §7 (parity route must not assume D_U = ⊕ of a small generator): agreed.** Parity instances are a subfamily used to test candidate rules. They are not a reduction of D_U.
- OBL-Ω: OPEN.

## 18. Owner correction: derive the bound under the hypothesis P = NP (2026-11-30)
- **Proposition 183.18 (PROVED).** Let H be any statement with H ⇒ D_U ∈ Σ_kTIME(2^{O(n)}) for a fixed k. Examples: OBL-Ω, OBL-166 (full-trace circuits), cut-local potentials (183.13), bounded-width separators (183.16). Then (P=NP ⇒ H) ⟺ P≠NP.
  - Proof (⇒): P=NP gives PH = P. Padding then gives Σ_kTIME(2^{O(n)}) = DTIME(2^{O(n)}). So H gives D_U ∈ DTIME(2^{O(n)}), contradicting the time hierarchy (T171). Hence ¬(P=NP).
  - Proof (⇐): the implication is vacuous.
  - Consequence: conditioning on P=NP is a legitimate proof form, but it lowers the strength of the obligation by nothing. Under P=NP every compression statement H is equivalent to ⊥.
- **Lemma 183.19 (PROVED; Kannan-type, standard).** P=NP ⇒ there is L ∈ E with circuit complexity > 2^N/(2N) at **every** length N.
  - Proof: for each length, take the lexicographically first hard truth table (it exists by Shannon). Build it by prefix search: "some hard extension of this prefix exists" is a Σ_2 question on a 2^{O(N)}-size input, and each such question is answered in time 2^{O(N)} under P=NP.
- **Obstacles under P=NP: classification.**
  - **Vanish:**
    - (a) The quantifier gap Σ_3 vs E, since Σ_kE = E.
    - (b) The construction cost of u (T164 Thm 164.4). If a small u exists, a minimal one is found in E by prefix search (MCSP and search-MCSP ∈ P).
    - (c) The verifier format: every Σ_k verifier of size 2^{O(n)} suffices, at any constant depth.
    - (d) The Williams space gap (Remark 183.17).
  - **Remain unchanged (unconditional):**
    - Lemma 183.7 (sensitivity) and Lemma 183.10 (explicit supports τ ≥ 2^{Ω(n²)}).
    - The §15 Håstad black-box bound.
    - Lemmas 183.8/183.16 (bounded-width DP, via the hierarchy theorem).
  - **Become refuted under P=NP (P=NP ⇒ ¬H):**
    - OBL-166 / compact full traces, since Thm 171.1 gives E ⊆ SIZE(2^{O(√N)}) a.e., against Lemma 183.19.
    - Cut-local potentials (183.13, same conflict).
    - OBL-Ω itself, by Prop 183.18.
    - So P=NP cannot *supply* a compact certificate. Each compression route becomes, under P=NP, a contradiction **with** P=NP, never a construction **from** it.
- **Remaining single step (PROVED necessary properties).** The derivation needed is "P=NP ⇒ D_U ∈ DTIME(2^{O(n)})". It must be:
  - **Non-relativizing:** for A = TQBF, P^A = NP^A, while D_U^A ∉ E^A by the relativized hierarchy theorem.
  - **Non-algebrizing:** Aaronson–Wigderson 2009, P≠NP needs non-algebrizing techniques; internal AW-world row 17590.
  - The tools named for this step (PH collapse, circuit minimization, Exact-One, blow-up, Syz) are all used only in relativizing/algebrizing form in T160–T183. None supplies the non-relativizing step.
- No contradiction derivation from P=NP is obtained. OBL-Ω: OPEN.

## 19. Owner proposal: recursive SNARKs / folding (Nova) and no-signaling MIP (KRR) (2026-11-30)
- **Nova folding identity: CORRECT (checked by expansion).**
  - With z' = z_1 + r z_2 and u' = u_1 + r u_2: F(z',u') = F(z_1,u_1) + rK + r²F(z_2,u_2), with K as stated by the owner.
  - It is a degree-2 identity in r, so over F_3 the three values r ∈ {0,1,2} determine E_1, K, E_2.
  - However, if the certificate lists z_1 and z_2 explicitly, ∀r∈F_3 checking is the same as checking both systems. **There is no compression without binding:** the gain comes only from the verifier not seeing z.
- **Lemma 183.20 (binding collapses under P=NP; PROVED).** Take an argument system for D_U with these properties:
  - verifier V: deterministic, or public-coin with a constant number of rounds;
  - V runs in time 2^{Cn} on messages of length ≤ 2^{Cn};
  - soundness against provers running in time 2^{O(n)}, which may rest on commitments or hashes.

  Then under P=NP:
  - (i) For any x with an accepting transcript, a 2^{O(n)}-time prover finds one. Reason: optimal strategies of constant-round public-coin games are Σ_k-computable on 2^{O(n)}-size inputs, hence in E by padding.
  - (ii) No commitment of 2^{O(n)}-length messages is binding against 2^{O(n)}-time adversaries: collisions and openings are NP-search problems, hence in E after padding.
  - So computational soundness = perfect soundness, and the system is a Σ_k certificate of size 2^{O(n)}, i.e. an H in the sense of Prop 183.18.
  - Consequence: "replace cryptographic binding by exact binding" is **exactly** OBL-Ω. Under P=NP no weaker binding exists.
- **Lemma 183.21 (no-signaling MIP / PCP oracles; PROVED for systematic encodings).**
  - In KRR (MIP_NS = EXP), V needs only poly(n) time for T = 2^{n²}. But the prover answers are functions of queries of length ≥ log T = n². Written out in full they have size ≥ 2^{n²}.
  - For a 2^{O(n)} certificate the answer functions would need circuits of size 2^{O(n)}.
  - For systematic encodings (the trace is readable at fixed points of the oracle, as in low-degree extensions of the tableau), this gives trace circuits of size 2^{O(n)}. Then Thm 171.1 applies (E ⊆ SIZE(2^{O(√N)})), which Lemma 183.19 refutes under P=NP.
  - Non-systematic encodings: NOT REVIEWED.
- **Remark 183.22 (barrier; PROVED as classification).**
  - Folding (random linear combinations), sumcheck, low-degree extensions and MIP/PCP arithmetization are algebrizing techniques (Aaronson–Wigderson 2009: IP=PSPACE and MIP=NEXP algebrize).
  - By §18 the remaining step must be non-algebrizing. These mechanisms can therefore be at most components of the step, never the step itself.
- Owner §5 agreed: P=NP ⇒ EXP=NEXP (padding upward), and the converse does not follow.
- DHKKLM (STOC 2026) and "Counterexamples to the Low-Norm Nullstellensatz Hypothesis": NOT REVIEWED. The citations are taken from the owner and were not checked by me; no hypothesis from them is adopted.
- OBL-Ω: OPEN.

## 20. Owner computation: cryptography-free folding over F_3 (2026-11-30)
- **Owner's counts: CORRECT and elementary.**
  - c ↦ r is a bijection on F_3^G, because c_g = h_g(c_{<g}) − r_g is triangular.
  - k independent linear checks have a kernel of size 3^{G−k}, so F(G,k) = 3^{G−k} − 1.
  - M_d = [[1,0],[1,1]]^{⊗d} has det 1, so rank 2^d.
  - Interpretation: deterministic exact binding of the residue vector needs G independent checks. This is a finite instance of Lemma 183.20; nothing new.
- **Owner conclusion "fold the acceptance identity 1−o = Σ r_gλ_g, not the residues": agreed.** Two exact restrictions follow.
- **Lemma 183.23 (no pointwise hitting set; PROVED).**
  - In R = F_3[c]/(c³−c) every function F_3^G → F_3 is a polynomial; in particular every point indicator δ_p is.
  - [Corrected 2026-11-30, owner.] The ideal (r) consists of the functions vanishing at c*, and D(c*) = 1−o(c*) for every λ. Hence, for accepted x and every S that does **not** contain F_3^G∖{c*}, there is a nonzero D = 1−o−Σr_gλ_g vanishing on S: take p ∉ S ∪ {c*} and λ with Σr_gλ_g = 1−o−δ_p. The earlier wording "every S ⊊ F_3^G" was wrong; S = F_3^G∖{c*} suffices.
  - Hence a pointwise check of the identity for *arbitrary* λ needs all 3^G points, with |c| = G = 2^{Θ(n²)}, exceeding |j| ≤ 2^{Cn}.
  - A compact check is possible only for λ in a restricted class 𝒞 (e.g. circuits of size 2^{Cn}).
- **Remark 183.24 (what P=NP does supply here; PROVED from standard results).**
  - Under P=NP, Lemma 183.19 (E-hardness) plus Impagliazzo–Wigderson give explicit hitting sets for size-s circuits, with seed O(log s) and points computable in poly(s).
  - For D of size s = 2^{O(n²)} (G summands) the seed has O(n²) bits and fits into j.
  - The cost moves entirely into **evaluating** D at an explicit point: Σ_{g<G} r_g(c)λ_g(c) is a Mod_3 sum over 2^{n²} indices.
  - P=NP does not collapse Mod_3 counting. This is the same summation obstacle as §16/Lemma 183.13 (now Mod_3 instead of ⊕).
- No contradiction derivation. OBL-Ω: OPEN.

## 21. Owner: compress the acceptance proof symbolically; additive recursion B_{k+1} ≤ B_k + 2^{cn} (2026-11-30)
- **Syzygy invariance: CORRECT.** r^T K_ij = 0 and r^T A_i = r_i − r_i³ = 0 in R. So r^Tλ = r^Tλ* for every λ ∈ λ* + Syz, symbolically and without summation.
- **Lemma 183.25 (the symbolic derivation concentrates on one atomic fact; PROVED, restating Thm 183.3).**
  - Since P_g = P_{g−1}(1−r_g²), telescoping gives r^Tλ* = (1−o)Σ_g r_g²P_{g−1} = (1−o)(1−P_G), with P_G = δ_{c*}.
  - So 1−o − r^Tλ = (1−o)δ_{c*} = (1−o(c*))δ_{c*}.
  - Every step except the last is a uniform identity with symbolic index g: proof length poly(n), independent of x.
  - The only x-dependent atom is o(c*) = 1, i.e. D_U(x) = 1 itself.
  - Consequence: syzygies, telescoping and self-completion compress everything *except* the acceptance fact. A compact symbolic acceptance proof is exactly a compact proof of o(c*) = 1, the original obligation (Prop 183.18). It is not a separate summation problem; owner's point accepted.
- **Lemma 183.26 (additive recursion; PROVED).** Let block statements on level k assert "configuration a leads to b in 2^k steps".
  - (i) Merging by an intermediate configuration m gives B_{k+1} ≤ B_k + |m| + O(1). This is the Savitch / alternation construction DSPACE(s) ⊆ ATIME(s·log T).
    - It achieves B_{n²} = n²·2^{cn} exactly when the configurations have size 2^{O(n)}, i.e. D_U ∈ DSPACE(2^{O(n)}).
    - That is the consequence in Remark 183.17, unproven; Williams gives 2^{n²/2}.
  - (ii) This merge costs **one quantifier alternation per level**, n² alternations in all. P=NP collapses only constant depth: Σ_1TIME(t) ⊆ DTIME(t^a) gives Σ_kTIME(t) ⊆ DTIME(t^{a^k}), and for k = n² this is useless.
  - (iii) So the owner's additive law must hold **at constant quantifier depth** and **without configurations of size > 2^{O(n)}** in the block statements. With constant depth it is an H in the sense of Prop 183.18.
  - Hence the law B_{k+1} ≤ B_k + 2^{cn} at constant depth is equivalent in strength to OBL-Ω. Under P=NP it is refuted, since it would give D_U ∈ E.
  - None of the existing laws (rank M_d full, Syz invariance, Lemma 183.25) produces a merge without either alternation or 2^{O(n)} configurations.
- OBL-Ω: OPEN.
- **Owner precision on Lemma 183.23 (accepted; PROVED).**
  - For *every* x, D = 1−o−r^Tλ* = (1−D_U(x))δ_{c*}. So for a rejected x, D vanishes on F_3^G∖{c*}.
  - Consequently every point set S ∌ c* also accepts the canonical false certificate. As a verifier, the identity check is sound iff c* ∈ S, and checking at c* means computing D_U(x).
  - The algebraic side (residues, Syz, folding, point checks) is fully understood; no further computations in this direction.

## 22. Owner: ETH-refutation counting (T23/T34) and accelerator scaling (Anthropic App. K, T50) (2026-11-30)
- **Lemma 183.27 (counting route; PROVED, part (ii) conditional on the external claim E1: #CNF with N variables and O(N) clauses in 2^{O(N/√log N)}).**
  - (i) Owner's N = n² ignores the encoding of the summand. Σ_g r_g(c)λ_g(c) with λ of circuit size s needs Tseitin variables: N ≥ n² + Ω(s). For s = 2^{Cn}, E1 gives no gain over brute force.
  - (ii) The target N = O(n√log n) is **refuted for D_U**. A 2^{O(n)}-time reduction of D_U(x) to such a #CNF instance plus E1 would give D_U ∈ DTIME(2^{O(n)}), against the hierarchy. Same pattern as Lemma 183.16: counting algorithms serve only as subroutines, never as the reduction of D_U.
  - (iii) Independently, Remark 6AD.27: a sound check must evaluate at c*, where the sum is 0 and only o(c*) matters. Faster summation does not touch soundness.
- **Remark 183.28 (accelerator scaling; consistent with T50 B1/B3).**
  - The Boolean analogue of an iterable accelerator is "simulate a 2^{k+1}-step block in time 2^{(1−ε)(k+1)}, uniformly across scales". Iterated, it gives D_U ∈ DTIME(2^{o(n²)}), against the hierarchy.
  - Deriving it from P=NP is therefore a statement of Prop-183.18 type. P=NP supplies only NTIME(t) ⊆ DTIME(t^a) with a ≥ 1 (wrong direction, T50 B3), and its alternation collapse costs t ↦ t^a per level (Lemma 183.26 (ii)).
  - Formal-polynomial gradings do not transfer to F[x]/(x²−x) (T50 B1).
  - Appendix K (K.2–K.6) itself: NOT REVIEWED by me. The obstruction above does not depend on its details.
- "Paths, trees and grids" Thm 7.1: NOT REVIEWED. Owner's restriction accepted: formal state sums with independent variables give no bound for acceptance certificates.
- OBL-Ω: OPEN.
- **Owner check of K.5/J.4/K.6 (arithmetic verified).**
  - A single-stage transfer v = 2^{cn} → v^{Hα} = 2^{n²} forces α = n/(Hc). The precondition (log v)^{Cα} ≤ v becomes log(cn) ≤ Hc²/C, which is false for large n. CORRECT.
  - Multi-stage transfers with **constant** α (about log_α(n/c) stages) satisfy the precondition for large v. The precondition is therefore not the binding constraint.
  - The binding constraint is the existence of the base accelerator, which K.5 presupposes and K.6 refutes (Remark 183.28).
  - Appendix J decomposition: NOT REVIEWED by me.

## 23. Expanded scope: adaptive clocks, variable quantifier depth k(n) (owner, 2026-11-30)
- **Theorem 183.29 (collapse with growing depth; PROVED, independent check of the owner's bound).**
  - Assume P=NP. Fix a deterministic SAT algorithm with time m^a. By Cook–Levin, NTIME(t) ⊆ DTIME(c·(t log t)^a) uniformly, so with a' = a+1 we get NTIME(t) ⊆ DTIME(c·t^{a'}).
  - Eliminate the innermost block of a Σ_k/Π_k predicate whose matrix runs in time t. The rest is a Σ_{k−1} predicate with matrix time T_1 ≤ c·t^{a'}. The complement is handled the same way, since DTIME is closed under complement.
  - By induction, log T_k ≤ a'^k (log t + log c). The construction of M_k from k is effective (recursive substitution of the fixed SAT algorithm), so it is uniform for computable k(n).
  - With t = 2^{Cn}: T_det ≤ 2^{O(n·a'^k)}. If k(n) = o(log n), then a'^k = n^{o(1)} and T_det ≤ 2^{n^{1+o(1)}} = o(2^{n²}).
  - In general, for τ_2 = 2^{n h(n)}, a'^{k(n)} = o(h(n)) suffices to contradict DTIME(2^{nh}) ⊄ DTIME(2^{n h/2}). **Owner's derivation: CORRECT.**
- **Proposition 183.30 (equivalence persists; PROVED).**
  - Let H_k: D_U^{(h)} ∈ Σ_{k(n)}TIME(2^{Cn}), sound and complete, with a'^k = o(h). Here D_U^{(h)} is the diagonal language at clock 2^{nh}.
  - Then (P=NP ⇒ H_k) ⟺ P≠NP, by the proof of Prop 183.18 with Thm 183.29 replacing constant-depth padding.
  - Relativization: for A = TQBF, Σ_{k(n)}TIME^A(2^{Cn}) ⊆ DSPACE^A(k·2^{Cn}) ⊆ E^A, while D_U^{(h),A} ∉ E^A. So H_k must be non-relativizing.
- **Lemma 183.31 (unconditional consequence of H_k; PROVED).**
  - Alternating time t ⊆ DSPACE(t). Hence H_k with k ≤ 2^{O(n)} gives D_U^{(h)} ∈ DSPACE(2^{O(n)}).
  - With universality (T171 Thm 171.2) this gives DTIME(2^{nh/2}) ⊆ DSPACE(2^{O(n)}).
  - Williams (STOC 2025) gives only DSPACE(2^{nh/4+O(log n)}). Variable depth does **not** remove the space consequence of Remark 183.17.
- **Lemma 183.32 (configuration-guessing needs depth Θ(h); PROVED for this class of certificates).**
  - Class: in every ∃-block, the certificate lists b boundary configurations of size S and the ∀-block picks one segment (Kannan / Nepomnjaščiĭ / Fortnow alternation trading; Savitch is b = 2). One level turns time T into b·S + T/b.
  - With all messages ≤ 2^{Cn} (so b ≤ 2^{Cn}), k levels reduce the exponent nh by at most kCn. Reaching 2^{O(n)} needs k ≥ (h − O(1))/C.
  - Then a'^k ≥ a'^{Ω(h)} ≫ h. The quantitative target a'^{k} = o(h) is **unreachable** by any certificate of this class, for every clock choice h.
  - A certificate meeting the target must reduce the time exponent by a factor > 1 per level (k = O(log h)). With messages of size 2^{O(n)}, it therefore must not list boundary configurations of the remaining computation explicitly.
- **Item 7 (Williams / Cook–Mertz).** Their decomposition produces space, not alternation depth. Combined with DSPACE(s) ⊆ ATIME(s·log T) it falls into the class of Lemma 183.32 (Savitch-type, b small). It gives no k = O(log h) certificate.
- **Items 3–6.**
  - (3) The internal mechanisms (blow-up graph, Exact-One, self-completion, Syz, separators) were classified in §§9–22. Each acts within one block or on residues; none produces a per-level exponent reduction by a constant factor.
  - (4) Appendices J/K, (5) Strassle–Subercaseaux Circuit-CSP, (6) Dias–Lima: NOT REVIEWED by me. Per the rules, no unverified external claim is used.
- **Status.** The P=NP elimination bound is established. Combined with Lemma 183.32, the closure now hinges on exactly one property: a sound certificate scheme that reduces the time exponent by a constant factor per quantifier level with 2^{O(n)} messages. It is not constructed. No complete contradiction under P=NP. OBL-Ω (in its variable-depth form H_k): OPEN.

## 24. Heterogeneous elimination, quantifier structure of our certificates, Appendix J read directly (2026-11-30)
Source: Appendix J (J.1–J.4), §2.4, §G.2 of the VP≠VNP manuscript. The text was extracted locally from the PDF and read by me; the Lean development was not checked.
- **Lemma 183.33 (heterogeneous elimination; PROVED).**
  - Under P=NP, eliminating a block of b_i bits from a predicate with log circuit size L_i gives L_{i+1} ≤ min{L_i + b_i, a·L_i} + O(1). Brute force is an OR/AND of 2^{b_i} copies; the alternative is Thm 183.29.
  - Unrolled: L_final ≤ a^ℓ·L_0 + Σ_{brute-forced i} a^{ℓ_i}·b_i + O(k·a^ℓ), where ℓ_i is the number of multiplicative eliminations outside block i.
  - So a^ℓ(L_0 + q + k) = o(n²) suffices (owner's condition, with q the brute-forced bits). Brute-forced blocks placed outermost cost only b_i.
  - Constraint: L_i ≥ log(length of every still-quantified variable the predicate depends on). A block of length B forces L ≥ log B for all inner stages.
- **Quantifier structure of the temporal Exact-One certificate ∃u ∀j ∃v R.**
  - u (global certificate, ≤ 2^{Cn} bits): multiplicative.
  - j (address, n² or O(n³) bits): multiplicative, since brute force alone costs ≥ n².
  - v (relational/local witness, poly(n) bits): brute force. Consistency checks are deterministic inside R.
  - [Corrected 2026-11-30, owner.] Brute force on v is within budget only if |v| = o(n²); a poly(n)-bit witness need not be. General case: eliminate all three blocks multiplicatively (|v| ≤ 2^{Cn}, so L ≥ log|v| holds). This gives ℓ = 3 and L_final = O(a³·n) = o(n²). The earlier special case was ℓ = 2, q = |v| = o(n²), L_0 = Cn. Then L_final = O(a²n) = o(n²). **The elimination budget is not binding, with margin up to ℓ ≈ log_a n − ω(1) levels. Binding is solely soundness and completeness with |u| ≤ 2^{Cn} (OBL-Ω).**
- **Lemma 183.34 (address consumption; PROVED for claim-splitting certificates).**
  - Class: in each level, a ∀-block of b_i bits selects one of 2^{s_i} subclaims (consuming s_i of the n² address bits), and the preceding ∃-block lists them explicitly, so its length is ≥ 2^{s_i}. Savitch, alternation trading, tableau recursion and sumcheck/GKR all belong here; for sumcheck b_i ≥ s_i because |F| ≥ |H|.
  - Brute-forced levels cost ≥ s_i additively. Multiplicative levels need L ≥ log(∃-length) ≥ s_i, and ∃-length ≤ 2^{O(n)} for L = O(n), so s_i = O(n).
  - Σ s_i = n² − O(n). Hence either q ≥ n²/2, or ℓ ≥ n/(2C). In both cases a^ℓ(L_0+q+k) ≥ n². Target unreachable in this class.
- **Appendix J, checked directly.**
  - (i) **Scope.** §2.4 and the header of §G: J holds "in the contracting case", i.e. under the contracting hypothesis D(μ) ≤ sD(1) with s² < μ. The paper does not decide whether that hypothesis holds (thm_alt: flat or contracting). J is therefore not an unconditional cutting theorem.
  - (ii) **Semantics.** Def J.1 is the weighted identity sum(z) = Σ_runs weight·Π_{pieces} sum(y), over a finitely generated ring A. The tree networks come from the rerouting laws G.2, i.e. tensor identities with genuine cancellation. For a deterministic Boolean computation the sum over guessed cut-packet contents does not reduce to a single nonzero run. It is a GapP-type sum over A, not an ∃.
    - P=NP does not collapse such sums. Using J needs counting elimination, which the reductio hypothesis P=NP does not supply. Owner's warning confirmed.
  - (iii) **Owner's adaptive scale v = τ^β, k = v^{64}: arithmetic CORRECT** (τ' ≤ τ^{1−64β+o(1)}, T_cut ≤ (s + τ^{1−192β})τ^{o(1)}). But J.3 needs τ ≥ v^{a_0}, and its bounds use τ/v^{256}, so β < 1/256.
    - The guessed cut packets total k·Λ·τΛ/v^{300} = τ^{1−236β+o(1)} ≥ τ^{20/256} = 2^{0.078n²} bits on the first level (τ = 2^{n²}).
    - As a Σ-certificate this is an ∃-block of length 2^{Ω(n²)}, so L ≥ Ω(n²) by Lemma 183.33. The exponent reduction per level is real for the *piece time*, but not for the *message length*. J-cuts belong to the claim-splitting class of Lemma 183.34 with explicit packets.
  - (iv) **Owner's θ < 1/a² condition: CORRECT** for d = log h / log(1/θ) levels with two multiplicative blocks each. It applies only to certificates whose messages are ≤ 2^{O(n)} at every level, which (iii) excludes for J.
- **Remaining escape (no new obligation; this is OBL-Ω restated).** Lemmas 183.32/183.34 exclude explicit listing. The only remaining form is ∃-blocks of size 2^{O(n)} that **implicitly** (by circuit) commit to 2^{Ω(n²)} subclaims.
  - If the subclaims are computation contents (tableau, configurations, cut packets), then under P=NP a machine that writes and repeatedly scans the lexicographically first table of length 2^{n²/c} that is hard on all aligned subcubes makes them incompressible (Lemma 183.19 / Thm 171.1 pattern). This is PROVED for blocks whose content soundness forces to equal the true history; other blocks were not examined.
  - Non-content subclaims (non-cut-local potentials, §11–13): OPEN.
- No complete contradiction under P=NP. OBL-Ω: OPEN.

## 25. Consolidation with the corpus (owner reconciliation, 2026-11-30); no new results
- **T71 Thm 4** (|I'| ≤ |I| + |S| + poly, one shared SAT circuit for all calls) transports an *existing* outer invariant I. T71 §4 states that SAT calls were never the bottleneck. The remaining object is a compact inductive invariant I_D of the outer control of D, and T71's results relativize. I_D for D_U is the global certificate u of OBL-Ω. T71 does not supply it.
- **T76 OFA/RSC/ATRC** (model limits in T85/T86): rank and formula-size compression hold only within the stated linear or bounded models. Lemma 183.34 is the corresponding statement for claim-splitting quantifier certificates.
- **T152 reuse law (T−H)C = G** with G = 2^{n²}, T−H ≤ 2^{Cn} requires average reuse C ≥ 2^{n²−Cn}. This is a necessary condition. It is consistent with §24: explicit listing gives no such reuse (Lemma 183.34). Under P=NP, content-determined implicit reuse is refuted (§24). Non-content reuse = OBL-Ω.
- **WStar** (w* = 2tw+1, lower bound formalized, commit 314fd17): a structural width theorem. For D_U the bounded-width route is excluded by Lemmas 183.8/183.16, so it gives no acceptance-cost bound. The owner's restriction is accepted.
- Merged chain: every listed component is either proved under its stated model, or (the hierarchy contradiction under P=NP) proved conditionally. The single unproved link is the global composition of the acceptance proof within 2^{O(n)}, i.e. OBL-Ω in the variable-depth form of §23/§24. No earlier closure of it exists. OBL-Ω: OPEN.

## 26. Owner: is the universal diagonaliser necessary? (2026-11-30)
- **Proposition 183.35 (freedom of D does not lower the target; PROVED).**
  - Let U_3 be the universal Σ_3E language {⟨M, x, t⟩ : the Σ_3 machine M accepts x within t steps, |t| = O(|⟨M,x⟩|)}. Every L ∈ Σ_3E reduces to U_3 by a reduction of linear output length.
  - Hence for every D: [D ∈ Σ_3E ∧ D ∉ E] ⇒ U_3 ∈ Σ_3E ∖ E, and U_3 is itself a witness. So "∃ D ∈ Σ_3E ∖ E" ⟺ "U_3 ∉ E" ⟺ Σ_3E ≠ E (OBL-3C). Choosing D freely changes *where* universality sits, not the strength.
- **Proposition 183.36 (the two halves; PROVED).**
  - Old route: D_U ∉ E is free (hierarchy); D_U ∈ Σ_3E is the hard half (OBL-Ω).
  - New route: D is built from our laws so that D ∈ Σ_3E is easy; then D ∉ E is the hard half.
  - (a) If D ∉ E is proved by diagonalisation against DTIME(2^{cn}) for all c, D must compute ¬M_i on inputs of M_i for every c. This requires DTIME(2^{cn}) ⊆ Σ_3TIME(2^{C n}) for one fixed C and all c, i.e. exactly the old three-clock obligation (T171 Thm 171.2 pattern).
  - (b) Any other proof must be non-relativising: Σ_3E^A = E^A for A = TQBF.
  - (c) The corpus laws (Exact-One, Syz, self-completion, recursive factorisation, T152, WStar) are upper-bound / certificate tools. None of them yields a uniform time lower bound. The only lower-bound tool in the corpus is the hierarchy theorem, which leads back to (a).
- Consequence: the universal diagonaliser is not necessary as an object, but under the only available lower-bound method its obligation is necessary. The proposed redesign is sound as a question. It needs a non-relativising lower bound for a Σ_3E language, which the corpus does not contain. OBL-Ω / OBL-3C: OPEN.

## 27. Hard truth tables under P = NP against compact verification (owner, 2026-11-30)

- **Owner precisions (checked).**
  - PH = P is meant level by level; unbounded alternation is not covered.
  - P=NP ⇒ E = NE and EXP = NEXP (padding).
  - Hierarchy: t_1 log t_1 = o(t_2).
  - Inversion: preimages of polynomial length are found in poly time when they exist.
- **Lemma 183.37 (hard tables; PROVED, classical Kannan-type argument).** Let s(m) = 2^m/(cm). The lexicographically first table H_m ∈ {0,1}^{2^m} with no circuit of size ≤ s(m) exists by counting. Its prefix extension "∃z ∀C, |C| ≤ s: tt(C) ≠ pz" is Σ_2 in M = 2^m, since circuits have O(M) bits and evaluation costs poly(M). Under P = NP, H_m is constructible in time 2^{O(m)}.
- **Lemma 183.38 (tableau incompressibility inside the diagonal clock; PROVED under P = NP).** Fix ε > 0 small and m = ⌊εn²⌋. Let M_ε, on every input of length n, construct H_m and write it to tape. Under P = NP, M_ε runs in time 2^{O(εn²)} ≤ 2^{n²} and is simulated by D_U. Its final tape content, as a function of the address, is H_m, so every circuit for its tableau function has size ≥ 2^{m}/(cm) = 2^{Ω(n²)} > 2^{Cn}. Hence, under the contradiction assumption, no global certificate that commits to the full tableau by a circuit of size ≤ 2^{Cn} exists for D_U. The remaining open form of §26 must commit only to non-content subclaims (functions not determined by the tape content).
- **Lemma 183.39 (P = NP cannot build the verification structure; PROVED).** Suppose the compact verification exists, i.e. DTIME(2^{n²}) ⊆ NTIME(2^{O(n)}) or Σ_kTIME(2^{O(n)}) for fixed k. Together with P=NP this gives DTIME(2^{n²}) ⊆ E, contradicting the hierarchy. So in a world with P=NP the structure does not exist, and no witness search under P=NP can construct it: witness search finds only witnesses that exist. Its existence must be proved unconditionally, and then it alone gives P≠NP (and, by Lemma 183.31, DTIME(2^{nh/2}) ⊆ DSPACE(2^{O(n)})). This sharpens Prop 183.18. Constructive witnesses under P=NP can serve only as an adversary or control (Lemma 183.38), not as a building block.
- Status: 183.37–183.39 PROVED. Contradiction: not derived (OBL-Ω unchanged).

## 28. Owner principle "P = NP as a witness source" and its necessary condition (2026-11-30)

- **Owner principle (adopted).** P=NP ⇒ constructively accessible witnesses and counter-witnesses (fixed quantifier depth) ⇒ algebraic combination ⇒ jointly forced properties ⇒ test against our bounds. Combination is the decisive step.
- **Lemma 183.40 (existence invariance; PROVED).** For a fixed relation R ∈ P (or in PH with fixed depth) and a fixed length bound, the witness set {w : R(x,w)} is the same set whether or not P = NP. Hence every property derived from the witnesses alone holds unconditionally. Such a property cannot contradict a correct unconditional bound (T138, B1–B18). If it did, it would refute that bound, not P = NP.
- **Corollary (necessary condition for the principle).** The chain can yield a contradiction only if the combination step uses a resource property that holds only under P=NP:
  - (a) Description complexity: canonical (lexicographically first, extremal, basis) witnesses satisfy K^{poly}(w | x) ≤ O(1).
  - (b) Uniformity: one algorithm serves all lengths.
  - (c) Compressed witness families: x ↦ canonical witness has circuits of size poly(|x|).
  - The opposing bound must then be a lower bound on exactly that resource. Examples are the selection complexity of witness functions, or the proof size of Cons_n from the reflection lemma.
  - The degree and invariant bounds B1–B18 are not of this kind. Hard tables (Lemma 183.38) are of this kind but are themselves only P=NP consequences.
- Status: Lemma 183.40 PROVED. It is a filter for future steps; no contradiction.

## 29. Self-verified shared solver: from ∃u∀j∃v to ∃(u,S)∀w (owner, 2026-11-30), checked

- **Lemma 183.41 (PROVED; Karp–Lipton-type).** Let 𝒬_B be the class of circuits of size ≤ B^{O(1)} that contains every Q_{x,u,j}(v) = R(x,u,j,v). V(x,u,S,w) checks, according to the type of w:
  - Type 0: the recursion residual r_rec = 0 for all (Q,p) with Q ∈ 𝒬_B.
  - Type 1: the boundary residual r_end = 0.
  - Type 2: S(Q_{x,u,j}, ∅) = 1 for all j.
  - **Soundness (unconditional):** if (u,S) passes all w, then by backward induction on the number of free variables S equals true SAT on 𝒬_B, so ∀j∃v R holds.
  - **Completeness:** needs a correct S of size B^{a}. Under P=NP (indeed under NP ⊆ SIZE(poly)) this exists.
  - Hence, under P=NP: [∃u∀j∃v R, sizes ≤ B = 2^{Cn}] ⇔ ∃(u,S)∀w V with T_V = 2^{O(n)}.
- **Assessment.**
  - (i) Correct, but redundant for the contradiction. Under P=NP, Σ_kTIME(2^{O(n)}) = E already holds by padding for every fixed k (used since 183.18/183.29), so removing one quantifier block gains nothing.
  - (ii) The only open premise is unchanged: the existence of u with |u|, |j|, |v|, T_R ≤ 2^{Cn} characterizing D_U (OBL-Ω).
  - (iii) By existence invariance (183.40), OBL-Ω is a statement about D_U and R alone. By 183.39 it cannot be produced by witness search under P=NP. Proved unconditionally, it alone gives P≠NP (equivalence 183.18).
  - (iv) Useful by-product: soundness of the Σ_2 form is unconditional. A candidate pair (u,S) can therefore be checked for D_U without assuming P=NP.
- Status: Lemma 183.41 PROVED. OBL-Ω OPEN. No contradiction.

## 30. Halving with approximate counting; partial hard tables (owner, 2026-11-30), checked

- **Counterexample §1 (owner; correct).** f ≡ 0 and C_a = 1_{a}: each C_a has exactly one counter-witness, so a common counter-witness set has size 2^n. Arbitrary counter-witness loops therefore give no logarithmic bound.
- **Lemma 183.42 (approximate halving; PROVED).** Let 𝒞_t = {C : |C| ≤ s, C(x_i) = b_i, i ≤ t}; the F_2 indicator is ∏(1 + C(x_i) + b_i) (T140 product form).
  - "C ∈ 𝒞_t ∧ C(x) = b" is a P-relation with witness length O(s log(n+s)). Stockmeyer gives N̂_b with N_b/2 ≤ N̂_b ≤ 2N_b in FP^{Σ_2}, hence in poly(n, s, t) time under P=NP.
  - For M = argmax N̂_b and a counter-witness at x: N_{¬M} ≤ 2N̂_{¬M} ≤ 2N̂_M ≤ 4N_M, so |𝒞_{t+1}| ≤ (4/5)|𝒞_t|.
  - Rounds: O(log|𝒞_0|) = O(s log(n+s)).
- **Corollary (self-chosen labels; PROVED).** Choosing b_t = 1 − M_t(x_t) at fresh points, after t = O(s log(n+s)) ≤ 2^n rounds no circuit of size ≤ s is consistent with H. Time poly(n, s) under P=NP. The owner's direct Σ_2 version gives the same bound more simply (L+1 points against 2^L circuits; lexicographic Σ_2 search), so halving adds an alternative implementation, not a better bound.
- **Consequence (s = 2^{cn}, c < 1).** g := H extended by 0 lies in E and has circuit complexity > 2^{cn}. This is the partial-table form of Lemma 183.37 (there 2^n/n with full tables).
- **Filter 183.40.** The object exists unconditionally by counting. P=NP-specific is only that it is computable in E. A contradiction would need the opposing statement E ⊆ SIZE(2^{cn}), a circuit upper bound for all of E. No tool for it exists, and it is commonly conjectured false at least for small c (derandomization hypothesis). As the owner notes, the 2^{cn} lower bound does not conflict with the 2^{O(n)} running time.
- **Transfer to D_U fails at the same point as OBL-Ω.** Counter-witnesses D_U(x) ≠ M_t(x) require D_U values. Without a 2^{O(n)}-verifiable certificate for D_U (OBL-Ω), finding them is not an NP question. With OBL-Ω the contradiction follows directly (183.18) and halving is not needed.
- Status: 183.42 and its corollary PROVED. No contradiction. OBL-Ω OPEN.

## 31. Self-referential counter-witnesses for D_U (owner, 2026-11-30), checked

- **Lemma 183.43 (PROVED under P=NP; owner construction).** Fix 0 < c < 1 rational and s = 2^{cn}. Under P=NP there is a fixed machine M_i that, on x_t = ⟨i,y_t⟩ with y_t encoding t, recomputes the halving rounds r < t (Lemma 183.42) and outputs M_t(x_t). Its running time is L·poly(n,s,L) = 2^{O(n)} = o(τ_2(n)). By T171, D_U(x_t) = 1 − M_i(x_t) = b_t. Hence the 2^{O(n)}-constructible set H_n = {(x_t, D_U(x_t))}_{t<L} refutes every circuit of size ≤ 2^{cn}. In particular D_U at length n is not in SIZE(2^{cn}). The construction is not circular: rounds use only earlier labels, and agreement with D_U follows from its definition. The index i exists by P=NP; it need not be known.
- **Filter 183.40.** Passed (P=NP-specific running time).
- **Opposing bound needed for a contradiction.** D_U ∈ SIZE(2^{cn}) at length n, or a time bound for D_U. Neither is available: trivially D_U ∈ SIZE(2^n/n), which is consistent. The time hierarchy gives D_U ∉ E anyway, and 183.43 is a further P=NP consequence of the same kind as 183.37/183.38.
- **Transfer to further inputs (owner's question for Mission 22; answered, PROVED).**
  - (i) Any completion rule realisable as a circuit of size ≤ 2^{cn} that predicts D_U errs on H_n, by 183.43 itself. Self-completion by small rules fails even on the selected inputs.
  - (ii) Inputs ⟨j,y⟩ with j ≠ i: D_U(⟨j,y⟩) = ¬M_j(⟨j,y⟩) within τ_2. H_n says nothing about M_j unless M_j is related to M_i. No general transfer exists; any transfer must come from a law relating different machines, i.e. from simulating them, which is the OBL-Ω problem again.
  - (iii) Consistency with OBL-Ω: OBL-Ω uses per-input certificates u(x) of size 2^{Cn}, not a global circuit for D_U. So 183.43 does not exclude OBL-Ω, nor does it support it.
- Status: 183.43 PROVED under P=NP; transfer statements (i)–(iii) PROVED. No contradiction. OBL-Ω OPEN.

## 32. Weakened temporal requirement: diagonal inputs, B(n) = 2^{o(n^2)} (owner, 2026-11-30), checked

- **Owner's claim (W).** Let V be uniform and sound for D_U with certificate and verification bound B(n) = 2^{o(n^2)}. Suppose that for every index i, on infinitely many n, D_U(x_{i,n}) = 1 implies ∃u∀j∃v V(x_{i,n},u,j,v) = 1. Then P=NP yields a contradiction.
- **Proof check: PROVED.**
  - Under P=NP, padding gives Σ3-TIME(B) ⊆ DTIME(B^a) for a fixed a. This yields M_k with running time B^a = 2^{o(n^2)}, which is o(τ_2), including the simulation overhead for fixed k.
  - T171 gives D_U(x_{k,n}) = 1 − M_k(x_{k,n}).
  - Soundness gives M_k ≤ D_U.
  - (W) at index k, on infinitely many n, gives D_U ≤ M_k.
  - Together M_k = 1 − M_k, a contradiction.
  - The completeness requirement is needed only for index k; "for every i" is merely a sufficient formulation.
- **Lemma 183.45 (what (W) demands at index k; PROVED).**
  - On x_{k,n}, D_U only simulates M_k, which halts after T := B^a steps, and flips the result.
  - (W) at index k is therefore equivalent to the following: the run of M_k on x_{k,n}, of length B^a, has a Σ3 certificate with verification time B.
  - So (W) is a fixed-factor alternation speedup DTIME(T) → Σ3-TIME(T^{1/a}), where a is the exponent of the hypothesized Σ3 solver. The speedup is needed exactly for the computation of that solver.
  - The trivial certificate (the full history) has size B^a > B. That is the hierarchy fixed point again: enlarging B enlarges M_k's running time in step.
- **Lemma 183.46 (classification; PROVED, with the cited known facts NOT REVIEWED here).**
  - (i) Without a space bound, the only unconditionally known alternation speedup for deterministic time is DTIME(n) ⊆ Σ4-TIME(n/log* n) (Paul–Pippenger–Szemerédi–Trotter, multitape). That is far from a polynomial factor.
  - (ii) For S-space-bounded runs, Σ_k speedups of the form DTISP(T,S) ⊆ Σ_k-TIME((T·S^{k−1})^{1/k}·polylog) are known (Kannan/Nepomnjaščiĭ type).
  - Under P=NP, collapsing back costs an exponent a_k that grows with k. The combination is exactly the alternation-trading framework of time-space lower bounds (Fortnow; Williams). That framework yields contradictions only for algorithms with space n^{o(1)}. Its known limit is c < 2cos(π/7) for SAT ∉ DTISP(n^c, n^{o(1)}) (Williams; Buss–Williams, limits of the method).
  - The P=NP solver M_k has no proved space bound below its time bound. So (W) is not obtainable from existing alternation-trading tools.
  - (iii) Relativization: relative to TQBF, P = NP. So (W) is false relative to TQBF (otherwise the contradiction would relativize). Any proof of (W) must therefore be non-relativizing, as in 183.6.
- **Filter 183.40.** (W) opposes the resource "Σ3 certificate size" with the P=NP slowdown exponent a. Both sides concern the same resource (time). Passed.
- **Status.**
  - Reduction (W) ⇒ contradiction: PROVED.
  - (W) itself: OPEN. It is strictly weaker than OBL-Ω (2^{Cn}, all inputs).
  - The only remaining gap: a Σ3 speedup by the factor a for the run of the hypothesized Σ3 solver on its own diagonal input.
  - Existing constructive witnesses (183.37–183.43) give no time speedup. They produce existence, not shorter verification of a given run. Their reuse helps only if they yield a structural property of M_k (space, locality, low degree) that enables a speedup of the form 183.46(ii).

## 33. Checkpoint certificates and the time-space condition a + σ < 2 (owner, 2026-11-30), checked

- **Correction to 183.46(ii).** The sentence that alternation trading yields contradictions "only for space n^{o(1)}" is too narrow. Buss–Williams also treat space n^ε for 0 < ε < 1, with weaker exponents. The bound 2cos(π/7) is the limit of a proof method (for subpolynomial space), not a general mathematical obstacle.
- **Lemma 183.47 (checkpoint certificate; PROVED, classical).**
  - Take a run of length T with configurations of size S. A Σ2 certificate consists of b checkpoints, and a universal branch checks one segment of length T/b.
  - Cost: Õ(bS + T/b). With b ≍ √(T/S) this gives Õ(√(TS)).
  - For the solver M_k with T = B^a and S = B^σ, this is ≤ B^{(a+σ)/2 + o(1)}. Hence a + σ < 2 suffices for (W) at index k.
- **Lemma 183.48 (the condition is unconditionally excluded; PROVED).**
  - Suppose any Σ2 solver satisfies Σ2-TIME(n) ⊆ DTISP(n^a, n^σ) with a + σ < 2.
  - By padding, Σ2-TIME(n^c) ⊆ DTISP(n^{ac}, n^{σc}).
  - By 183.47 this is ⊆ Σ2-TIME(n^{c(a+σ)/2 + o(1)}). That contradicts the Σ2 time hierarchy.
  - This does not use P=NP. So the hypothesis of 183.47 is false for every Σ2 solver, whether or not P=NP holds. This is the classical time-space lower bound Σ2-TIME(n) ⊄ DTISP(n^a, n^σ) for a + σ < 2.
- **Consequence.**
  - Under P=NP, the solver necessarily has T·S ≥ B^{2−o(1)}. The checkpoint route therefore cannot by itself close (W).
  - Filter 183.40 is failed in this form: the contradiction comes from the hypothesis a + σ < 2 alone, not from a P=NP-specific resource.
  - What is needed instead is a certificate format that beats √(TS) for the specific run of M_k, i.e. a Σ2/Σ3 speedup exploiting structure beyond time and space (algebraic self-completion, reachable tensor rank T138 (o), temporal boundary states T177–T180).
  - Any such format must also beat the generic bound. Otherwise 183.48 applies to it verbatim.
- **Williams (STOC 2025): DTIME(T) ⊆ DSPACE(√(T log T)).** Correctly cited by the owner; NOT REVIEWED here. The simulation does not preserve time, so σ = a/2 must not be substituted into 183.47. Agreed.
- Status: 183.47 and 183.48 PROVED. (W) OPEN. No contradiction.

## 34. Alternation speedup (Li–Tell), quantifier-elimination cost, shared range-avoidance counter-witnesses (owner deep research, 2026-11-30), checked

- **External claims: NOT REVIEWED; not used as premises.** Li–Tell ECCC TR26-233 rev. 1 (Thm 1.4: E ⊆ ∩_ε ∪_k Σ_k-TIME(2^{εn}) under hardness of range avoidance), Sibgatullin–Williams 2026, the OpenAI one-tape T^{2/5}-space preprint and Williams 2025 are recorded as references only.
- **Lemma 183.49 (cost of k-block elimination; PROVED under P=NP).**
  - Let a be the exponent of the NP solver. Oracle queries cost poly in the query length. Inductively Σ_k-TIME(B) ⊆ DTIME(B^{a_k}) with a_1 = a and a_k ≤ a(1 + a_{k−1}) + O(1). So a_k = Θ(a^k) for a > 1.
  - The owner's bound B^{a^k} is the leading term. For a = 2: a_3 ≤ 14, so the critical ε is about 1/14, not 1/8. The exact constant depends on the solver.
  - Consequence (PROVED): suppose for some ε a language L ∈ E (padded: D_U) lies in Σ_k-TIME(2^{εn}) with ε·a_k < 1 minus slack. Then P=NP contradicts the time hierarchy.
  - Hence, under P=NP, any family of simulations E ⊆ Σ_{k(ε)}-TIME(2^{εn}) must satisfy ε·a_{k(ε)} ≥ 1 − o(1), i.e. k(ε) ≥ log(1/ε)/log a − O(1). This confirms the owner's necessary condition.
  - A bounded k(ε) would give the contradiction. Li–Tell (as reported) allow k to depend on ε.
- **Lemma 183.50 (shared counter-witness; PROVED).** Owner's construction: ℓ = n^{ε²}, m = n^ε, all machines with descriptions ≤ log₂ n bits, clock n^d.
  - Unconditional: |Q_d(x)| ≤ 2n·2^ℓ < 2^m for large n. Hence a shared z ∉ Q_d(x) exists.
  - Under P=NP: z is found by bitwise self-reduction on the Σ2 predicate "∃ completion ∀ i,u", in time n^{O(a·d)}.
  - This is the range-avoidance form of 183.37 (hard tables).
- **Lemma 183.51 (the quantifier pair in §7 is consistent unconditionally; PROVED).**
  - (i) ∀d ∃A_d: A_d avoids all uniform families of time ≤ n^d (183.50, under P=NP).
  - (ii) ∀A of time n^d ∃ a uniform family C of time n^{d+O(1)} on which A fails on every instance. Take C_x(u) := A(x) for all u; then A(x) ∈ Im(C_x). Unconditional, trivial.
  - So "∀A ∃C with higher exponent" is always true and "∀d ∃A_d" holds under P=NP; the two do not conflict. The time-exponent mismatch is a hierarchy fact, not a source of contradiction.
  - Hence the owner's paraphrase of the revised Li–Tell hypothesis cannot be the complete hypothesis, since it would be satisfied trivially and Thm 1.4 would hold unconditionally. The original wording must be checked for an extra condition (e.g. stretch, time relation between A and C, or the a.e./i.o. quantifier) before any use.
- **§8 (polynomial identity via a counter-witness).** A nonzero polynomial p − q of degree ≤ d has ≤ d roots (univariate) or root fraction ≤ d/|F| (Schwartz–Zippel). This is correct and classical. As the owner notes, the cost moves to accessing p, q. No new claim.
- **Filter 183.40.**
  - 183.49 is passed: the opposing resource is time and the exponent a_k is P=NP-specific.
  - 183.51 shows that the range-avoidance timeline adds no resource beyond 183.37/183.43.
- **Status.** 183.49–183.51 PROVED. Bounded k(ε) for D_U: OPEN (this is (W) with k free). No contradiction.

## 35. Locally decodable boundary-state certificates (owner, 2026-11-30), checked

- **§1–2 (Kolmogorov, rank, state count): PROVED, agreed.**
  - K(H_{D_U,x}) ≤ n + O(log n). The real obstacle is time-bounded local access, not incompressibility.
  - log₂ q ≤ h. log₂ h coordinates suffice only to identify an atom of a pattern algebra, not a general element. This corrects my Mission-23 wording ("log h coordinates") to: an atom index of log₂ h bits; general states may need up to h bits.
- **Lemma 183.52 (local certificate; PROVED).**
  - Model: a 1D local transition rule. A multitape TM is simulated in real time by shifting each tape track so that the heads stay at cell 0.
  - Let w_j be the boundary states at t_j = jℓ, of length c, with a decoder D (description size A) with z_{t_j}(p) = D(w_j, p) in time d.
  - Witness: ∃(D, w_0..w_b). Universal check: ∀(j,p), D(w_{j+1},p) equals the result of ℓ local steps from D(w_j, p−ℓ..p+ℓ). In addition, w_0 must decode to the true initial state at every p, and w_b to the claimed output.
  - Soundness by induction over j: every decoded boundary state equals the true configuration.
  - Cost: Õ(A + Tc/ℓ + ℓd + ℓ²). With T = B^a, c = B^γ, d = B^η, ℓ = B^β, a suitable β exists iff a + γ − 1 < min(1/2, 1 − η), and in addition A ≤ B.
  - The condition is correctly derived.
- **Lemma 183.53 (uniform version excluded unconditionally; PROVED).**
  - Suppose some Σ2 solver M had such certificates on all runs (or on all runs on tally inputs) with exponents satisfying the condition. Accept and reject runs are certified alike (deterministic), so Σ2-TIME(n^c) ⊆ Σ2-TIME(n^{ce}) with e < 1. This contradicts the Σ2 time hierarchy (which also holds for tally languages).
  - So, as with 183.48, the uniform structural hypothesis fails for every solver without using P=NP (filter 183.40 not passed in uniform form).
  - The owner's precision is correct: 183.48/183.53 exclude only the uniform class version.
  - What remains is the run-specific version: M_k on its own diagonal inputs x_{k,n} on infinitely many n. That is exactly (W), now parametrised by (γ, η, A).
- **What the diagonal run would need.**
  - For a ≥ 1, boundary states of M_k's run on ⟨k, 0^n⟩ must have descriptions of size c < B^{1/2 − (a−1)}, locally decodable in time d < B^{1−β}.
  - At the same time this must be impossible uniformly (183.53). So the property must use what is specific to the diagonal run: a tally input with O(log n) description, and self-reference of M_k to its own verifier.
  - No such property is known. Plain Kolmogorov smallness (§1) does not suffice, because its decoder is the full simulation (η ≥ a).
- **Status.** 183.52 and 183.53 PROVED. Run-specific structural certificates for M_k: OPEN. No contradiction.

## 36. Mission 23 core results: selective space-time certification (Claude, 2026-11-30)

- **Theorem 183.54 (selective certificate, head model; PROVED).**
  - Setting: a deterministic multitape TM run of length T and space S. Boundary descriptions w_j (length c) at t_j = jℓ. A decoder D of description size A returns z_{t_j}(p) in time d. Addresses cost log S bits.
  - Existential part: (D, w_0..w_b), length A + (T/ℓ)·c.
  - Universal part: (j, p). Simulate ℓ steps from w_j, decoding each newly visited cell once: O(ℓ·(d + log S)). Then check that D(w_{j+1}, p) equals the simulated value at p, or equals D(w_j, p) if p was not visited. For j = 0 also check D(w_0, p) = initial cell. For j = b check the output.
  - Soundness: by induction on j, every decoded boundary state equals the true configuration. D is a fixed algorithm, so decoding consistency is automatic. Edge cells are blank-padded.
  - Cost Õ(A + Tc/ℓ + ℓd). Unlike the CA formulation of §35 there is no ℓ² term, because a TM changes ≤ 1 cell per tape per step.
  - With ℓ* = √(Tc/d) ≤ T: **B_cert = Õ(A + √(Tcd))**.
  - The classical case c = S, d = O(log S) gives Õ(√(TS)) (183.47). Selective reconstruction improves on checkpointing exactly when c·d < S, up to polylog factors, and A < √(TS).
- **Piecewise optimum for the local CA model of §35 (PROVED).** Minimise f(ℓ) = Tc/ℓ + ℓd + ℓ².
  - If d³ ≥ Tc: ℓ = √(Tc/d) and f = Θ(√(Tcd)) (the ℓd term dominates).
  - If d³ ≤ Tc: ℓ = (Tc)^{1/3} and f = Θ((Tc)^{2/3}) (the ℓ² term dominates).
  - The Tc/ℓ term always balances against the larger of the other two. The head model removes the second regime.
- **Exponent form.** With T = B^a, c = B^γ, d = B^η:
  - Head model: B_cert ≤ B^{1−Ω(1)} iff a + γ + η < 2 and A ≤ B^{1−Ω(1)}. Strict inequalities are needed because of polylog factors; at equality the bound fails by a polylog factor.
  - The owner's CA condition a + γ − 1 < min(1/2, 1 − η) is correct for that model and strictly stronger. The second constraint, a + γ < 3/2, is an artefact of the ℓ² term.
  - Answer to §8 of the mission: the ℓ² term disappears for TM runs. Below ℓ·d no further improvement is possible in general, since ℓ steps can visit ℓ distinct cells, each needing a decode.
- **Lemma 183.55 (uniform exclusion, sharpened; PROVED).** For every Σ2 solver, a + γ + η < 2 cannot hold on all runs (nor on all tally-input runs). The argument is that of 183.53: the Σ2 time hierarchy. This contains 183.48 (γ = σ, η = 0) and 183.53.
- **Lemma 183.56 (forced property under P=NP; PROVED).**
  - Under P=NP, for all but finitely many n, the run of M_k on x_{k,n} has **no** selective certificate with A + √(Tcd) ≤ B (otherwise T183 §32 gives the contradiction).
  - Hence c·d ≥ B^{2−a}/polylog for every decoder scheme with A ≤ B on these runs.
  - This is a P=NP-forced structural incompressibility of the solver's own diagonal runs: resource time-bounded local decodability, passing filter 183.40.
  - A contradiction needs the opposite bound on the same runs: c·d < B^{2−a}. That is OPEN.
- **Lemma 183.57 (relativisation; PROVED).**
  - The certificate scheme of 183.54 relativises: oracle queries are recorded in the run and checked by a query in the universal branch.
  - Relative to TQBF, P = NP and 183.56 holds relative to the oracle. So any proof that M_k's diagonal runs are selectively compressible must be non-relativising.
- **Stress tests.**
  - (a) Long XOR accumulator / linear CA (rule 90): z_t(p) = Σ_i [binom(t, (p−i+t)/2) odd]·x_i by Lucas. So c = n and d = Õ(n) for every t. These histories are maximally selectively compressible (exact check: 200 random instances, n ≤ 8, T ≤ 40, all cells of all steps).
    - This is consistent with 183.55: linear local rules cannot simulate a Σ2 solver.
    - Structural mechanism identified: linearity, i.e. a closed-form transfer operator with a locally computable kernel.
  - (b) Point indicators, OR-dense ANFs, independent tensor factors: the decoder must output a point-dependent value. These require c ≥ log of the number of reachable configurations (§35, log₂ q ≤ h), i.e. no gain without a small reachable set.
  - (c) Exact-One-correlated factors (T138 (o)): reachable dimension m gives c ≤ m coordinates. Decoding costs d = O(m·T_v), so the gain is c·d = O(m²T_v) against S. This is effective only when m²T_v < S.
  - (d) High-complexity history with simple acceptance: Σ2 certificates for acceptance need not decode the history. But any sound certificate for a deterministic run's output is a certificate in the sense of 183.55, so the uniform bound applies regardless of format.
  - (e) Self-referential M_k: governed by 183.56 (forced incompressibility). (f) TQBF-relativised: 183.57.
- **Classification of corpus mechanisms by (c, d, A).**
  - Mechanisms that produce linear/closed-form transfer give small c·d: exact-one self-completion (T138), reachable tensor spaces (T138 (o)), observational rank quotients (T74–T76).
  - Mechanisms that produce only existence or search give nothing for c·d: 183.37–183.43 witnesses, range avoidance (183.50).
  - P=NP-specific resources (witness search) can **find** a compressed scheme if one exists. They give no bound on c·d. This is filter 183.40 again: finding ≠ existing.
- **Remaining unsupported inference (precise).** It is not known that the run of M_k on ⟨k, 0^n⟩ has a transfer structure (linear, low-rank or closed-form) with c·d < B^{2−a}. 183.56 shows that under P=NP it does not. A contradiction therefore requires proving, from P=NP, that it does.
- Status: 183.54–183.57 PROVED. Stress tests (a)–(f) done; (a) checked exactly. The closing direction is OPEN. No contradiction.

## 37. Shared space-time decoder and the diagonal self-reference (owner, 2026-11-30), checked

- **Correction to 183.52: the track-shifting claim is NOT PROVED.** The owner's objection holds. The shift direction is decided at the head and is not locally available at distant cells. So a real-time simulation of a multitape TM by a 1D CA does not follow from the argument given.
  - 183.52 remains valid for computations that are genuinely local CA runs.
  - The TM application is carried by 183.54 (head model) and 183.58, which do not use the CA simulation.
- **Lemma 183.58 (succinct space-time certificate; PROVED).**
  - Dec(u, t, p) returns Q(t), H_j(t), Z_j(t, p), each in time d.
  - R checks, for universal (t, j, p): the initial state; that the states and head positions are valid; Q(t+1) and H_j(t+1) via Δ applied to the decoded symbols s_j(t) = Z_j(t, H_j(t)); Z_j(t+1, p) = w_j if p = H_j(t), else Z_j(t, p); halted runs repeat their final state; the final decision.
  - Soundness: by induction on t, Dec equals the true run.
  - Cost: Õ(|u| + k·d + log T). This is the T/ℓ-free form of 183.54.
  - The uniform version over all runs of a Σ2 solver is excluded unconditionally (as in 183.55).
- **Lemma 183.59 (diagonal local-complexity separation; PROVED under P=NP).**
  - Take B = 2^{⌈n^{3/2}⌉} and M_k := the P=NP solver for E(x) = [∃u with |u| ≤ B and d ≤ B certifying non-acceptance of the addressed machine within τ_2].
  - Then on x_{k,n}: E ≤ D_U = 1 − M_k = 1 − E. So E = 0 and D_U(x_{k,n}) = 1.
  - Hence K_lok(H_{k,n}) > B for all large n, while K(H_{k,n}) = O(log n) and K_lok(H_{k,n}) ≤ Õ(B^{a'}) (the history as a table).
  - This is the format-specific form of 183.56. It relativises (it holds relative to TQBF), so it is a forced property, not a contradiction source.
- **Lemma 183.60 (format independence; PROVED).**
  - The same argument applies verbatim to every uniform sound verifier V with budget B = 2^{o(n^2)} and a fixed number of quantifier blocks. This covers reconstruction formats Dec(u, t, p), relational formats Proof(u, j), and algebraic or witness-based formats.
  - Under P=NP, V is incomplete on the diagonal inputs of its own solver M_{k_V} for all large n.
  - So passing from state reconstruction to "acceptance-relevant relations" (owner §7–8) does not escape the self-reference. For every format, completeness on its own diagonal is exactly (W) for that format, and proving it refutes P=NP.
  - No choice of certificate format turns the remaining gap into a weaker statement. The gap is P≠NP-strength in every format (consistent with filter 183.40: a format change is not a new resource).
- **Consequence for the research line.**
  - The lossless reconstruction strategy is closed in the strong sense: under P=NP it provably fails on the diagonal run (183.59).
  - Relational certificates are not closed. Their completeness is equivalent in difficulty to the goal itself (183.60).
  - Progress therefore requires a property of M_k that follows from P=NP and forces completeness of some fixed V on M_k's diagonal. Format engineering alone cannot supply it.
- Status: 183.58–183.60 PROVED. The 183.52 CA simulation claim is downgraded to NOT PROVED. No contradiction.

## 38. Implicit relational doubling with one-sided residuals (owner, 2026-11-30), checked

- **§3 (exact composition): PROVED.**
  - For a given C_{k+1}, C_{k+1} = C_k ∘ C_k is Π2 (the combined formula ∀x,z,y ∃v is correct).
  - Searching for C_{k+1} of size ≤ s is Σ3. Under P=NP it is solvable in time poly(m, s).
  - No scan over all 2^m states is needed.
- **Lemma 183.61 (one-sided doubling certificate; PROVED).**
  - Conditions: R_0 ⊆ C_0 (with the acceptance bit kept permanently, so R_0 includes the halting self-loop); C_k ∘ C_k ⊆ C_{k+1}, i.e. E_k := C_k(x,y)·C_k(y,z)·(1 − C_{k+1}(x,z)) ≡ 0; and C_L(x_0, z)·A(z) ≡ 0.
  - By induction R_0^{2^k} ⊆ C_k, so these conditions prove non-acceptance within 2^L steps.
  - Form ∃(C_0..C_L) ∀(k,x,y,z). Size O(L·s·log(m+s)). Per-branch time poly(m, s) plus evaluation of R_0.
  - Sound. It is a Σ2 format, unlike the Σ3 exact version.
- **§6 (blow-up under P=NP): PROVED.** s_{k+1} ≤ (m + s_k)^a gives log s_L = O(a^L log(m + s_0)). P=NP gives no re-compression.
- **§7 (owner's theorem): PROVED.**
  - Under P=NP, uniform poly-size exact doubling circuits for all succinct transition relations up to level m exist iff P = PSPACE.
  - (⇐) needs only P = PSPACE. (⇒) uses P=NP for the Σ3 construction.
  - Supplement (PROVED, unconditional direction): if every succinct non-reachability instance had one-sided certificates (183.61) of poly size, then PSPACE ⊆ Σ2^P, since co-reachability is PSPACE-complete. Under P=NP this again gives P = PSPACE.
  - So uniform small one-sided certificates are also a P=PSPACE-strength assumption.
- **§9 (compatible projection): PROVED.**
  - If Φ(z) = Φ(z') implies Φ(F z) = Φ(F z') and A(z) = A(z'), then F̂ is well defined and Φ∘F^t = F̂^t∘Φ.
  - Cost caveat: checking compatibility universally over concrete states z, z' needs per-branch time ≥ the number of bits of z that Φ, F and A read. For non-local Φ this is ≥ S.
  - For M_k's diagonal run S can reach B^a > B, so Φ must read few concrete bits (local Φ). Otherwise the check alone exceeds the budget.
- **Lemma 183.62 (183.60 applied to the doubling format; PROVED).**
  - 183.61 is a uniform sound Σ2 verifier with budget L·s·polylog.
  - Take L = O(n²) and s with L·s ≤ B = 2^{o(n²)}, and let M_k be the P=NP solver for "∃ one-sided doubling certificate for non-acceptance of the addressed machine".
  - On x_{k,n}: E ≤ D_U = 1 − E, so E = 0.
  - Hence, under P=NP, for all large n there is no family C_0..C_L of size ≤ B satisfying the three residual conditions for M_k's own diagonal run, for any abstraction Φ whose compatibility check fits the budget.
  - So "construct sufficiently small relations for the concrete diagonal run" (owner §12) is not a weaker task. Proving such relations exist is (W) for this format, and its success would refute P=NP. It is not achievable by construction from P=NP, because under P=NP they provably do not exist.
- **External references (NOT REVIEWED here):** Burch et al. 1992; Clarke–Grumberg–Jha–Lu–Veith (CEGAR) 2000; McMillan 2003; Bradley (IC3) 2011; Nickelsen–Tantau 2002. These are recorded as method sources. Their invariants carry no general size guarantee, consistent with §7.
- Status: 183.61 and 183.62 and the §7 supplement PROVED. No contradiction. The doubling format is closed in the same sense as 183.59: under P=NP it is incomplete on its own diagonal.

## 39. Memory as an observable: state count, bit changes, acceptance-relevant changes (owner, 2026-11-30), checked

- **Lemma 183.63 (PROVED).**
  - (i) q ≤ min{T+1, 2^S}, so the time index gives c = ⌈log₂(T+1)⌉ = O(n²) bits. Decoding a state from its index requires simulation (η ≥ a). This is the same situation as the Kolmogorov case of §35.
  - (ii) z_T = z_0 ⊕ ⊕_t Δ_t and w^T z_T = w^T z_0 + Σ_t w^T Δ_t: correct, a telescoping identity valid for every dynamics. Each term w^T Δ_t = w^T(F(z_t) ⊕ z_t) is a nonlinear function of z_t, so the identity itself compresses nothing.
  - (iii) For w = the permanent acceptance bit, {t : w^T Δ_t = 1} has at most one element. Showing that it is empty is exactly non-acceptance. Any certificate of that emptiness within budget B is a sound verifier format, so 183.60 applies: under P=NP it is incomplete on its own diagonal.
  - (iv) Causal relevance: in a TM run, step t's control state depends on step t−1's. So the causal past of the final decision contains all T steps. "Relevant changes" in the causal sense cannot be thinned below T. Eliminating any of them needs semantic or algebraic cancellation, which is again a certificate.
  - (v) Speed of determining the relevant changes is not the bottleneck. Under P=NP, M_k(x_{k,n}) is computed in B^a = 2^{O(n^{3/2})} ≪ τ_2 anyway. The obstruction is a certificate of size and time ≤ B, which 183.59/183.60 exclude on the diagonal.
- **What remains meaningful from this line.** A linear observation w with few relevant steps is useful only if those steps can be located by a sound sub-B certificate. That is the format question, settled negatively on the diagonal under P=NP.
- Status: (i)–(v) PROVED. No contradiction.

## 40. Inductive circuit invariants; the one-bit invariant with hard inductivity (owner, 2026-11-30), checked

- **§1 corrections: agreed.**
  - D_U simulates a deterministic machine, so there is one actual path and a correct history certifies both acceptance and non-acceptance.
  - Tseitin contradictions are refuted by summing the F₂ equations (0 = 1). Their hardness concerns resolution and PC over other characteristics, not the linear representation.
- **Lemma 183.64 (invariant certificate; PROVED).**
  - Conditions: I(z_0) = 1, I(z)·(1 − I(F z)) = 0, I(z)·A(z) = 0 for all z.
  - Checking a given I is coNP in S. Searching for |I| ≤ s is Σ2. Under P=NP it takes time poly(S, |F|, |A|, s).
  - The three counter-witness types are correct.
- **Example 183.64a (owner; PROVED).**
  - The counter machine y' = y + 1 mod 2^N, a' = a ∨ Q_N(y) runs for 2^N steps.
  - If Q_N is unsatisfiable, I = 1 + a (one bit, degree 1) is inductive.
  - Inductivity is exactly ∀y Q_N(y) = 0, whose PC refutation needs degree Ω(N) (T138, unconditional).
  - So invariant size s, semantic check V and formal proof length L are independent. Under P=NP the check V is in P; that gives no short PC proof (consistent with the owner rule against such transfers).
- **Owner's theorem (§5): PROVED.**
  - Under P=NP: uniform poly-size inductive invariants for all safe succinct systems ⇔ P = PSPACE.
  - Unconditionally, the existence direction implies PSPACE ⊆ Σ2^P. This is the invariant form of the §38 supplement.
- **Lemma 183.65 (diagonal application; PROVED).**
  - In the Σ2 architecture the semantic check V is absorbed by the universal quantifier. Per branch, only the evaluation of I, F, A on one state z counts, costing poly(S_z, s).
  - The formal proof length L plays no role in the diagonal argument. Only s and the per-branch evaluation cost matter.
  - The invariant format is a sound Σ2 verifier, so 183.60 applies. Under P=NP, for all large n, M_k's own diagonal run has no inductive invariant I with s + poly-evaluation cost ≤ B (for the format's own solver M_k).
  - Corollary: if that run used space S ≤ B^{o(1)}, every inductive invariant of it, including the reachable-set predicate, would need circuit size > B^{1−o(1)}. This is consistent with the trivial upper bound T·S = B^{a+o(1)}.
- **Classification.** In the Ein-Bit example the complexity sits in V. On the diagonal under P=NP it is forced into s (183.65). The four-resource view (S, s, V, L) localises the obstruction: for D_U only s and per-branch evaluation are relevant.
- **External references (NOT REVIEWED):** Feldman et al. 2020/2021; Feldman–Shoham 2022; Bradley 2011. The fence condition is recorded as a candidate structural criterion. It gives no existence guarantee.
- Status: 183.64, 183.64a and 183.65 and the §5 theorem PROVED. No contradiction.

## 41. Families of formats, reflection chain, formally certified verifiers (owner, 2026-11-30), checked

- **Correction to 183.63 (accepted).**
  - (i) "Decoding from the time index requires simulation (η ≥ a)" is only an upper-bound statement. A lower bound on η must be proved separately. On the diagonal under P=NP it is supplied by 183.59 (K_lok > B); for general runs it is not known.
  - (iv) The causal chain through all T steps is a syntactic dependency, not a lower bound on certification or decoding (rule 90, XOR chains: §36).
- **Lemma 183.66 (format families; PROVED).**
  - For any finite or uniformly described family V_1..V_m of sound verifiers with bounded quantifier depth and joint budget 2^{o(n²)}, E_* = ∨E_i is again one sound format.
  - By 183.60, under P=NP, E_i(x_{*,n}) = 0 for all i on the diagonal of the joint solver M_*.
  - Combining mechanisms therefore never escapes the diagonal.
- **Lemma 183.67 (constant decision vs. certificate; PROVED under P=NP).**
  - D_U restricted to {x_{k,n}} is eventually constant 1 (size O(1)), while K_lok(H_{k,n}) > B.
  - The two bounds concern different objects: the decision value and the certificate or history. They do not conflict.
- **Lemma 183.68 (reflection chain never closes; PROVED under P=NP).**
  - (i) Inside the reductio, V' := V ∨ [x = x_{k,n}, n ≥ n_0] is sound. Its solver M_{k'} has a new diagonal with E'(x_{k',n}) = 0. Each step closes the old gap and opens a new one.
  - (ii) The limit fails. Let V^ω accept x_{j,n} for every solver j of the chain, including its own index (by the recursion theorem). Then V^ω accepts its own diagonal x_{ω,n}, so E^ω(x_{ω,n}) = 1, M_ω(x_{ω,n}) = 1 and D_U(x_{ω,n}) = 0. So V^ω is unsound.
  - A sound verifier can include all earlier diagonals, never its own. This is the resource-bounded analogue of Löb/Gödel II.
- **Lemma 183.69 (formally certified meta-verifier; PROVED, conditional on the soundness of F).**
  - Let the meta-verifier accept (V, π, w) where π is an F-proof of ∀x(E_V(x) ⇒ D_U(x)) and w is a V-certificate, all within budget. It is sound if F is sound, so 183.60 applies.
  - Under P=NP, all F-certified formats fail simultaneously on the meta-solver's diagonal.
  - The meta-verifier's own soundness is a reflection principle for F. By Gödel II it is not F-provable in general, so it is not itself among its formats. This is consistent with 183.68.
- **Meta-consequence for the certificate route.**
  - Every route of the form "certificate completeness on the diagonal" is, under P=NP, provably false for each fixed sound format and family (183.60, 183.66, 183.69).
  - It cannot be repaired by adding derived truths (183.68).
  - A contradiction must therefore come from a source that is not a sound verifier with sub-diagonal budget, i.e. not from certificate completeness at all.
- **External references (NOT REVIEWED here):** Korten–Santhanam CCC 2025 (constructing time-bounded random strings); Liu–Pass (local time-bounded compression); Pudlák (consistency and complexity of computations; incompleteness in the finite domain); Pudlák (reflection principles, propositional proof systems, theories). They are recorded as context for 183.67–183.69.
- Status: 183.66–183.69 PROVED (183.69 conditional on the soundness of F). No contradiction.

## 42. Structural candidates for M_k: space, depth, periodic affine dynamics (owner, 2026-11-30), checked

- **Literature (owner corrections accepted; NOT REVIEWED here).**
  - Pudlák's strong finite-consistency statements and Krajíček's hard-generator statements are conjectures. Korten–Santhanam rest on hardness assumptions. None is used as a premise.
  - New circuit-bound claims (ECCC TR26-313; OpenAI/Anthropic VP ≠ VNP preprints of 23/24 Nov 2026) are recorded only. They would not give P ≠ NP and are not used.
  - Williams' NEXP ⊄ ACC^0 is an unconditional theorem.
- **Lemma 183.70 (space; PROVED under P=NP).**
  - The simulation decoder gives K_lok(H) ≤ Õ(T_h). So 183.59 forces T_h > B/polylog, and with T_h ≤ 2^{S_eff}, S_eff ≥ log₂ B − O(log log B) = n^{3/2} − O(log n).
  - This is correct but weak: it is the trivial T ≤ 2^S bound applied to a run forced to be longer than B.
- **Lemma 183.71 (depth decoder; PROVED).** A uniformly addressable circuit family of depth D, fan-in f and gate-access cost g gives single-bit access in O(g·f^D). For binary gates this fits the budget if g·2^D = o(B).
- **Lemma 183.72 (periodic affine decoder; PROVED).**
  - For v_{t+1} = A_t v_t + b_t with homogenised matrices M_t of period p: v_T = (M_{r−1}⋯M_0)·P^q·v_0 with P = M_{p−1}⋯M_0 and T = qp + r. Correct, including the order of the factors.
  - Cost O((p + log T)·h^ω) instead of h³. The condition becomes π + ωρ < 1, slightly weaker than the owner's π + 3ρ < 1.
  - Periodicity of the transition law, not of the states, is the right notion, since terminating runs never repeat states.
- **Lemma 183.73 (all three candidates excluded on the diagonal; PROVED under P=NP).**
  - Each candidate, if it describes the full history within budget, is a decoder in the sense of 183.58, with description u = (circuit/matrices/basis) and query time ≤ B. Its correctness is checked by the local identities of 183.58. So 183.59 excludes it on M_k's diagonal for all large n.
  - If instead it describes only an acceptance-relevant observation, its consistency with the machine transition is a universal local check. It is then an invariant or decoder format, and 183.60/183.65 exclude it.
  - Hence the owner's target ("eliminate the nonlinear parts by exact-one relations so that a small recursively composable algebra remains") is, for the diagonal run of the corresponding format's solver, provably false under P=NP. This holds whenever that algebra's correctness can be checked within budget, which is the case for affine laws checked step by step.
  - The candidates are not wrong as mechanisms. Rule 90 and exact-one examples have them. But P=NP forces their absence exactly where the contradiction would need them.
- **Consequence.** Every structural property considered so far (space, depth, affine periodicity, invariants, decoders, relational doubling) is budget-checkable. So it falls under 183.60/183.66 on the diagonal of its own solver. Consistent with §41: the contradiction cannot come from such a property.
- Status: 183.70–183.73 PROVED. No contradiction.

## 43. Exponent chain decided; Williams transfer under P=NP (owner, 2026-11-30), checked

- **Correction of §41 ("meta-consequence") and §42 (owner; accepted).**
  - 183.60/183.66/183.69 prove incompleteness under P=NP. They do not exclude certificate completeness as a proof route.
  - Correct statement: deriving completeness on the diagonal from P=NP is equivalent to deriving ⊥ from P=NP. The forward direction uses 183.60; the backward direction is ex falso.
  - So the route is a reformulation of the goal, not a reduction of it. It is not ruled out. The wording "cannot come from" in §41 and in Remark 6AD.66 is withdrawn.
- **Lemma 183.74 (constant-exponent reflection chain; PROVED under P=NP).**
  - Let E_j = E_0 ∨ ∨_{i<j} 1_{H_i}, where H_i is the diagonal family of M_i above its fixed threshold length. M_j tests membership in H_0..H_{j−1} in time C_j·n, then runs M_0.
  - So T_{M_j} = O_j(B^a) with the same a for every fixed j.
  - The answer to the KOMBINATIONEN question of §42 is no: the chain does not force growing exponents. A uniform chain with j growing with n is not covered and not needed for this refutation.
  - The exponent-chain route is closed.
- **Lemma 183.75 (circuit consequence of P=NP; PROVED, known type).**
  - Directly: "∃ truth table f ∀ circuits C of size ≤ 2^n/(2n): C ≠ f", with the lexicographically first such f, is Δ3 over 2^n-size objects. So Δ3-E ⊄ SIZE(2^n/(2n)).
  - Under P=NP, padding gives Δ3-E ⊆ E, hence E ⊄ SIZE(2^n/(2n)). This is 183.37 in circuit language.
  - The owner's route via Williams' fast-SAT ⇒ lower-bound transfer gives the weaker E ⊄ P/poly. It is consistent with this but not needed.
  - No contradiction: the time hierarchy and these circuit bounds coexist under P=NP.
- **Williams (owner's reading of the original, NOT REVIEWED here).**
  - The scheme is: fast SAT for a restricted class, plus succinct witnesses assumed small, plus the hierarchy, giving a lower bound.
  - Under P=NP the SAT side is free. The missing side is the existence of small witnesses for the exponential computation. On the diagonal this is exactly what 183.59/183.73 force to fail.
  - So the Williams architecture under P=NP turns into a circuit lower bound for E, not into a contradiction.
- **State of the gap (unchanged, stated precisely).** A time speedup D_U ∈ DTIME(2^{o(n²)}), or an equivalent statement, must be derived from P=NP. Every budget-checkable structural route to it is, under P=NP, false on its own diagonal. A derivation must therefore prove such a property from P=NP, i.e. derive ⊥. No reduction of this step is known.
- Status: 183.74 and 183.75 PROVED. The §41 wording is corrected. No contradiction.
- **Addendum to 183.74 (owner; PROVED).** Since C_j·n ≤ C·B(n)^a for n ≥ n_j, T_j(n) ≤ 2C·B(n)^a. This holds with the same exponent and the same constant for every fixed j; only the threshold n_j depends on j.
- **Correction to 183.73 and to the §42/§43 KOMBINATIONEN lines (owner; accepted).**
  - "Only properties whose verification costs more than B remain" does not follow.
  - 183.73 shows that P=NP excludes each budget-checkable structure on its own diagonal. It does not show that deriving such a structure from P=NP is impossible as a strategy: that derivation would be the contradiction itself.
  - Correct reading: the derivation contains the whole difficulty. It is not excluded.
