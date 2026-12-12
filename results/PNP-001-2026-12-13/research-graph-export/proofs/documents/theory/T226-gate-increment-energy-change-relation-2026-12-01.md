# T226 — Gate-increment filter: energy fails, change relation is conserved (2026-12-01)

**Source.** Owner message of 2026-12-01: gate test on the time ray, F = id, a = (t mod 2)x₁, b = (t mod 2)x₂.

**Worked by** Claude (Opus 5.5). Check: `checks/T226/gate.py` → `gate.out` (n = 2..6, T ∈ {2,4,8}, 15 combinations, 0 deviations).

## 1. Owner claims

| Claim | Status |
|---|---|
| U(a⊕b) = T²2^{n−1}, U(a∧b) = T²2^{n−2}; directed energy = half | PROVED; check 0 deviations |
| For T = 2^{n²}: 2^{2n²+n−1}, 2^{2n²+n−2} | PROVED |
| Σ_f U(f) over computed functions fails as gate-increment measure | PROVED (one gate adds U(g), unbounded) |
| U(a∘b) ≤ U(a) + U(b) for ∘ ∈ {⊕, ∧} | PROVED: for Boolean f, U(f) = T·\|D(f)\|, and D(g) ⊆ D(a) ∪ D(b) |
| D(𝓕 ∪ {g}) = D(𝓕) for a gate over 𝓕 | PROVED, for **every** gate g (any Boolean function of members of 𝓕), not only ⊕/∧ |
| F₂ affine dimension grows by ≤ 1 per gate | PROVED |
| D is no superpolynomial lower-bound measure | AGREED |

## 2. Additions (PROVED)

- **D is vacuous for circuits with time input.** u(t,x) on Ω takes t as input; the bit t mod 2 changes on every edge, so D(inputs) = E already. Conservation then says only D ⊆ E. Check: |D(t mod 2)| = T·2^n.
- **Energy = change-relation count for Boolean functions.** U(f) = T·|D(f)|. Energy is a correctness/exclusion criterion (T220/T222), not a cost measure (owner, correct).
- **Literature (from memory, NOT REVIEWED).** A measure μ with small values on inputs and μ(g∘h) ≤ μ(g) + μ(h) is a formal complexity measure (Khrapchenko; Wegener); it lower-bounds formula size by μ(f). Razborov (1992): submodular measures give at most O(n). Natural-proofs barrier (Razborov–Rudich) applies to large, constructive measures. So a superpolynomial "gate-increment measure" must be non-submodular and non-natural.

## 3. Verdict

Owner computation CONFIRMED and reproduced. Energy fails the increment filter; D is exactly conserved but vacuous with time input. Energy and cost measure are separated. No new lower-bound measure; OPEN.
