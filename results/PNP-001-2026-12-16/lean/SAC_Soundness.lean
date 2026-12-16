/-! PNP-001 SAC decoder soundness (director, 2026-12-05). Core Lean 4.35, no Mathlib.
Cook relation over a clause list: y Boolean (0/1 in Int) and every clause has integer sum 1.
(1) Every integer combination of clause equations holds for every certificate (soundness of the
    Z stage, hence also of F2/F3 stages after reduction mod p).
(2) Unit-propagation rules of exact-one are sound.
(3) SAC refutation is sound: if both values of a variable lead to a contradiction, no certificate exists. -/

def Clause := Nat × Nat × Nat
def lhs (y : Nat → Int) (c : Clause) : Int := y c.1 + y c.2.1 + y c.2.2
def Bool01 (y : Nat → Int) : Prop := ∀ i, y i = 0 ∨ y i = 1
def CookR (cl : List Clause) (y : Nat → Int) : Prop := Bool01 y ∧ ∀ c ∈ cl, lhs y c = 1

/-- (1) integer combinations: Σ λ·lhs = Σ λ for clauses of the instance. -/
theorem combo_sound (cl : List Clause) (y : Nat → Int) (h : CookR cl y) :
    ∀ (comb : List (Int × Clause)), (∀ p ∈ comb, p.2 ∈ cl) →
      (comb.map (fun p => p.1 * lhs y p.2)).foldr (· + ·) 0 = (comb.map (fun p => p.1)).foldr (· + ·) 0 := by
  intro comb hmem
  induction comb with
  | nil => rfl
  | cons p rest ih =>
    have hp : lhs y p.2 = 1 := h.2 p.2 (hmem p (List.mem_cons_self ..))
    have hr := ih (fun q hq => hmem q (List.mem_cons_of_mem _ hq))
    simp only [List.map_cons, List.foldr_cons, hp, Int.mul_one, hr]

/-- (2a) one variable at 1 forces the other two to 0. -/
theorem unit_one (y : Nat → Int) (hb : Bool01 y) (a b c : Nat) (hc : y a + y b + y c = 1) (ha : y a = 1) :
    y b = 0 ∧ y c = 0 := by
  rcases hb b with h1 | h1 <;> rcases hb c with h2 | h2 <;> simp_all <;> omega

/-- (2b) two variables at 0 force the third to 1. -/
theorem unit_zero (y : Nat → Int) (a b c : Nat) (hc : y a + y b + y c = 1) (ha : y a = 0) (hb' : y b = 0) :
    y c = 1 := by omega

/-- (3) SAC refutation: if fixing i to 0 and fixing i to 1 are each incompatible with R, R is empty. -/
theorem sac_sound (cl : List Clause) (i : Nat)
    (h0 : ∀ y, CookR cl y → y i = 0 → False) (h1 : ∀ y, CookR cl y → y i = 1 → False) :
    ∀ y, ¬ CookR cl y := by
  intro y hy
  rcases hy.1 i with h | h
  · exact h0 y hy h
  · exact h1 y hy h

/-! (4) Boolean row resolution over a modulus p (the F2/F3 stage): a derived row Σ a_j y_j ≡ b (mod p)
over a support S. If every Boolean assignment of S satisfying the row gives value v to variable k,
then every Boolean y satisfying the row has y k = v. Stated over an explicit finite support list. -/

def rowVal (a : Nat → Int) (S : List Nat) (y : Nat → Int) : Int := (S.map (fun j => a j * y j)).foldr (· + ·) 0

theorem row_resolution_sound (p : Int) (a : Nat → Int) (b : Int) (S : List Nat) (k : Nat) (v : Int)
    (hforce : ∀ z : Nat → Int, Bool01 z → (rowVal a S z - b) % p = 0 → z k = v)
    (y : Nat → Int) (hb : Bool01 y) (hrow : (rowVal a S y - b) % p = 0) : y k = v :=
  hforce y hb hrow
