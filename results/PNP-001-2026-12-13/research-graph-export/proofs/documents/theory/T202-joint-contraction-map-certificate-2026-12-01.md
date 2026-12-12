# T202 — Joint contraction map f(t,v) instead of executing the reduction sequence (2026-12-01)

**Source.** Owner message of 2026-12-01: describe the joint effect of the identifications through f instead of executing A_0 → … → A_*.

**Worked by** Claude (Opus 5.5).

**Scope.** Consolidation only; no new elimination rule. The owner's instruction not to re-examine the existence of compact certificates applies, so §3 classifies only.

## 1. Soundness of the joint check (PROVED, with one gap closed)

- **Quotient graph.** E_t(a,b) ⟺ ∃u,v: E_Ω(u,v) ∧ f(t,u) = a ∧ f(t,v) = b. It is directly accessible through Ω-addresses; no intermediate matrices are stored (owner, correct).
- **Diamond rule in the quotient.** E_t(p,q) and a, b both adjacent to p and q (triangles apq and bpq) ⇒ c(a) = c(b) in every 3-colouring of E_t (T201). If moreover E_t(a,b) holds, the instance is UNSAT.
- **Induction.** If every merge from stage t to t+1 is forced in every colouring of E_t, then E_t and E_{t+1} are equi-colourable. This also needs monotonicity: f(t,a) = f(t,b) ⇒ f(t+1,a) = f(t+1,b), a ∀ check.
- **Gap (transitivity) and its repair.**
  - Within one stage, classes can merge through **chains** of diamonds: a~b and b~c, but no single diamond for (a,c). The check "every merged pair has a diamond witness" then fails, while chain witnesses have unbounded length.
  - Repair: add a parent circuit g(t,a) and a rank circuit ρ(t,a). Required:
    - every class that changes merges with its parent through one diamond in E_t;
    - ρ(parent) < ρ(child);
    - classes at t+1 are exactly the parent trees.
  - All of these are local ∀ checks. Soundness then follows by induction on ρ.
- **Form.** ∃(f, g, ρ) ∀(t, a, b) ∃w R(Ω, f, g, ρ, t, a, b, w), where w consists of the diamond addresses and the edge addresses in Ω. This is Σ_3.

## 2. Cost (CONFIRMED, under the owner's premises)

- Under P = NP, with uniform Ω access L, circuit sizes s_f, s_g, s_ρ and stage index log h, the check and the search for (f, g, ρ) cost poly(n, s_f + s_g + s_ρ, L, log h).
- The residual problem, colourability of E_h with s_* classes, costs poly(s_*) for both answers (NP and coNP, both in P under P = NP).
- The number of stages h enters only as log h (owner, correct). The explicit sum K = Σk_i is replaced by circuit sizes.

## 3. Classification (PROVED)

- The architecture is a Σ_3 certificate ∃u ∀j ∃v with |u| = s_f + s_g + s_ρ (+ s_r after the §5 root-circuit repair). This is **exactly the form of T155 Lemma C1 (OBL-155 / OBL-Ω)**, specialised to diamond identifications. In T190 terms it is (B) with k = 3.
- **Under P = NP** (hierarchy, T190 Cor 190.3 pattern): max(s_f + s_g + s_ρ, s_*) > 2^{o(n²)} infinitely often for D_U's instances (given L = poly(n), log h ≤ poly(n)). In the P = NP world such a compact joint map does not exist.
- **Unconditionally:** existence is OPEN. It is a compact-certificate question; not re-examined, by owner instruction. A proof must be non-relativising.
- **Reach of the rule set.** The diamond rule is a 4-vertex window rule (T201 §3). Whether diamond closure, together with T199 contraction and row reduction, drives D_U's instances down to s_* = 2^{o(n²)} is OPEN. This is the part not covered by any existing law.

## 4. Verdict

- The joint map is sound (with g and ρ for the transitive merges).
- It removes the explicit K and makes the number of stages logarithmic.
- What it yields is the original OBL-Ω Σ_3 form, i.e. (B) with k = 3, nothing beyond it. OPEN; no contradiction.

## 5. Independent review (Codex, 2026-12-01) and corrections

**CONFIRMED:**
- the quotient graph;
- the diamond rule;
- the induction, conditional on its stated premise;
- the cost under P = NP, conditional on uniform access and polynomial encodings;
- (B) with k = 3 as a quantifier shape;
- the P = NP consequence. It excludes compact maps only, not all maps.
- The reach question remains OPEN.

**GAP accepted: parent/rank repair.** Local parent diamonds plus rank do not certify that the classes at t+1 are exactly the parent trees.

**Repair.**
- Add a root circuit r(t,a) and name the classes at t+1 by their roots: f(t+1,a) = r(t,a).
- Local checks, for all a:
  - (i) g(t,a) = a ⇔ r(t,a) = a ⇔ a is a root;
  - (ii) r(t,g(t,a)) = r(t,a);
  - (iii) ρ(t,g(t,a)) < ρ(t,a) if a is not a root;
  - (iv) a and g(t,a) share a diamond in E_t (or are equal).
- The g-chain from a strictly decreases ρ, so it ends at a root.
- By (ii), r is constant along the chain, so that root is r(t,a). The classes are exactly the trees, and soundness follows by induction on ρ.
- Everything is ∀∃ with polynomial witnesses, so the Σ_3 form stands.

**GAP accepted: identity with T155 C1.** Withdrawn. The claim is only "a Σ_3 special case of (B) with k = 3". T155 C1 additionally requires a single-valued tableau projection.
