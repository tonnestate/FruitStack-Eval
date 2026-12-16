/-
PNP-001 T299 — global colour compensation, parity double-cover recognition, girth obstruction
(Claude, 2026-12-04; mechanism: owner directive "Global Colour Compensation and Polynomial Implicit
Recognition"). Baseline V26 (B. Tonn, https://zenodo.org/records/24747741) unchanged.

States are ordered pairs (u,v). A transition (u,v) → (v,s) is certified at the middle vertex v:
either v ∈ D (certified: colour of v ≠ k), or a replacement t ∈ D with t ≠ u, t ≠ s (as colours).
Base case: k = c(w), D = N(w). General case: any sound disequality relation `ne` and any certified
colour exclusion D (this is the "certified exclusion" generalisation asked for after T299).

Proof idea (constructive, no search): the compensated colour φ(u,v) is a state potential with
values in the two colours ≠ k, and it flips along every certified transition. Encoded as a_e ∈ {0,1}
this is a_e + a_{e'} = 1; around an odd closed walk 2·Σa = odd (`parity_sum`), impossible.
-/
import Mathlib

namespace PNP001.T299

/-! ## 1. Walks of given length and the parity double cover -/

inductive WalkN {S : Type*} (R : S → S → Prop) : S → S → ℕ → Prop
  | nil (a : S) : WalkN R a a 0
  | snoc {a b c : S} {n : ℕ} : WalkN R a b n → R b c → WalkN R a c (n + 1)

theorem WalkN.map {S T : Type*} {R : S → S → Prop} {R' : T → T → Prop} (f : S → T)
    (hf : ∀ a b, R a b → R' (f a) (f b)) {a b : S} {n : ℕ} (h : WalkN R a b n) :
    WalkN R' (f a) (f b) n := by
  induction h with
  | nil => exact .nil _
  | snoc _ hbc ih => exact ih.snoc (hf _ _ hbc)

theorem walk_zero {S : Type*} {R : S → S → Prop} {a b : S} (h : WalkN R a b 0) : a = b := by
  cases h; rfl

theorem walk_head {S : Type*} {R : S → S → Prop} {a b : S} {m : ℕ} (h : WalkN R a b m)
    (hm : 0 < m) : ∃ a1, R a a1 ∧ WalkN R a1 b (m - 1) := by
  induction h with
  | nil => omega
  | @snoc b c n h hbc ih =>
    rcases Nat.eq_zero_or_pos n with h0 | hpos
    · subst h0
      obtain rfl := walk_zero h
      exact ⟨c, hbc, .nil _⟩
    · obtain ⟨a1, ha1, hw⟩ := ih hpos
      have e : n - 1 + 1 = n + 1 - 1 := by omega
      exact ⟨a1, ha1, e ▸ hw.snoc hbc⟩

/-- A potential `g` that flips along every edge forces even closed walks. -/
theorem flip_parity {S : Type*} {R : S → S → Prop} (g : S → Bool)
    (hg : ∀ a b, R a b → g b = !g a) {a b : S} {n : ℕ} (h : WalkN R a b n) :
    g b = if n % 2 = 0 then g a else !g a := by
  induction h with
  | nil => simp
  | @snoc b c n h hbc ih =>
    rw [hg _ _ hbc, ih]
    rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
    · have : (n + 1) % 2 = 1 := by omega
      simp [h0, this]
    · have : (n + 1) % 2 = 0 := by omega
      simp [h1, this]

theorem closed_even {S : Type*} {R : S → S → Prop} (g : S → Bool)
    (hg : ∀ a b, R a b → g b = !g a) {a : S} {n : ℕ} (h : WalkN R a a n) : n % 2 = 0 := by
  have := flip_parity g hg h
  by_contra hn
  simp only [hn, ↓reduceIte] at this
  cases hga : g a <;> simp [hga] at this

/-- Parity double cover. -/
def DC {S : Type*} (R : S → S → Prop) (x y : S × Bool) : Prop := R x.1 y.1 ∧ y.2 = !x.2

theorem cover_of_walk {S : Type*} {R : S → S → Prop} {a b : S} {n : ℕ} (h : WalkN R a b n)
    (p : Bool) : Relation.ReflTransGen (DC R) (a, p) (b, if n % 2 = 0 then p else !p) := by
  induction h with
  | nil => simp only [Nat.zero_mod, ↓reduceIte]; exact Relation.ReflTransGen.refl
  | @snoc b c n h hbc ih =>
    refine Relation.ReflTransGen.tail ih ⟨hbc, ?_⟩
    rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
    · have : (n + 1) % 2 = 1 := by omega
      simp [h0, this]
    · have : (n + 1) % 2 = 0 := by omega
      simp [h1, this]

theorem walk_of_cover {S : Type*} {R : S → S → Prop} {x y : S × Bool}
    (h : Relation.ReflTransGen (DC R) x y) :
    ∃ n, WalkN R x.1 y.1 n ∧ y.2 = if n % 2 = 0 then x.2 else !x.2 := by
  induction h with
  | refl => exact ⟨0, .nil _, by simp⟩
  | tail _ hyz ih =>
    obtain ⟨n, hw, hp⟩ := ih
    refine ⟨n + 1, hw.snoc hyz.1, ?_⟩
    rw [hyz.2, hp]
    rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
    · have : (n + 1) % 2 = 1 := by omega
      simp [h0, this]
    · have : (n + 1) % 2 = 0 := by omega
      simp [h1, this]

/-- 299.3: an odd closed walk through `e` exists ⇔ `(e,0)` reaches `(e,1)` in the double cover. -/
theorem odd_cycle_iff {S : Type*} (R : S → S → Prop) (e : S) :
    (∃ n, n % 2 = 1 ∧ WalkN R e e n) ↔ Relation.ReflTransGen (DC R) (e, false) (e, true) := by
  constructor
  · rintro ⟨n, hn, hw⟩
    have := cover_of_walk hw false
    have hn2 : ¬ n % 2 = 0 := by omega
    simpa [hn2] using this
  · intro h
    obtain ⟨n, hw, hp⟩ := walk_of_cover h
    refine ⟨n, ?_, hw⟩
    by_contra hn
    simp only [(by omega : n % 2 = 0), ↓reduceIte] at hp
    exact Bool.noConfusion hp

/-! ## 2. Generalised colour compensation -/

/-- Certified transition (u,v) → (v,s): `ne` = sound disequalities, `D` = certified exclusion
of the distinguished colour. -/
def Trans {V : Type*} (ne : V → V → Prop) (D : V → Prop) (x y : V × V) : Prop :=
  x.2 = y.1 ∧ ne x.1 x.2 ∧ ne y.1 y.2 ∧ (D x.2 ∨ ∃ t, D t ∧ ne t x.1 ∧ ne t y.2)

/-- the colour ≠ k, ≠ x (for x ≠ k) -/
def other (k x : Fin 3) : Fin 3 := ⟨(3 - k.val - x.val) % 3, Nat.mod_lt _ (by norm_num)⟩
/-- compensated colour of state (u,v) -/
def phi (k cu cv : Fin 3) : Fin 3 := if cv = k then other k cu else cv
/-- reference colour ≠ k; a_e := [φ(e) = A k] -/
def A (k : Fin 3) : Fin 3 := if k = 0 then 1 else 0

/-- 299.1 (kernel, all 243 cases): the compensated colour flips along a certified transition. -/
theorem key : ∀ k cu cv cs ct : Fin 3, cu ≠ cv → cv ≠ cs →
    (cv = k → ct ≠ k ∧ ct ≠ cu ∧ ct ≠ cs) →
    decide (phi k cv cs = A k) = !decide (phi k cu cv = A k) := by decide

/-- 299.1 Generalised compensation theorem: under every colouring respecting `ne` and the
certified exclusion `D` of colour `k`, the certified state graph has only even closed walks. -/
theorem compensation {V : Type*} (ne : V → V → Prop) (D : V → Prop) (k : Fin 3)
    (c : V → Fin 3) (hne : ∀ x y, ne x y → c x ≠ c y) (hD : ∀ x, D x → c x ≠ k)
    {e : V × V} {n : ℕ} (h : WalkN (Trans ne D) e e n) : n % 2 = 0 := by
  refine closed_even (fun x => decide (phi k (c x.1) (c x.2) = A k)) ?_ h
  rintro ⟨u, v⟩ ⟨v', s⟩ ⟨h1, huv, hvs, hcert⟩
  have h1' : v = v' := h1
  subst h1'
  have huv' : ne u v := huv
  have hvs' : ne v s := hvs
  show decide (phi k (c v) (c s) = A k) = !decide (phi k (c u) (c v) = A k)
  rcases hcert with hDv | ⟨t, hDt, htu, hts⟩
  · exact key k (c u) (c v) (c s) k (hne _ _ huv') (hne _ _ hvs')
      (fun h => absurd h (hD v hDv))
  · exact key k (c u) (c v) (c s) (c t) (hne _ _ huv') (hne _ _ hvs')
      (fun _ => ⟨hD t hDt, hne t u htu, hne t s hts⟩)

/-- Owner's integer form: a_i + a_{i+1} = 1 around a closed sequence gives 2·Σa = L. -/
theorem parity_sum (a : ℕ → ℤ) (L : ℕ) (h : ∀ i < L, a i + a (i + 1) = 1) (hL : a L = a 0) :
    2 * ∑ i ∈ Finset.range L, a i = L := by
  have h1 : ∑ i ∈ Finset.range L, (a i + a (i + 1)) = L := by
    rw [Finset.sum_congr rfl (fun i hi => h i (Finset.mem_range.mp hi))]; simp
  rw [Finset.sum_add_distrib] at h1
  have s1 := Finset.sum_range_succ a L
  have s2 := Finset.sum_range_succ' a L
  linarith

theorem parity_sum_odd (a : ℕ → ℤ) (L : ℕ) (hodd : L % 2 = 1)
    (h : ∀ i < L, a i + a (i + 1) = 1) (hL : a L = a 0) : False := by
  have := parity_sum a L h hL
  omega

/-- Base case (centre w, D = N(w), k = c w): a certified odd closed walk refutes 3-colourability. -/
theorem no_three_colouring {V : Type*} (adj : V → V → Prop) (w : V) (c : V → Fin 3)
    (hc : ∀ x y, adj x y → c x ≠ c y) {e : V × V} {n : ℕ} (hn : n % 2 = 1)
    (h : WalkN (Trans adj (adj w)) e e n) : False := by
  have := compensation adj (adj w) (c w) c hc (fun x hx => (hc w x hx).symm) h
  omega

/-- 299.3 Soundness of the recogniser: reachability (e,0) ⇝ (e,1) in the double cover. -/
theorem recognise_sound {V : Type*} (adj : V → V → Prop) (w : V) (e : V × V)
    (h : Relation.ReflTransGen (DC (Trans adj (adj w))) (e, false) (e, true)) :
    ¬ ∃ c : V → Fin 3, ∀ x y, adj x y → c x ≠ c y := by
  rintro ⟨c, hc⟩
  obtain ⟨n, hn, hw⟩ := (odd_cycle_iff _ e).mpr h
  exact no_three_colouring adj w c hc hn hw

/-! ## 3. Positive Exact-One encoding (T297): decoding a solution gives a proper colouring -/

/-- Vertex clause EO(u_0,u_1,u_2); edge clause EO(u_a, v_a, s_{e,a}) with Boolean slack is
exactly u_a + v_a ≤ 1 (T297 §297.4). -/
theorem decode {V : Type*} (adj : V → V → Prop) (x : V → Fin 3 → ℤ)
    (hb : ∀ u a, x u a = 0 ∨ x u a = 1) (hv : ∀ u, x u 0 + x u 1 + x u 2 = 1)
    (he : ∀ u v, adj u v → ∀ a, x u a + x v a ≤ 1) :
    ∃ c : V → Fin 3, ∀ u v, adj u v → c u ≠ c v := by
  let c : V → Fin 3 := fun u => if x u 0 = 1 then 0 else if x u 1 = 1 then 1 else 2
  have key : ∀ u, x u (c u) = 1 := by
    intro u
    simp only [c]
    split_ifs with h0 h1
    · exact h0
    · exact h1
    · have := hv u
      rcases hb u 0 with a | a <;> rcases hb u 1 with b | b <;> omega
  refine ⟨c, fun u v huv heq => ?_⟩
  have h1 := key u
  have h2 := key v
  rw [← heq] at h2
  have := he u v huv (c u)
  linarith

/-- 299.4 The certificate refutes the actual Positive Exact-One instance: no Boolean solution
of the T297 encoding exists once a certified odd closed walk is exhibited. -/
theorem eo_refuted {V : Type*} (adj : V → V → Prop) (x : V → Fin 3 → ℤ)
    (hb : ∀ u a, x u a = 0 ∨ x u a = 1) (hv : ∀ u, x u 0 + x u 1 + x u 2 = 1)
    (he : ∀ u v, adj u v → ∀ a, x u a + x v a ≤ 1)
    (w : V) {e : V × V} {n : ℕ} (hn : n % 2 = 1) (h : WalkN (Trans adj (adj w)) e e n) :
    False := by
  obtain ⟨c, hc⟩ := decode adj x hb hv he
  exact no_three_colouring adj w c hc hn h

/-! ## 4. Mycielski graphs: every M(G) with G non-bipartite is rejected, iterates included -/

def myc {α : Type*} (G : α → α → Prop) : Option (α ⊕ α) → Option (α ⊕ α) → Prop
  | some (.inl a), some (.inl b) => G a b
  | some (.inl a), some (.inr b) => G a b
  | some (.inr a), some (.inl b) => G a b
  | some (.inr _), none => True
  | none, some (.inr _) => True
  | _, _ => False

theorem myc_symm {α : Type*} {G : α → α → Prop} (hs : ∀ a b, G a b → G b a) :
    ∀ x y, myc G x y → myc G y x
  | some (.inl a), some (.inl b), h => hs a b h
  | some (.inl a), some (.inr b), h => hs a b h
  | some (.inr a), some (.inl b), h => hs a b h
  | some (.inr _), none, _ => trivial
  | none, some (.inr _), _ => trivial
  | none, none, h => False.elim h
  | none, some (.inl _), h => False.elim h
  | some (.inl _), none, h => False.elim h

/-- line digraph of G (all non-backtracking-or-not continuations) -/
def Line {α : Type*} (G : α → α → Prop) (x y : α × α) : Prop := x.2 = y.1 ∧ G x.1 x.2 ∧ G y.1 y.2

theorem lift_line {α : Type*} {G : α → α → Prop} {a a1 y : α} {m : ℕ} (h : WalkN G a1 y m) :
    G a a1 → ∃ yp, G yp y ∧ WalkN (Line G) (a, a1) (yp, y) m := by
  induction h with
  | nil => intro hG; exact ⟨a, hG, .nil _⟩
  | @snoc b c n _ hbc ih =>
    intro hG
    obtain ⟨yp, hyp, hw⟩ := ih hG
    exact ⟨b, hbc, hw.snoc ⟨rfl, hyp, hbc⟩⟩

theorem line_odd {α : Type*} {G : α → α → Prop} {a : α} {n : ℕ} (h : WalkN G a a n)
    (hn : n % 2 = 1) : ∃ e k, k % 2 = 1 ∧ WalkN (Line G) e e k := by
  obtain ⟨a1, ha1, hw⟩ := walk_head h (by omega)
  obtain ⟨yp, hyp, hl⟩ := lift_line hw ha1
  exact ⟨(a, a1), n - 1 + 1, by omega, hl.snoc ⟨rfl, hyp, ha1⟩⟩

/-- 299.5 Mycielski: an odd closed walk in G yields a certified odd closed state walk in M(G)
with centre `none`; replacement t = shadow of the middle vertex. -/
theorem myc_fires {α : Type*} {G : α → α → Prop} (hs : ∀ a b, G a b → G b a) {a : α} {n : ℕ}
    (h : WalkN G a a n) (hn : n % 2 = 1) :
    ∃ e k, k % 2 = 1 ∧ WalkN (Trans (myc G) (myc G none)) e e k := by
  obtain ⟨e, k, hk, hl⟩ := line_odd h hn
  refine ⟨((some (Sum.inl e.1) : Option (α ⊕ α)), some (Sum.inl e.2)), k, hk, ?_⟩
  refine hl.map (fun p => ((some (Sum.inl p.1) : Option (α ⊕ α)), some (Sum.inl p.2))) ?_
  rintro ⟨u, v⟩ ⟨v', s⟩ ⟨h1, huv, hvs⟩
  have h1' : v = v' := h1
  subst h1'
  exact ⟨rfl, huv, hvs, Or.inr ⟨some (Sum.inr v), trivial, hs u v huv, hvs⟩⟩

theorem myc_not_three {α : Type*} {G : α → α → Prop} (hs : ∀ a b, G a b → G b a) {a : α}
    {n : ℕ} (h : WalkN G a a n) (hn : n % 2 = 1) :
    ¬ ∃ c : Option (α ⊕ α) → Fin 3, ∀ x y, myc G x y → c x ≠ c y := by
  rintro ⟨c, hc⟩
  obtain ⟨e, k, hk, hw⟩ := myc_fires hs h hn
  exact no_three_colouring (myc G) none c hc hk hw

/-- iterated Mycielski family from C₅: MA 1 = Grötzsch, MA 2 = M₅, … -/
def MT : ℕ → Type
  | 0 => Fin 5
  | k + 1 => Option (MT k ⊕ MT k)

def MA : (k : ℕ) → MT k → MT k → Prop
  | 0 => fun (a b : Fin 5) => (a.val + 1) % 5 = b.val ∨ (b.val + 1) % 5 = a.val
  | k + 1 => myc (MA k)

theorem MA_symm : ∀ k, ∀ a b, MA k a b → MA k b a
  | 0 => fun _ _ h => Or.symm h
  | k + 1 => myc_symm (MA_symm k)

theorem c5_walk : WalkN (MA 0) (0 : Fin 5) (0 : Fin 5) 5 := by
  refine .snoc (b := (4 : Fin 5)) (.snoc (b := (3 : Fin 5)) (.snoc (b := (2 : Fin 5))
    (.snoc (b := (1 : Fin 5)) (.snoc (b := (0 : Fin 5)) (.nil _) ?_) ?_) ?_) ?_) ?_
  all_goals exact Or.inl rfl

theorem MA_odd : ∀ k, ∃ (a : MT k) (n : ℕ), n % 2 = 1 ∧ WalkN (MA k) a a n
  | 0 => ⟨(0 : Fin 5), 5, rfl, c5_walk⟩
  | k + 1 => by
    obtain ⟨a, n, hn, h⟩ := MA_odd k
    exact ⟨(some (Sum.inl a) : Option (MT k ⊕ MT k)), n, hn, h.map (fun x => (some (Sum.inl x) : Option (MT k ⊕ MT k))) (fun _ _ h => h)⟩

/-- Every iterated Mycielski graph M^{k+1}(C₅) is rejected by the compensation certificate. -/
theorem iterated_rejected (k : ℕ) :
    (∃ e m, m % 2 = 1 ∧ WalkN (Trans (myc (MA k)) (myc (MA k) none)) e e m) ∧
    ¬ ∃ c : MT (k + 1) → Fin 3, ∀ x y, MA (k + 1) x y → c x ≠ c y := by
  obtain ⟨a, n, hn, h⟩ := MA_odd k
  exact ⟨myc_fires (MA_symm k) h hn, myc_not_three (MA_symm k) h hn⟩

/-! ## 5. Girth obstruction: for girth ≥ 5 the certified state graph is bipartite -/

/-- 299.6 Explicit potential: f(u,v) = 1 if v ∈ N(w); 0 if u ∈ N(w); else [u < v].
Case v ∈ N(w): s ∉ N(w) (no triangle). Case v ∉ N(w): s = u (else u v s t is a 4-cycle),
i.e. every outside position backtracks. Both cases flip f, so no odd closed walk exists. -/
theorem girth_bipartite {V : Type*} [LinearOrder V] (adj : V → V → Prop) (w : V)
    (irr : ∀ x, ¬ adj x x) (symm : ∀ x y, adj x y → adj y x)
    (tri : ∀ a b c, adj a b → adj b c → adj a c → False)
    (c4 : ∀ a b x y, a ≠ b → x ≠ y → adj a x → adj x b → adj a y → adj y b → False)
    {e : V × V} {n : ℕ} (h : WalkN (Trans adj (adj w)) e e n) : n % 2 = 0 := by
  classical
  refine closed_even (fun x : V × V =>
    if adj w x.2 then true else if adj w x.1 then false else decide (x.1 < x.2)) ?_ h
  rintro ⟨u, v⟩ ⟨v', s⟩ ⟨h1, huv, hvs, hcert⟩
  have h1' : v = v' := h1
  subst h1'
  have huv' : adj u v := huv
  have hvs' : adj v s := hvs
  show (if adj w s then true else if adj w v then false else decide (v < s)) =
    !(if adj w v then true else if adj w u then false else decide (u < v))
  by_cases hv : adj w v
  · have hs : ¬ adj w s := fun hs => tri w v s hv hvs' hs
    simp [hv, hs]
  · have hsu : s = u := by
      rcases hcert with hDv | ⟨t, hwt, htu, hts⟩
      · exact absurd hDv hv
      · by_contra hsu
        exact c4 u s v t (Ne.symm hsu) (fun hvt => hv (hvt ▸ hwt)) huv' hvs' (symm t u htu) hts
    rw [hsu]
    by_cases hu : adj w u
    · simp [hv, hu]
    · rcases lt_trichotomy u v with hl | hl | hl
      · simp [hv, hu, hl, not_lt.mpr hl.le]
      · exact absurd (hl ▸ huv') (irr v)
      · simp [hv, hu, hl, not_lt.mpr hl.le]

theorem girth_never_fires {V : Type*} [LinearOrder V] (adj : V → V → Prop) (w : V)
    (irr : ∀ x, ¬ adj x x) (symm : ∀ x y, adj x y → adj y x)
    (tri : ∀ a b c, adj a b → adj b c → adj a c → False)
    (c4 : ∀ a b x y, a ≠ b → x ≠ y → adj a x → adj x b → adj a y → adj y b → False) (e : V × V) :
    ¬ Relation.ReflTransGen (DC (Trans adj (adj w))) (e, false) (e, true) := by
  intro h
  obtain ⟨n, hn, hw⟩ := (odd_cycle_iff _ e).mpr h
  have := girth_bipartite adj w irr symm tri c4 hw
  omega

/-! ## 6. Probe rules for certified exclusions (semantic soundness of the closure) -/

/-- If every admissible colouring with c x = c y is refuted, c x ≠ c y is certified
(becomes a new `ne` fact); dually for c x ≠ c y (becomes an identification). -/
theorem probe_ne {V : Type*} (P : (V → Fin 3) → Prop) (x y : V)
    (h : ∀ c, P c → c x = c y → False) : ∀ c, P c → c x ≠ c y := fun c hc he => h c hc he

theorem probe_eq {V : Type*} (P : (V → Fin 3) → Prop) (x y : V)
    (h : ∀ c, P c → c x ≠ c y → False) : ∀ c, P c → c x = c y :=
  fun c hc => by_contra (h c hc)


/-- proper colouring -/
def Proper {V : Type*} (adj : V → V → Prop) (c : V → Fin 3) : Prop := ∀ a b, adj a b → c a ≠ c b

/-- y merged into x (y isolated), exactly as `comp.rs::merge` -/
def mergeAdj {V : Type*} (adj : V → V → Prop) (x y a b : V) : Prop :=
  a ≠ y ∧ b ≠ y ∧ (adj a b ∨ (a = x ∧ adj y b) ∨ (b = x ∧ adj a y))

def addAdj {V : Type*} (adj : V → V → Prop) (x y a b : V) : Prop :=
  adj a b ∨ (a = x ∧ b = y) ∨ (a = y ∧ b = x)

theorem merge_sound {V : Type*} {adj : V → V → Prop} {c : V → Fin 3} (hc : Proper adj c)
    {x y : V} (h : c x = c y) : Proper (mergeAdj adj x y) c := by
  rintro a b ⟨-, -, hab | ⟨rfl, hyb⟩ | ⟨rfl, hay⟩⟩
  · exact hc a b hab
  · rw [h]; exact hc y b hyb
  · rw [h]; exact hc a y hay

theorem add_sound {V : Type*} {adj : V → V → Prop} {c : V → Fin 3} (hc : Proper adj c)
    {x y : V} (h : c x ≠ c y) : Proper (addAdj adj x y) c := by
  rintro a b (hab | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
  · exact hc a b hab
  · exact h
  · exact Ne.symm h

/-- closure step Ne: merging refuted ⇒ every colouring of the current graph survives edge xy -/
theorem step_ne {V : Type*} {adj : V → V → Prop} {x y : V}
    (href : ¬ ∃ c, Proper (mergeAdj adj x y) c) :
    ∀ c, Proper adj c → Proper (addAdj adj x y) c :=
  fun c hc => add_sound hc (fun h => href ⟨c, merge_sound hc h⟩)

/-- closure step Eq: edge xy refuted ⇒ every colouring of the current graph survives merging -/
theorem step_eq {V : Type*} {adj : V → V → Prop} {x y : V}
    (href : ¬ ∃ c, Proper (addAdj adj x y) c) :
    ∀ c, Proper adj c → Proper (mergeAdj adj x y) c :=
  fun c hc => merge_sound hc (by_contra fun h => href ⟨c, add_sound hc h⟩)

end PNP001.T299

#print axioms PNP001.T299.odd_cycle_iff
#print axioms PNP001.T299.compensation
#print axioms PNP001.T299.parity_sum_odd
#print axioms PNP001.T299.recognise_sound
#print axioms PNP001.T299.eo_refuted
#print axioms PNP001.T299.iterated_rejected
#print axioms PNP001.T299.girth_never_fires
#print axioms PNP001.T299.probe_eq
#print axioms PNP001.T299.step_ne
#print axioms PNP001.T299.step_eq
