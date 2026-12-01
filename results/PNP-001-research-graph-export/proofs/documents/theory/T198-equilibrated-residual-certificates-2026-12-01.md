# T198 — Equilibrated residual certificates for positive 1-in-3 (owner/Grok proposal; 2026-12-01)

Owner proposal: transfer the FEM equilibrated-residual method (Prager–Synge, Bank–Weiser; not reviewed here) to E(x) = Σ_j (x_a + x_b + x_c − 1)².

Worked by Claude (Opus 5.5). Evidence: `checks/T198/equilibrated.py` → `equilibrated.out`. Scope: no new obligation; D_U, Ω and the clocks are unchanged.

**Owner instruction of 2026-12-01 still applies: do not re-examine the existence of a compact certificate.** Section 3 therefore only classifies.

## 1. Soundness (owner; PROVED)

- E(x) = 0 ⟺ SAT, and E ≥ 1 otherwise (integer values).
- On the parity space of T138 the clause sum is odd, so r_j ∈ {0, 4}.
- **Equilibration.** Suppose φ_HK = −φ_KH on shared boundary variables and E_H + Σ_K φ_HK ≥ a_H holds locally. Summing over H gives E ≥ Σ_H a_H for every x (the φ terms cancel in pairs).
- So Σ_H a_H ≥ 1 is a valid UNSAT certificate.

## 2. Completeness = local LP (PROVED, standard LP duality; dual decomposition)

- The best achievable value max_{φ,a} Σ_H a_H equals the minimum of E over **locally consistent pseudo-distributions**: one distribution per region H, with matching marginals on the shared boundary variables. This is the relaxation over the local marginal polytope of the region structure (Wainwright–Jordan / Sontag).
- **Clause regions with single-variable boundaries (three distinct variables per clause, T197 §4).** The value is always 0, also for UNSAT instances.
  - Proof: let μ_H be uniform on {100, 010, 001}. Then E_H = 0, and every variable marginal is Bernoulli(1/3) in every region, so all Σφ terms cancel in expectation.
  - This is the 1/3 point of T197 §1.
  - Check: 45 UNSAT instances, best equilibrated bound = 0.000000 in every case (LP).
- **Consequence.**
  - The certificate exists only for region structures whose local consistency excludes the 1/3 pseudo-distribution and every other zero-energy pseudo-distribution. This is a level of the Sherali–Adams type.
  - The trivial case, a single region equal to the whole instance, is always complete, but local evaluation then costs the full instance.
  - The required region size k is a property of the instance (local-consistency rank). The FEM analogy gives no bound on it.

## 3. Classification of the cost bound (owner §4)

- **Verification.** With a uniform circuit for (H, φ, a) of size s, region width k and evaluation cost L, the check "∀H, x_H: inequality" plus antisymmetry and clause assignment is Π_1 of size poly(s, k, L). Under P = NP it costs poly(s, k, L) (CONFIRMED).
- **Search.** ∃ circuit ∀(H, x_H) is Σ_2. With max(s, k, L) = 2^{o(n²)}, this route is a special case of T190 (B) with k = 2 (same family as T155 C1 / Cor C2, T183 λ* + Syz).
  - Relativisation barrier: T190 Cor 190.3.
  - For D_U, **two** such families are needed, one for the instance encoding D_U(x) = 0 and one for D_U(x) = 1, because the certificates refute only.
- **Relation to T183.**
  - The cancelling φ terms play the role of the syzygy part: Σ antisymmetric = 0, analogous to Syz(r).
  - The difference: T183 uses ideal identities (Nullstellensatz type), while T198 uses local inequalities (Positivstellensatz / Sherali–Adams type, a stronger proof system).
  - T183's audit remark carries over: equilibration changes how the bound is distributed across regions, not what must be refuted.
- **Existence** of a compact φ family for D_U's instances: not examined, by owner instruction. OPEN.

## 4. Verdict

- Soundness: CONFIRMED.
- Completeness equals the region LP. With clause regions it is **always 0** (1/3 point), so it is not a certificate at all.
- Larger regions: Sherali–Adams type, needed size is instance-dependent.
- The cost bound under P = NP is correct and is a special case of (B).
- No subdiagonal bound for D_U. OPEN; no contradiction.

## 5. Independent review (Codex, 2026-12-01)

- **CONFIRMED:**
  - §1;
  - §2, both the LP equivalence and value = 0 for clause regions with distinct variables;
  - the script, as a sample check;
  - §3, under the stated uniform encodings and completeness.
- **GAP accepted (relation to T183).** "Stronger proof system" is withdrawn, since no precise comparison of the two certificate systems has been made. What remains is the structural analogy: φ cancellation ~ syzygy part.
