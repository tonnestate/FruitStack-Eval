# T242 — Support law: the order-k monomial closure is exact for r < 2^{k+1} − 1 reachable states (2026-12-01)

**Source.** Owner message of 2026-12-01 with `T241_observation_closure.py` (owner called it T241; T241 was already used, so this is T242). The owner script needs sympy (not installed here); it is stored unchanged in `checks/T242/owner/` and was **not** run. Reproduction with my own integer echelon code instead.

**Worked by** Claude (Opus 5.5). Check: `checks/T242/closure.py` (owner model from `checks/T240/owner/`, lattice code from `checks/T230/lattice_dual.py`) → `closure.out`.

## 1. Owner claims

| Claim | Status |
|---|---|
| On the T240 model (m = 4, 9 rejected codes): order 1 (d = 9) separates 7/9, order 2 (d = 37) and 3 (d = 93) 9/9, closures equal the reachable sets; per-code table incl. 0011 (I = 4 at k = 1) and 1110 (I = 8 at k = 1, 5 at k = 2, K = 4) | REPRODUCED exactly |
| Support law: nonzero w on {0,1}^a with all moments up to order k zero has \|supp w\| ≥ 2^{k+1} | PROVED (owner's induction is correct: split on a coordinate taking both values; w_1 = w·[x_i = 1] and w_0 = w − w_1 kill all moments up to order k − 1 in the other coordinates; base k = 0: Σw = 0 needs two points) |
| r + 1 < 2^{k+1} ⇒ I_k = R | PROVED. A rational affine relation Φ_k(y) = Σλ_xΦ_k(x), Σλ = 1, gives w with support ≤ r + 1 and vanishing moments up to k. So aff_ℚ(Φ_k(R)) meets the Boolean points exactly in R; the ℤ-hull is smaller; R is inductive and of lattice form, so it is the least closure |
| Sharp: (k+1)-cube minus one point, w = (−1)^{\|x\|} | PROVED (T234/T237 leak lemma); check k = 0..3 |
| K = r − 1 under the same condition | PROVED (every subset of R has an exact hull, so each step adds exactly one reachable state); matches all 9 runs |

**Prior art (from memory, NOT REVIEWED).** The support law is the real-valued form of the Reed–Muller minimum-distance bound (the dual of RM(k, a) has distance 2^{k+1}) and of the support bound for k-wise independent distributions / orthogonal arrays.

## 2. Classification (PROVED)

- **The exact regime is the memorisation regime.** When r < 2^{k+1} − 1 the closure is exact because its lattice basis stores the r − 1 difference vectors of the reachable states themselves (K = r − 1). The certificate is an explicit list of R. No compression happens.
- **Compression would be needed where the law says nothing**: r ≥ 2^{k+1}, i.e. many more reachable states than the order allows to memorise. Exactly there the leak lemma shows failure is possible.
- **For D_U.** r is the run length, up to 2^{Θ(n²)}. The guaranteed order k = ⌊log₂(r+1)⌋ is Θ(n²), so d_k = Σ_{j≤k} C(a, j) ≥ 2^{Θ(n²)} for a ≥ 2k, and K = r − 1 = 2^{Θ(n²)}. Above the diagonal bound (owner, correct). A subdiagonal route needs separation with r ≫ d_k: (B), OPEN.

## 3. Verdict

Owner computation REPRODUCED; support law and the sharp bound r + 1 < 2^{k+1} PROVED (classical in coding theory). The guaranteed exactness is memorisation (K = r − 1), not compression. OPEN; P ≠ NP not claimed.
