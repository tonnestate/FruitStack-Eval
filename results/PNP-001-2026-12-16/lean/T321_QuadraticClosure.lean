/-
PNP-001 T321–T324 — integrated quadratic closure (owner directive 2026-12-04; formalised by Claude).
Implementation: checks/t316/src/bin/t321.rs.
Colour value v = L(x) ∈ F₂² = (L₁, L₂). Nonzero indicator q = L₁ + L₂ + L₁L₂, polar form B(u,v) = q(u+v)+q(u)+q(v).
§1 q is the nonzero indicator; B = det (the rank-two alternating / Pfaffian form); B alternating, biadditive.
§2 plane identity Σ_{plane} q = B(a,b) (T320 plane_rank is B(a,b) = 0); XOR rule q(a)+q(b)+q(a+b) = 0 on planes of
   nonzero values; one known direction ⇒ exactly one of q(a), q(a+b) vanishes (2-SAT / XOR variable).
§3 kernel radical: q(t) = 0 ⇒ B(t,·) = 0 and q(t + y) = q(y); incompatible pairs (Gaussian test) are sound.
§4 polarization over lists and odd-dependency absorption: Σ c_i = 0, all q(c_i) = 1 ⇒ Σ_{i<j} q(c_i + c_j) = |D|.
-/
import Mathlib

namespace T321

set_option synthInstance.maxSize 100000

abbrev V := Fin 2 × Fin 2

def q (v : V) : Fin 2 := v.1 + v.2 + v.1 * v.2
def B (u v : V) : Fin 2 := q (u + v) + q u + q v

/-! ## 1. Indicator and polar form -/

theorem q_indicator : ∀ v : V, q v = 1 ↔ v ≠ 0 := by decide
theorem q_zero : ∀ v : V, q v = 0 ↔ v = 0 := by decide
/-- B is the determinant: the rank-two alternating (Pfaffian) form. -/
theorem B_det : ∀ u v : V, B u v = u.1 * v.2 + u.2 * v.1 := by decide
theorem B_alt : ∀ v : V, B v v = 0 := by decide
theorem B_symm : ∀ u v : V, B u v = B v u := by decide
theorem B_add : ∀ c x y : V, B c (x + y) = B c x + B c y := by decide
theorem B_zero : ∀ c : V, B c 0 = 0 := by decide
/-- For two colours (q = 1): B(c, c') = q(c + c') = [c ≠ c']. -/
theorem B_colours : ∀ c c' : V, q c = 1 → q c' = 1 → B c c' = q (c + c') := by decide

/-! ## 2. Planes -/

theorem plane_sum : ∀ p a b : V, q p + q (p + a) + q (p + b) + q (p + a + b) = B a b := by decide

/-- XOR rule on a plane of nonzero values (contains T320 plane_rank / forced_equality). -/
theorem plane_xor : ∀ p a b : V, q p = 1 → q (p + a) = 1 → q (p + b) = 1 → q (p + a + b) = 1 →
    q a + q b + q (a + b) = 0 := by decide

/-- One known direction: exactly one of q(a), q(a+b) is zero. -/
theorem one_known : ∀ p a b : V, q p = 1 → q (p + a) = 1 → q (p + b) = 1 → q (p + a + b) = 1 → q b = 1 →
    q a + q (a + b) = 1 := by decide

/-! ## 3. Kernel radical and incompatible pairs -/

theorem kernel_radical : ∀ t y : V, q t = 0 → B t y = 0 ∧ q (t + y) = q y := by decide

/-- Gaussian incompatibility: if c = t + t' + w with w, t, t' all in the kernel then q c = 0; hence c ∈ span(W,t,t')
with q c = 1 forbids q t = q t' = 0 (clause q t = 1 ∨ q t' = 1). -/
theorem incompatible {X : Type*} [AddCommGroup X] (L : X →+ V) (c t t' w : X) (hc : c = t + t' + w)
    (ht : L t = 0) (ht' : L t' = 0) (hw : L w = 0) : q (L c) = 0 := by
  rw [hc, map_add, map_add, ht, ht', hw]; decide

/-! ## 4. Polarization and odd-dependency absorption -/

/-- parity of a natural number in Fin 2 -/
def par : ℕ → Fin 2
  | 0 => 0
  | n + 1 => par n + 1

def bsum : List V → Fin 2
  | [] => 0
  | c :: l => (l.map (B c)).sum + bsum l

theorem B_sum (c : V) : ∀ l : List V, B c l.sum = (l.map (B c)).sum := by
  intro l; induction l with
  | nil => exact B_zero c
  | cons x l ih => rw [List.sum_cons, B_add, ih, List.map_cons, List.sum_cons]

theorem q_add : ∀ x y : V, q (x + y) = q x + q y + B x y := by decide

/-- Polarization: q(Σ c_i) = Σ q(c_i) + Σ_{i<j} B(c_i, c_j). -/
theorem polar : ∀ l : List V, q l.sum = (l.map q).sum + bsum l := by
  intro l; induction l with
  | nil => decide
  | cons c l ih =>
    rw [List.sum_cons, q_add, ih, B_sum, List.map_cons, List.sum_cons, bsum]; abel

/-- Odd-dependency absorption: a dependency of colours (Σ c_i = 0, all q(c_i) = 1) forces
Σ_{i<j} B(c_i,c_j) = |D| (mod 2); with B_colours each term is q(c_i + c_j), a linear equation on pair indicators. -/
theorem dependency_parity (l : List V) (h0 : l.sum = 0) (h1 : ∀ c ∈ l, q c = 1) :
    bsum l = par l.length := by
  have hp := polar l
  rw [h0] at hp
  have hm : (l.map q).sum = par l.length := by
    clear h0 hp; induction l with
    | nil => rfl
    | cons c l ih =>
      rw [List.map_cons, List.sum_cons, h1 c (List.mem_cons_self ..),
        ih (fun d hd => h1 d (List.mem_cons_of_mem _ hd)), List.length_cons, par]; abel
  rw [hm] at hp
  have : ∀ a b : Fin 2, (0 : Fin 2) = a + b → b = a := by decide
  exact this _ _ (by simpa [q] using hp)

end T321
