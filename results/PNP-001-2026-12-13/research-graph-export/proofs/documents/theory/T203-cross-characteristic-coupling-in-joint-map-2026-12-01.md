# T203 — T151 cross-characteristic coupling inside the T202 joint map (2026-12-01)

**Source.** Owner message of 2026-12-01: T150 §6 and T151 were under-weighted in the consolidation T199–T202.

**Worked by** Claude (Opus 5.5).

**Scope.** Consolidation only; no new rule; 40A is untouched; existence of compact certificates is not re-examined.

## 1. Owner statements checked against the files

| Statement | Status |
|---|---|
| T150 §6: CNT2_p36_s0 (104 variables, 34 free dimensions) has a degree-3 PC refutation over F_2, while T149/T150 saturates | CONFIRMED (T150 §6/§8; the earlier "D ≤ 3 none" was corrected 2026-11-30) |
| Fixpoint = incompleteness of the strategy, not a degree barrier | CONFIRMED (T150 §6, already stated there) |
| UW4_p36_s1 (n = 122, m = 83): every isolated closure reaches a fixpoint, ℤ without Booleanity is feasible, the coupling refutes | CONFIRMED (T151 §4 table) |
| Derivation: block x_u + 2R = k (k odd) ⇒ x_u = 1 (F_2); core 3S + 2x_u − 2x_w = 4 ⇒ −2x_w ≡ 2 (mod 3) ⇒ x_w ≡ 2 (mod 3); contradiction with x_w ∈ {0,1} | CONFIRMED (T151 §4). Precise wording: "x_w ≡ 2 mod 3", not "x_w = 2". |
| Transfers only via {0,1} ⊂ ℤ, never F_2 = F_3 | CONFIRMED (T151 §2, §5; ℤ/6 fails because of idempotents 3, 4) |

## 2. Limits recorded in T151 itself (must not be dropped)

- **Not a new proof system.** UW4 has a 3-step Cutting-Planes refutation (T151 §6).
- **Bounded fact space.** The transferable facts are only x_v = c, x_u = x_w and x_u + x_w = 1. There are at most n + n(n−1) of them, so the coupled closure stabilises after at most that many rounds. It is a polynomial-time procedure in the explicit size.
- **Degree.** Each transfer is PC degree ≤ 2. No degree barrier is overcome in general.
- **Information loss.** Relations of support > 2 with coefficient range ≥ p have no exact lift.

## 3. Placement in T202 (PROVED, structural)

- The T151 transfer facts are exactly the facts a signed class map encodes:
  - equality = same class;
  - complement = same class with sign −1 (over F_3, z = x + 1);
  - constant = class of a fixed literal.
- So the coupling fits T202's architecture without change. The map f(t,v) is extended by a sign and a constant class, and each merge is justified by one of these witness types:
  - (a) a diamond (T201): local, 4 vertices plus Ω edge addresses;
  - (b) an F_p or ℚ linear consequence: a vector λ with λᵀA = e_u − a·e_w (or e_u) and λᵀ1 = k, followed by the exact Boolean 2-variable lift;
  - (c) a T149/T150 F_2 relation chain.
- **The decisive difference to the diamond.** Witnesses (b) and (c) are **global**. λ can have support up to all rows. On Ω's encoding that is up to 2^{Θ(n²)}, so it does not fit the ∃v of the Σ_3 form with polynomial |v|.
- To keep the Σ_3 shape, λ must itself be given by a circuit C_λ of size s_λ. This is an additional ∃ component, and checking λᵀA = target is a ∀ over columns.
  - But "∀ column j: (λᵀA)_j = target_j" requires a **sum over all rows**, which is not a ∀∃ statement over polynomial witnesses.
  - Under P = NP this is a #P-type or ⊕P/Mod_p P-type sum. Its cost is NOT poly(s_λ) without further assumptions. The mandate forbids assuming P = NP ⇒ FP = #P.
  - For p = 2, 3 this is a Mod_p sum; P = NP is not known to give Mod_p P = P. That would need ⊕P ⊆ PH-type collapses, which are known only via Toda with randomness. NOT REVIEWED here.
- **Consequence.**
  - Diamond witnesses keep T202 in (B) with k = 3.
  - Linear cross-characteristic witnesses on Ω, given succinctly, leave PH. They need succinct Mod_p linear algebra, which is the K of T199 §3 in another form.
  - Given explicitly, they cost the explicit size.
  - So T151's coupling **adds power exactly where it adds a counting quantifier**.

## 4. Verdict

- The owner's correction is right: T150/T151 show unused structure, not missing structure, on explicit instances.
- Inside the T202 architecture, the coupling enters as additional merge witnesses.
- The local ones (diamond) stay in (B) with k = 3. The global linear ones (λ over F_p / ℚ) need succinct modular counting on Ω, which neither P = NP nor any corpus law provides.
- OPEN; no contradiction; P ≠ NP not claimed.

## 5. Independent review (Codex, 2026-12-01) and corrections

**CONFIRMED:**
- §1 in full, including the congruence wording;
- the §2 limits (bounded fact space, degree ≤ 2, no new proof system);
- the diamond witness;
- the globality of λ (the row domain on Ω still has to be stated);
- the succinct check needs a modular sum over rows, which P = NP alone does not supply.

**GAPs accepted:**
- **Signed class map / embedding into T202: GAP.** T202 identifies graph vertices; T151 facts concern Boolean variables. The mapping between the two objects, and the soundness of merges certified by λ or by T149/T150 chains, is not defined. "Fits without change" is withdrawn.
- **"Leaves PH" / "adds power exactly where it adds a counting quantifier": GAP.** What is shown is only that the check is not established by the PH certificate plus P = NP. Membership outside PH is NOT claimed. The ℚ case needs its own analysis.
- **Information loss:** a heuristic tendency, not a precise criterion.

**Owner critique 2026-12-01, accepted.** s_f, s_g, s_ρ, s_λ, s_* and K in T199–T203 are undefined parameters, not established quantities. Every "bound" in these notes is a conditional ("if compact, then …"), not a proved bound.

## 6. Owner correction (2026-12-01): accepted, now precise

- With bounded occurrence (≤ 3 per variable, guaranteed in the owner's scaled encoding), (λᵀA)_j = Σ_{i ∈ I(j)} λ_i A_ij is a sum over |I(j)| ≤ 3 rows. So each column check is local, given incidence addresses at cost poly(n).
- The global sum λᵀ1 is certified by a guessed prefix-sum circuit P with P(0) = 0, P(i+1) = P(i) + λ_i (mod p), and P(M) = k. These are local ∀-conditions.
- The linear witness therefore stays in the Σ_3 architecture. §3 "leaves PH / adds a counting quantifier" is **withdrawn** for bounded-occurrence encodings.
- What remains: the existence of small circuits for λ and P (sizes s_λ, s_P). This is again the existence question, not a verification question. It is consistent with Grenet–Koiran–Portier: succinct singularity is PSPACE-complete, so finding λ is hard; checking a given one is local.
