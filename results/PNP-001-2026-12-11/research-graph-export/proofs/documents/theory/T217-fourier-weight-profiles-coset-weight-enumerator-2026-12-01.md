# T217 — Joint numeric object d·x = M on the parity code; Fourier profiles = coset weight enumerator (2026-12-01)

**Source.** Owner message of 2026-12-01 (RustedDuck 28 Nov: factorised COUNT, profile compression, support vs numeric cancellation).

**Worked by** Claude (Opus 5.5). Check: `checks/T217/fourier_profile.py` → `fourier_profile.out`.
- 300 random instances, 0 deviations, for both 2E = d·x − M and the Fourier formula.
- The first run had 86 deviations from a script bug: variables with d_i = 0 contribute a factor 2 and had been omitted. Fixed.

## 1. Owner claims (PROVED, checked)

- **Error count.** On A = {Ax ≡ 1}: Σ_j s_j = d·x and s_j ∈ {1, 3}, so 2E(x) = d·x − M. Hence SAT ⟺ ∃x ∈ A: d·x = M.
- **Fourier formula.** C = [t^M] 2^{−r} Σ_λ (−1)^{λ·b} Π_i (1 + (−1)^{(λB)_i} t^{d_i}).
  - Each term costs poly(N, M).
  - With enumeration of A: T ≤ poly·2^{min(r, N−r)} ≤ poly·2^{N/2}. PROVED (unconditional, weaker than the known X3SAT algorithms).
- **Profiles.** C = 2^{−r} Σ_j H_j [t^M] P_j(t), with K ≤ Π_d (n_d + 1) profiles, which is polynomial for bounded occurrence. PROVED.
- **Signed bounds.** If ℓ_j ≤ H_j ≤ u_j, then C ≤ 2^{−r}(Σ_{a_j≥0} a_j u_j + Σ_{a_j<0} a_j ℓ_j), and a value < 1 means UNSAT. PROVED (linear in H).
- **K_n.**
  - |A| = 4^n: each vertex is in state 100, 010, 001 or 111, and the slacks are forced.
  - E = n_* + Σ_c C(n_c + n_*, 2), with 35/56/84 = C(n+3, 3) profiles.
  - No profile has E = 0 for n ≥ 4. CONFIRMED.

## 2. Identification (PROVED)

- y = λB runs over the row space of B, i.e. the dual of the parity code. H_j is therefore the **partitioned, coset-signed weight enumerator** of that code: it counts codewords by their weight in each occurrence class d, with sign (−1)^{λ·b}.
- For d-regular instances there is one class, and the formula is exactly the **MacWilliams identity for the coset A**: C = #{x ∈ A : wt(x) = M/d}.
- So positive 1-in-3 (regular case) = "does the coset x₀ + C⊥ contain a word of exact weight M/d". This is the coset-weight problem, NP-complete (Berlekamp–McEliece–van Tilborg 1978; NOT re-checked). Computing weight distributions is #P-hard.
- **Consequence.** All hardness sits in the histogram H. The profile compression is real (K is polynomial for bounded d), but the number of profiles K is not the cost. The cost is computing or bounding the values H_j, which are signed sums over 2^r codewords.
- **K_n is the symmetric exception.** S_n × S₃ acts on A, so the profile counts are multinomials and computable in closed form. "Despite growing treewidth" works through symmetry, not through a general compression. Random or expander instances have trivial automorphism groups.

## 3. Ported bounds for H (NOT REVIEWED, from memory)

- Delsarte's linear-programming bounds constrain weight distributions of codes via MacWilliams non-negativity (Krawtchouk transforms ≥ 0).
- They are **instance-agnostic**: they hold for every code with the given parameters. On their own, they therefore cannot separate a SAT instance from an UNSAT instance with the same parameters.
- Instance-specific bounds on H must come from the code itself, e.g. its F₃ structure (T199) or overlap ranks (T211–T213). That is the joint-witness task the owner states.

## 4. Verdict

- The joint object is correct and verified: the binary code {Ax ≡ 1} meets the integer weight d·x = M. All witness types act on the same histogram H, and the bound combination of §1 is sound.
- **New identification:** the histogram is the coset weight enumerator, and the decision is the classical NP-complete coset-weight problem.
- OPEN: instance-specific bounds on H that are tight enough. P ≠ NP not claimed.
