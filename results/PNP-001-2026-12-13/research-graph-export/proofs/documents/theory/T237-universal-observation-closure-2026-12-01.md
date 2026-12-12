# T237 — Universal Observation Closure: one lattice closure over all monomials of degree ≤ k (2026-12-01)

**Source.** Owner message of 2026-12-01 (owner proposed "T236 – Universal Observation Closure"; T236 was already used for the brute-force comparison, so this is T237). Combines T235 + T117 + T229 + T230.

**Worked by** Claude (Opus 5.5). Check: `checks/T237/uoc.py` (reuses the T230 lattice code) → `uoc.out`.

## 1. Owner claims

| Claim | Status |
|---|---|
| Φ_k(x) = (Π_{i∈J} x_i)_{\|J\|≤k}, d_k = Σ_{j≤k} C(s,j); every integer observation on ≤ k bits is C_φ·Φ_k with integer C_φ | PROVED (Möbius inversion of an integer function on {0,1}^J has integer coefficients) |
| I_k = least inductive lattice relation on Φ_k (T230) satisfies I_k ⊆ I_y for every inductive relation built from ≤ k-bit observations (lattice conditions and local profiles) containing x₀ | PROVED. Lattice condition on ψ = CΦ_k: preimage {u : Cu ∈ Λ'} is a subgroup of ℤ^{d_k}, hence a lattice. Profile condition: its indicator g has g(x₀) = 1, so "g(x) = 1" is g(x) − g(x₀) ∈ {0}, a lattice condition. Conjunctions = intersections of lattices. So every such I_y is in the class, and minimality gives I_k ⊆ I_y |
| Within this class: I_k ∩ B = ∅ ⟺ ∀y ∈ B ∃I_y: y ∉ I_y — unconditionally, no P = NP | PROVED (I_k is one member contained in all) |
| H = 1, K_k ≤ d_k + ⌊(d_k/2)·log₂ d_k⌋ | PROVED (T230 with H = 1); check: all runs within the bound |
| Leak lemma with Φ_k, k < s: Φ_k(0) = Σ_{x≠0}(−1)^{\|x\|+1}Φ_k(x) | PROVED (T234 lemma); check s = 2..6: leak for every k < s, exclusion only at k = s (d_s = 2^s) |
| Precision on T235: membership in ∩ of all valid short invariants is Π₂; excluding all targets is Π₃ | PROVED (x ∈ ∩ ⟺ ∀I [¬inductive(I) ∨ x₀ ∉ I ∨ x ∈ I], with inductive = ∀v) |

## 2. Classification (PROVED)

- **Collapse of the local search.** For fixed k, one closure over Φ_k decides separability for the whole class of ≤ k-local lattice/profile/field/deformation observations at once, unconditionally. If it leaks, the entire class is excluded for that instance. This removes all combinatorial search over local observations (owner, correct).
- **Cost.** d_k = O(s^k); each step is one counterexample query (NP; poly under P = NP for compact configurations), K_k = O(d_k log d_k).
- **Limit.** The leak lemma shows that for machines whose reachable set is everything but one state, separation needs k = s, i.e. d = 2^s; the global OR (linear circuit) is outside every Φ_k with k < s. Locality order ≠ circuit cost (T224/T225).
- **Prior art (from memory, NOT REVIEWED).** Polynomial invariants of bounded degree by linearisation over the monomial basis (Rodríguez-Carbonell–Kapur; Sankaranarayanan–Sipma–Manna) — the field version; the ℤ-lattice/profile version with index bound is the T230 assembly.
- **For D_U.** Separation by Φ_k with k = O(1) and s = configuration size would be a special case of (B); under P = NP excluded on the diagonal infinitely often (T232 argument). Global observations with small circuits (like OR) are what a successful basis needs; no corpus law supplies them for D_U. OPEN.

## 3. Verdict

Universal Observation Closure CONFIRMED and checked: pointwise and global separation coincide unconditionally inside the k-local class; the class is decided by one closure of dimension O(s^k). The leak lemma makes the whole local class fail on full-cycle machines for k < s. OPEN; P ≠ NP not claimed.
