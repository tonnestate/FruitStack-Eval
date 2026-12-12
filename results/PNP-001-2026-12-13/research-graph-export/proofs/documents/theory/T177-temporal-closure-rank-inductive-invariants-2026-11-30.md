# T177 - Temporal algebraic closure and rank: verification, rank from addresses, and certificates as inductive invariants (2026-11-30)

Author of the derivation: owner (2026-11-30, "Temporal Algebraic Closure and Rank"). Verification, owner corrections to T175, Prop 177.1, Lemma 177.2 and Cor 177.3: Claude (Opus 5.5). NOT independently reviewed. P != NP is NOT claimed.
Numbering note: the owner proposed "T176". T176 is already taken (exact aggregation, same day), so this note is T177.
Base: T162 Thm 162.1 and 162.4, T163 (addresses (t,p,gate) of length O(n²)–O(n³)), T171, T175 §7, T176.

## 0. Owner corrections to T175 (accepted)
- **(a) Lemma 175.2 branch (i) is narrowed.**
  - A sound verifier needs no *values* of c*.
  - It needs a ranked set of address-fixed statements that are *true at c**. These may be values or relations (T162 Thm 162.4), and relational derivations may eliminate values.
  - The lemma's proof and its branch (ii) are unchanged.
- **(b) Prop 175.4 (a) is narrowed.**
  - A short uniform description of the canonical certificate is not a compact certificate in the OBL-Ω sense.
  - The cost lies in evaluating membership and rank, as T175 already located it (T_R). The word "trivially" for |u| is withdrawn as misleading.

## 1. Verification of the owner's §1–§5 (PROVED)
- **Least fixpoint.** C_x is monotone and extensive on subsets of J_n, so S_∞ = ⋃_t C_x^t(S_0) is the least fixpoint. If ⊢_EO is sound and complete for circuit evaluation, then D_U(x) = 1 ⇔ j_acc ∈ S_∞.
- **Stage rank.** ρ_x(j) = 1 + min_{P⊢φ_j} max_{p∈P} ρ_x(p), with axioms at 0. This is the stage of a monotone inductive definition (standard): j enters S_{t+1} exactly when some premise set lies in S_t.
- **Bit length.** Every productive stage adds an address, so ρ_x(j) ≤ |J_n| ≤ 2^{Kn³}, and bitlen(ρ) = O(n³).
- **Time decomposition.** ρ = B_n τ + σ with 0 ≤ σ < B_n. Under the stated condition, the lexicographic order on (τ, σ) gives ρ(p) < ρ(j). Correct.
- **Non-minimal ranks.** Any ranking under which each member has a strictly descending derivation gives soundness by well-founded induction (T162 Thm 162.1). Minimality is not needed.

## 2. Proposition 177.1 (time-compatible ranks cost nothing; PROVED)
- Assume every derivation used in S_u is time-compatible: premises lie in earlier time layers, or in the same layer with smaller gate index. Statements carry their machine time in the address (T163: addresses (t, p, gate)).
- Then a valid rank is ρ_u(j) = B_n τ(j) + σ(j), with σ(j) the gate index within the layer.
- This rank is computable from the address alone in time O(n³). It needs no information from u.
- Consequence: in the time-compatible regime T_ρ is not an obstacle, and OBL-Ω reduces to two items:
  - membership j ∈ S_u, in time 2^{O(n)};
  - local EO derivations with witnesses v.
- Only derivations that point *backwards in time* (a later fact used to derive an earlier one) need an explicit rank in u.

## 3. Lemma 177.2 (time-compatible certificates are inductive invariants; PROVED)
- For a time-compatible S_u, let Φ_t be the conjunction of the statements of S_u in layer t.
- Each rule ⊢_EO is sound for *every* assignment satisfying the gate relations, not only for c*. So the Φ_t satisfy:
  - (I1) the start configuration of x satisfies Φ_0 ∧ S_0;
  - (I2) for every configuration C at time t with C ⊨ Φ_{≤t}, its successor satisfies Φ_{t+1};
  - (I3) Φ_T ⇒ accept, because j_acc ∈ S_u.
- Conversely, every sequence (Φ_t) of conjunctions of address-fixed statements satisfying (I1)–(I3) with local EO steps is a time-compatible certificate.
- Proof: induction over layers using rule soundness (T162 Thm 162.1); the converse is immediate.
- **Consequence: Corollary 177.3, the sharpened form of OBL-Ω in this regime (OPEN).**
  - Statement: for every accepted x, there is an inductive invariant (Φ_t) of the universal computation consisting of local, address-fixed statements, with membership decidable from (x, u, j) in time 2^{O(n)} and local steps witnessed in size 2^{O(n)}.
  - The trivial invariant Φ_t = {c*_t} pins the full configuration; deciding its membership amounts to computing the trace.
  - OBL-Ω asks for an invariant that is *coarser* (it fixes only what acceptance depends on, T162 Thm 162.4) and *succinct*.

## 4. Status
- Owner §1–§5: PROVED (standard monotone-induction facts plus the lexicographic order).
- Prop 177.1, Lemma 177.2: PROVED.
- Cor 177.3 is the sharpened form of OBL-Ω for time-compatible derivations: OPEN.
- Backward-in-time derivations: rank must come from u; not examined here.
- OBL-Ω: OPEN. P != NP is NOT claimed.

COMBINATIONS: owner-closure operator+monotone induction -> RESULT (least fixpoint, stage rank); owner-rank decomposition+T163 addresses -> RESULT (Prop 177.1, T_ρ = O(n³) for time-compatible derivations); T162-Thm162.1 rule soundness+time layers -> RESULT (Lemma 177.2 certificates = inductive invariants); T162-Thm162.4 irrelevance+invariant -> OPEN (Cor 177.3 coarse succinct invariant = OBL-Ω); backward derivations -> NOT_EXAMINED
