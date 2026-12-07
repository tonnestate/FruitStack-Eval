# T209 — Matroid / cut consolidation for positive 1-in-3 (owner, 2026-12-01)

**Worked by** Claude (Opus 5.5). Clocks are not used.

**Check.** checks/T209/matroid_cut.py → matroid_cut.out. 150 instances (N ≤ 9, including the owner's GF(3)-blind instance), 0 deviations in all three identities.
- On the GF(3)-blind instance: 0 Boolean solutions, χ_M(3) = 0, 0 common contributions.

## 1. Owner identities (all PROVED)

- **(I1) Matroid count.** With z = x + 1 ∈ {±1} and A1 ≡ 0 (mod 3), positive 1-in-3 ⟺ Az = 1 over F₃. Solutions ↔ nowhere-zero vectors of ker[A | −1] with z₀ = ±1. By the finite-field method (Crapo–Rota), **#SAT = χ_M(3)/2**, where M is the column matroid of a kernel basis.
- **(I2) Meet in the middle.** SAT ⟺ S_L ∩ S_R ≠ ∅, with S_L = {A_L z_L} and S_R = {1 − A_R z_R}.
- **(I3) Cut dimension.** λ(L,R) = rk A_L + rk A_R − rk A = dim(im A_L ∩ im A_R). The intersection is empty or a coset of that space, so |S_L ∩ S_R| ≤ 3^λ.
- **(I4) Compatibility rank.** M_{u,v} = [A_L u = 1 − A_R v] is, after grouping rows and columns by value, a disjoint union of all-ones blocks. So **rank M = |S_L ∩ S_R|** over every field.
- **(I5) Combined upper bound.** For a given decomposition: T ≤ poly(N,M) · min{2^{N−r₂}, 2^{r_C}, 3^{2b₃}}.
  - The terms are: XOR affine space (inconsistent parity rejected); quadratic Gauss sums over r_C conditions; DP along a branch decomposition of cut dimension b₃ (Hliněný-type).
  - CORRECT as an upper bound. The 2^{r_C} term relies on the 26 November carry representation (not re-checked here).

## 2. What this consolidation is (PROVED, logical)

- (I1)–(I5) are **algorithms**, i.e. upper bounds parameterised by structure: parity rank, carry rank, branch-width / cut dimension.
- **Direction.**
  - Showing that exact transformations always make min{N − r₂, r_C, b₃} = O(log N) would give a polynomial algorithm for positive 1-in-3, i.e. **P = NP**.
  - P ≠ NP needs the reverse: no polynomial transformation, of any kind, makes all parameters small. That is a lower bound against all algorithms, i.e. the problem itself.
- **Fail-fast statement (CITED/plausible, not re-checked).**
  - On expander-based instance families, all three parameters are Θ(N): linear branch-width of random sparse F₃-matroids, linear parity co-rank.
  - So this algorithm family is exponential there. Under ETH no 2^{o(N)} algorithm exists at all; best known exact X3SAT is about 1.098^N (Wahlström; not re-checked).
  - That bounds our method, not P vs NP (same as T208 §2).
- **Meet in the middle.** Computing S_L and S_R costs |S_L| + |S_R| ≤ min(2^{|L|}, 3^{rk A_L}) + …. On the owner's instance it is 2^3 + 2^3: brute force halved, not a structural shortcut.

## 3. Synthesis with T208

- Ported **upper** bounds (matroid DP, Gauss sums, XOR rank) and ported **lower** bounds (PC, Res, CP on encoded random CNF) meet on the same parameters. On hard families the structure parameters are linear, and the proof-system lower bounds are exponential. This is the intersection the three diagnoses lacked.
- But both are statements about **families of methods**.
- The step to P ≠ NP requires a statement about **every** method. No system-to-system transfer supplies that (Cook–Reckhow; T208).
- OPEN; no contradiction; P ≠ NP not claimed.
