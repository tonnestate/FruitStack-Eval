import Mathlib

/-!
# PNP-001 · T275 — Constructive root evaluation with explicit cost and Prop. 8.1 certificate

Provenance
* Baseline: B. Tonn, *Evolutionary Universal Blow-Up Hypergraphs: Exact-One, Algebraic
  Compression and Recursive Decision*, Version 26 (2 Dec 2026),
  https://zenodo.org/records/24747741 (unchanged).
* V26 results used (not new): Positive Exact-One (§2.1, Prop. 3.0); §7.3 obligation;
  Prop. 8.1 resource-certificate format (counter `u`, potential `Ψ`, per-step
  `w_i + Ψ_{i+1} − Ψ_i ≤ Q(N)(u_i − u_{i+1})`).
* Builds on T274 (implicit representation = constraint list; root eval ⇔ SAT).
* NEW in T275 (Claude, 2026-12-03), kernel-verified:
  - 275.1 closed constraint class `Σ_{v∈vs} x_v = k` (k ∈ ℤ) containing Exact-One
    (`([a,b,c],1)`), closed under variable elimination `subst`;
  - 275.2 exact elimination rule (semantic invariant) and computable evaluator `solve`
    (no choice in the algorithm; `#eval` below), termination by structural recursion on
    the elimination order (measure = number of uneliminated variables);
  - 275.3 explicit cost model (list-cell operations) and size control
    (`size` never grows under elimination);
  - 275.4 Prop. 8.1 certificate constructed explicitly for this evaluator:
    nodes of the recursion tree as transitions, `u` = remaining nodes, `Ψ = 0`,
    `w ≤ N := size`, `Q(N) = N`; telescoped: `cost + N ≤ 2^{m+1} N`;
  - 275.5 scoped lower bound: for THIS evaluator `cost ≥ 2^m · #constraints`.
  Consequence (scoped): the certificate is valid but `u_0 = 2^{m+1} − 1` is exponential.
  The open obligation is a rule set whose counter satisfies `u_0 ≤ poly(N)`; 275.5 says
  plain elimination cannot provide it. No claim about other evaluators.
-/

namespace PNP001.T275

/-! ## 275.1 Closed constraint class. -/

/-- `(vs, k)`: the number of true occurrences in `vs` equals `k`. -/
abbrev Con := List ℕ × ℤ

def val (x : ℕ → Bool) (w : ℕ) : ℤ := ((x w).toNat : ℤ)

def Con.sat (c : Con) (x : ℕ → Bool) : Prop := (c.1.map (val x)).sum = c.2

/-- Exact-One clause as a constraint. -/
def exactOne (a b c : ℕ) : Con := ([a, b, c], 1)

/-- Elimination of variable `v` with value `b`. -/
def subst (v : ℕ) (b : Bool) (c : Con) : Con :=
  (c.1.filter (· != v), c.2 - (c.1.count v : ℤ) * (b.toNat : ℤ))

theorem sum_split (vs : List ℕ) (v : ℕ) (x : ℕ → Bool) :
    (vs.map (val x)).sum = ((vs.filter (· != v)).map (val x)).sum + (vs.count v : ℤ) * val x v := by
  induction vs with
  | nil => simp
  | cons w t ih =>
    by_cases h : w = v
    · subst h; simp [ih]; ring
    · simp [h, ih]; ring

/-! ## 275.2 Exact elimination rule and the evaluator. -/

theorem subst_sat (v : ℕ) (b : Bool) (c : Con) (x : ℕ → Bool) (hx : x v = b) :
    (subst v b c).sat x ↔ c.sat x := by
  simp only [Con.sat, subst, sum_split c.1 v x, val, hx]
  constructor <;> intro h <;> linarith

