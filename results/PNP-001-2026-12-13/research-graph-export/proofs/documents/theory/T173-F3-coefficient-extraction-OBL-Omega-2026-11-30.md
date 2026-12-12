# T173 - The F_3 coefficient extraction of the computation result (owner): verification and the verifier-class condition under OBL-Ω (Opus 5.5, 2026-11-30)

Origin:
- The owner's message of 2026-11-30 recovers the original algebra:
  - the blow-up kernel M = [[1,0],[0,1],[-1,-1]] with rank(M^{⊗k}) = 2^k;
  - Positive 1-in-3-SAT over F_3, with z = z_0 + Bλ and Q_G(λ) = ∏_i (z_{0,i} + (Bλ)_i − 2)²;
  - D(x) = Σ_λ z_o Q_G;
  - the extraction D(x) = (−1)^r [λ_1²…λ_r²] red(z_o Q_G).
- Verification and §2: Claude (Opus 5.5). NOT independently reviewed.
- Scope: OBL-Ω only. No claim that P != NP is proved.

## 1. Verification (paper check)
- **Blow-up kernel:** M has rank 2; rank is multiplicative under ⊗, so rank(M^{⊗k}) = 2^k. Correct.
- **Filter:** (z − 2)² = 1, 1, 0 for z = 0, 1, 2 in F_3. Correct.
  - Over F_3, Boolean solutions of a positive clause x + y + w ≡ 1 are exactly the exact-one assignments, since a Boolean sum of 4 is impossible. So Q_G is the indicator of the exact-one solutions inside the affine F_3 solution space.
- **Sum formula:** let B have full column rank (a basis), so λ ↦ z is injective. For a deterministic TEOSC computation with fixed inputs there is exactly one exact-one solution (T130 `gadget_unique`), so Σ_λ z_o Q_G = z_o(λ*) ∈ {0,1}. Correct; no cancellation is possible.
- **Extraction:**
  - Over F_3: Σ_a 1 = 0, Σ_a a = 0, Σ_a a² = −1.
  - After reduction modulo λ_i³ − λ_i, the sum over F_3^r factorises per monomial into ∏_i Σ_a a^{e_i}, which is non-zero only for e = (2, …, 2).
  - Hence D(x) = (−1)^r [∏ λ_i²] red(z_o Q_G). Correct.
  - This is the Chevalley–Warning / Warning-type coefficient identity (cf. T93 Lemma D in this programme).

## 2. What certifying the coefficient requires (PROVED)
- **Sizes.** N = number of TEOSC variables = 2^{Θ(n³)}, r = dim of the affine solution space ≤ N, and deg_λ Q_G ≤ 2N. The identity is exact but **global**: a sum over 3^r points, i.e. the coefficient of a product of N factors.
- **(a) Local certificate.**
  - A 2^{O(n)} description u of facts about the coefficient, checked by ∀j ∃v locally through Exact-One / T140 / T145–T151 rules: this is OBL-Ω exactly.
  - The extraction identity is then a consequence of the certified facts, not an extra object.
- **(b) Certification as a sum identity** (the natural reading of "certify this one coefficient"):
  - Checking Σ_λ F(λ) = c over F_3 is a Mod_3-counting statement. With a sum-check-type protocol it is an interactive (randomised) proof.
  - The closing argument (T124) needs a verifier class that collapses to P under P = NP. Mod_3-type and interactive exponential classes are not known to collapse under P = NP:
    - only PH ⊆ P^{#P} (Toda) is known;
    - interactive exponential time gives only ⊆ ESPACE, so a contradiction would follow only under P = PSPACE, i.e. at best P ≠ PSPACE.
  - Sum-check would additionally need evaluations of Q_G at non-Boolean points of an extension field. Each is a product of N = 2^{Θ(n³)} factors, i.e. a third-clock cost per evaluation unless Q_G itself has a compact evaluation circuit.
  - This is the same failing line as T172 §4.
- **Consequence:** the coefficient formulation reaches P ≠ NP only through (a). It adds an exact algebraic **statement** of the result. The **certificate** must still be local and of size 2^{O(n)}, which is OBL-Ω unchanged.

## 3. Status
- Owner identities §1: VERIFIED.
- §2: PROVED (verifier-class condition).
- OBL-Ω: OPEN, single obligation.
- P != NP is NOT claimed.

COMBINATIONS: owner-F3-filter+TEOSC uniqueness -> RESULT (D(x) = Σ z_o Q_G exact); Chevalley–Warning summation -> RESULT (coefficient extraction); coefficient as sum identity+T124 -> FAILED_AT verifier class (Mod_3 / interactive, not collapsing under P=NP); coefficient via local Exact-One certificate -> = OBL-Ω (OPEN)
