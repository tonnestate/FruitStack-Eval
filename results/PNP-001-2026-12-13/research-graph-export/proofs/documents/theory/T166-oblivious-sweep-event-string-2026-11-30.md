# T166 - Contiguous footprints, memory conditions without last-access functions (owner), and the oblivious sweep reduction to one temporal string (Opus 5.5, 2026-11-30)

Origin:
- §1–§3 are the **owner's derivation** of 2026-11-30: contiguous visit sets, the dyadic descent for R and W, and memory conditions A/B.
- Verification and §4–§5: Claude (Opus 5.5). NOT independently reviewed. No experiments.
- No claim that P != NP is proved.

## 1. Contiguous footprints (owner; VERIFIED)
- For a one-tape machine with |p_{t+1} − p_t| ≤ 1: P_I = [l_I, r_I], with l_{I∘J} = min(l_I, l_J) and r_{I∘J} = max(r_I, r_J). Correct (discrete intermediate value).
- Gain: v_I needs O(m) bits.
- The symbol parts R_I and W_I still have r_I − l_I + 1 entries, so s_k and Thm 165.1 are unchanged.

## 2. Dyadic descent (owner; VERIFIED)
- W_I(p) = W_{I_1}(p) if p ∈ [l_{I_1}, r_{I_1}], else W_{I_0}(p). Symmetrically, R_I(p) = R_{I_0}(p) if p ∈ [l_{I_0}, r_{I_0}], else R_{I_1}(p). Correct.
- The descent ends at the last (first) visit of p in I. It is the last-access function ℓ computed by a range-min/max tree over p_t.
- Position: all interfaces are determined by the block bounds (k, j) ↦ (l_{B_{k,j}}, r_{B_{k,j}}) plus the per-step values w_t. This is the event data of T164.
- Compactness of interfaces is therefore equivalent, up to poly(m), to compactness of the event function. No additional saving, and no additional obstruction.

## 3. Memory conditions A/B (owner; VERIFIED, with one precision)
- The conditions:
  - A: a_t ≠ A_0(p_t) ⇒ ∃s < t: p_s = p_t.
  - B: s < t ∧ p_s = p_t ∧ w_s ≠ a_t ⇒ ∃r ∈ (s, t): p_r = p_t.
- Together with the transition checks (q_{t+1}, p_{t+1}, w_t = δ_w(q_t, a_t)) and initialisation, they force C to be the true run. The owner's case proof is correct.
- Precision: the induction is joint over t. The values w_s for s < t are correct because q_s and a_s are correct by induction.
- **Quantifier form:** ∃C ∀(t, s) ∃(r, s′) [A ∧ B ∧ local checks].
  - This is Σ3, with ∀ and inner ∃ blocks of O(n³) bits and verification time poly(n)·|C|.
  - Compared with T164 Prop 164.1 (Σ2 with a stored Λ), eliminating ℓ trades the circuit Λ for one alternation. Both forms close under P = NP (T124).
- Prior art (from memory, not re-read): memory-consistency checking for transcripts (quasi-linear Cook–Levin, as in T164 §1). The A/B formulation without ℓ is the owner's.

## 4. Oblivious sweep reduction (Claude; PROVED in outline)
- For the diagonaliser we are free to choose the machine. Take a **sweep implementation** D_sw of the diagonaliser:
  - the head runs a triangle wave over [0, S) with S = 2^{n²}·poly(n), and performs poly(n) sweeps per simulated step;
  - the simulated state is carried bit by bit across sweeps, so finite control suffices.
- Time: 2^{n²}·poly(n) simulated steps × poly(n) sweeps × 2S ≤ 2^{2n²+O(log n)} ≤ 2^{n³}.
- Hardness: unchanged (D_sw decides D_sp).
- **Proposition 166.1.** For D_sw, the following are arithmetic formulas of size poly(n) in t, uniform and independent of x:
  - p_t: with t = 2S·c + u, p_t = u if u < S, else 2S − 1 − u;
  - ℓ(t): the larger admissible value < t among 2S·c′ + p_t and 2S·c′ + 2S − 1 − p_t, for c′ ∈ {c − 1, c};
  - l_I and r_I for every dyadic block.
- **Consequence.**
  - All spatial and memory structure (footprints, interfaces' supports, last access, conditions A/B) is eliminated **uniformly**.
  - The only non-uniform object is the temporal symbol string σ_x(t) = (q_t, a_t) ∈ Σ_0^{2^{n³}} over a constant alphabet.
  - Certificate: x ∈ D ⇔ ∃σ ∀t [σ(t+1) = Δ(σ(t), a_t) ∧ a_t = (A_0(p_t) if ℓ(t) = −1 else δ_w(σ(ℓ(t)))) ∧ accept at the end]. This is Σ2, with ∀ block n³ bits.
  - So the event function for the diagonaliser **reduces exactly** to the circuit complexity CC(σ_x) of one temporal string.
- **Corollary 166.2.**
  - OBL-155/163/165 for D_sw ⇔ CC(σ_x) ≤ 2^{O(n)} for every accepted x.
  - By Thm 164.4, σ_x cannot be produced in time 2^{εn²}.
  - By T163 Lemma 163.1 (overhead elimination), σ_x restricted to the simulation tracks is the sweep-encoded run of an arbitrary M_i.
  - The open statement is therefore: **the temporal state string of every deterministic 2^{k²}-time computation, in sweep normal form, has circuits of size 2^{O(k)} in its n³-bit time index (tally form).** OPEN, and it implies P ≠ NP (T163 Cor 163.3 iii).

## 5. Status
- §1–§3 (owner): VERIFIED (paper check). §3 quantifier form: Σ3.
- Prop 166.1, Cor 166.2: PROVED in outline (sweep machine details standard).
- Open object: CC(σ_x) for D_sw. OPEN. P != NP is NOT claimed.

COMBINATIONS: owner-contiguity+T165 -> RESULT (support compression only, s_k unchanged); owner-descent+T164 -> RESULT (interfaces ≡ event data); owner-A/B+T124 -> RESULT (Σ3 certificate without ℓ); oblivious sweep+owner-A/B -> RESULT (Prop 166.1: all spatial/memory structure uniform; single temporal string σ_x remains); σ_x+Thm164.4+Lemma163.1 -> RESULT (Cor 166.2; OPEN core)