/-- The eliminated constraint does not read `v`. -/
theorem subst_reads (v : ℕ) (b : Bool) (c : Con) (x x' : ℕ → Bool)
    (h : ∀ w, w ≠ v → x w = x' w) : (subst v b c).sat x ↔ (subst v b c).sat x' := by
  have : (c.1.filter (· != v)).map (val x) = (c.1.filter (· != v)).map (val x') :=
    List.map_congr_left fun w hw => by
      simp only [List.mem_filter, bne_iff_ne, ne_eq] at hw; simp [val, h w hw.2]
  simp [Con.sat, subst, this]

def solve : List ℕ → List Con → Bool
  | [], cs => cs.all fun c => c.2 == 0
  | v :: vs, cs => solve vs (cs.map (subst v false)) || solve vs (cs.map (subst v true))

def Covered (order : List ℕ) (cs : List Con) : Prop := ∀ c ∈ cs, ∀ w ∈ c.1, w ∈ order

theorem covered_subst {v : ℕ} {vs : List ℕ} {cs : List Con} (h : Covered (v :: vs) cs)
    (b : Bool) : Covered vs (cs.map (subst v b)) := by
  intro c hc w hw
  obtain ⟨c0, hc0, rfl⟩ := List.mem_map.1 hc
  simp only [subst, List.mem_filter, bne_iff_ne, ne_eq] at hw
  rcases List.mem_cons.1 (h c0 hc0 w hw.1) with h' | h'
  · exact absurd h' hw.2
  · exact h'

theorem solve_correct (order : List ℕ) (cs : List Con) (hcov : Covered order cs) :
    solve order cs = true ↔ ∃ x, ∀ c ∈ cs, c.sat x := by
  induction order generalizing cs with
  | nil =>
    have hemp : ∀ c ∈ cs, c.1 = [] := fun c hc =>
      List.eq_nil_iff_forall_not_mem.2 fun w hw => by simpa using hcov c hc w hw
    simp only [solve, List.all_eq_true, beq_iff_eq]
    constructor
    · intro h; exact ⟨fun _ => false, fun c hc => by simp [Con.sat, hemp c hc, h c hc]⟩
    · rintro ⟨x, hx⟩ c hc; have := hx c hc; simp [Con.sat, hemp c hc] at this; exact this.symm
  | cons v vs ih =>
    simp only [solve, Bool.or_eq_true, ih _ (covered_subst hcov false),
      ih _ (covered_subst hcov true), List.forall_mem_map]
    constructor
    · rintro (⟨x, hx⟩ | ⟨x, hx⟩)
      · refine ⟨Function.update x v false, fun c hc => ?_⟩
        refine (subst_sat v false c _ (by simp)).1 ?_
        exact (subst_reads v false c _ x fun w hw => by simp [hw]).2 (hx c hc)
      · refine ⟨Function.update x v true, fun c hc => ?_⟩
        refine (subst_sat v true c _ (by simp)).1 ?_
        exact (subst_reads v true c _ x fun w hw => by simp [hw]).2 (hx c hc)
    · rintro ⟨x, hx⟩
      cases hv : x v
      · exact Or.inl ⟨x, fun c hc => (subst_sat v false c x hv).2 (hx c hc)⟩
      · exact Or.inr ⟨x, fun c hc => (subst_sat v true c x hv).2 (hx c hc)⟩

/-! ## 275.3 Cost model: one unit per list cell touched (each constraint costs
`|vs| + 1`); every recursion node reads its whole constraint list once. -/

def size : List Con → ℕ
  | [] => 0
  | c :: cs => c.1.length + 1 + size cs

theorem size_subst_le (v : ℕ) (b : Bool) (cs : List Con) : size (cs.map (subst v b)) ≤ size cs := by
  induction cs with
  | nil => simp [size]
  | cons c cs ih =>
    simp only [List.map_cons, size, subst]
    have := List.length_filter_le (· != v) c.1
    omega

theorem length_le_size (cs : List Con) : cs.length ≤ size cs := by
  induction cs with
  | nil => simp [size]
  | cons c cs ih => simp [size]; omega

def cost : List ℕ → List Con → ℕ
  | [], cs => size cs
  | v :: vs, cs => size cs + cost vs (cs.map (subst v false)) + cost vs (cs.map (subst v true))

/-! ## 275.4 Prop. 8.1 certificate for `solve` (explicit). Transitions = recursion
nodes; work per node `w ≤ N` with `N = size cs` (275.3); `Ψ ≡ 0`; counter
`u` = nodes not yet processed, decreasing by 1 per node, `u_0 = 2^{m+1} − 1`.
Telescoped Prop. 8.1 inequality `Σ w ≤ Q(N) · u_0` with `Q(N) = N`: -/
theorem cost_certificate (order : List ℕ) (cs : List Con) (S : ℕ) (hS : size cs ≤ S) :
    cost order cs + S ≤ 2 ^ (order.length + 1) * S := by
  induction order generalizing cs with
  | nil => simp [cost]; omega
  | cons v vs ih =>
    have h1 := ih _ ((size_subst_le v false cs).trans hS)
    have h2 := ih _ ((size_subst_le v true cs).trans hS)
    simp only [cost, List.length_cons, pow_succ] at *
    nlinarith

/-! ## 275.5 Scoped lower bound: plain elimination visits every node. -/
theorem cost_lower (order : List ℕ) (cs : List Con) :
    2 ^ order.length * cs.length ≤ cost order cs := by
  induction order generalizing cs with
  | nil => simpa [cost] using length_le_size cs
  | cons v vs ih =>
    have h1 := ih (cs.map (subst v false))
    have h2 := ih (cs.map (subst v true))
    simp only [List.length_map] at h1 h2
    simp only [cost, List.length_cons, pow_succ]
    nlinarith

end PNP001.T275

-- Executable check (expected: (true, false)).
open PNP001.T275 in
#eval (solve [0, 1, 2, 3] [exactOne 0 1 2, exactOne 0 1 3],
       solve [0, 1, 2] [exactOne 0 1 2, ([0, 1], 1), ([2], 1)])

#print axioms PNP001.T275.solve_correct
#print axioms PNP001.T275.cost_certificate
#print axioms PNP001.T275.cost_lower
#print axioms PNP001.T275.solve
#print axioms PNP001.T275.cost
