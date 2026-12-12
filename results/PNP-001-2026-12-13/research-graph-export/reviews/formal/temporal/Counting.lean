import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

/-! PNP-001 T129, Lean L04 (abstract non-surjectivity) and L05 (circuit counting, B2 basis).

Gate model (L05):
* basis B2: a gate type is `g : Fin 16`, the truth table of a binary Boolean function, g(a,b) = bit (2a+b) of g;
* nodes 0..n-1 are inputs, node n+j is gate j (topological numbering);
* each gate names two predecessor nodes in `Fin (n+s)`; admissible means index < n+j. Non-admissible descriptions still
  evaluate (an out-of-range read gives `false`), so the descriptions OVER-approximate all circuits;
* the output is the last gate. A circuit with fewer than s gates is padded with dummy gates (projection), so
  "size <= s" circuits are covered by exactly-s descriptions;
* number of descriptions = (16 (n+s)^2)^s (`card_desc`).
A hard prefix (L04 + L05) avoids the evaluation image of ALL descriptions, hence every admissible circuit of size <= s.
NOT covered here: that every function with a size-<=s circuit equals `evalDesc` of some description (padding argument);
that statement is paper-only (L1). -/

namespace PNP001.Counting

/-- L04: a map between finite types with |A| < |B| is not surjective. -/
theorem not_surjective_of_card_lt {A B : Type} [Fintype A] [Fintype B] (F : A → B)
    (h : Fintype.card A < Fintype.card B) : ¬ Function.Surjective F :=
  fun hs => absurd (Fintype.card_le_of_surjective F hs) (not_le.2 h)

/-- L04 specialised: M < 2^k gives a prefix outside the image. -/
theorem exists_prefix_outside {A : Type} [Fintype A] (k : ℕ) (F : A → (Fin k → Bool))
    (h : Fintype.card A < 2 ^ k) : ∃ p : Fin k → Bool, ∀ a, F a ≠ p := by
  have hB : Fintype.card (Fin k → Bool) = 2 ^ k := by simp
  have := not_surjective_of_card_lt F (hB ▸ h)
  simp only [Function.Surjective, not_forall, not_exists] at this
  exact this

/-- A B2 circuit description with n inputs and s gates. -/
abbrev Desc (n s : ℕ) := Fin s → (Fin 16 × Fin (n + s) × Fin (n + s))

theorem card_desc (n s : ℕ) : Fintype.card (Desc n s) = (16 * (n + s) ^ 2) ^ s := by
  simp [Desc, Fintype.card_prod, Fintype.card_fin, sq]

/-- Gate semantics. -/
def gateOp (g : Fin 16) (a b : Bool) : Bool := g.val.testBit (2 * a.toNat + b.toNat)

/-- Node values after evaluating gates 0..j-1, as a list (inputs first). -/
def evalNodes {n s : ℕ} (d : Desc n s) (x : Fin n → Bool) : List Bool :=
  (List.finRange s).foldl
    (fun vals j => vals ++ [gateOp (d j).1 (vals.getD (d j).2.1 false) (vals.getD (d j).2.2 false)])
    (List.ofFn x)

/-- Output = last node (an input if s = 0). -/
def evalDesc {n s : ℕ} (d : Desc n s) (x : Fin n → Bool) : Bool := (evalNodes d x).getLastD false

/-- The i-th input in binary order: bit j of i is x_j (x_0 least significant). For k > 2^n the inputs alias;
the truth-table reading of `hard_prefix_circuits` needs k <= 2^n (n >= 12 for s = n^2). -/
def inputOf (n : ℕ) (i : ℕ) : Fin n → Bool := fun j => i.testBit j

/-- L04 + L05: if (16 (n+s)^2)^s < 2^k, some length-k prefix is produced by no description. -/
theorem hard_prefix_circuits (n s k : ℕ) (h : (16 * (n + s) ^ 2) ^ s < 2 ^ k) :
    ∃ p : Fin k → Bool, ∀ d : Desc n s, ∃ i : Fin k, evalDesc d (inputOf n i) ≠ p i := by
  obtain ⟨p, hp⟩ := exists_prefix_outside k (fun d : Desc n s => fun i => evalDesc d (inputOf n i))
    (by rw [card_desc]; exact h)
  refine ⟨p, fun d => ?_⟩
  by_contra hc; push Not at hc
  exact hp d (funext hc)

/-- The concrete choice k = s(6 + 2 floor(log2(n+s))) + 1 satisfies the hypothesis (s >= 1). -/
theorem k_suffices (n s : ℕ) (hs : 1 ≤ s) :
    (16 * (n + s) ^ 2) ^ s < 2 ^ (s * (4 + 2 * (Nat.log 2 (n + s) + 1)) + 1) := by
  have hb : n + s < 2 ^ (Nat.log 2 (n + s) + 1) := Nat.lt_pow_succ_log_self (by norm_num) _
  have h1 : 16 * (n + s) ^ 2 < 2 ^ (4 + 2 * (Nat.log 2 (n + s) + 1)) := by
    rw [pow_add, pow_mul]
    have : (n + s) ^ 2 < (2 ^ (Nat.log 2 (n + s) + 1)) ^ 2 := Nat.pow_lt_pow_left hb (by norm_num)
    calc 16 * (n + s) ^ 2 < 16 * (2 ^ (Nat.log 2 (n + s) + 1)) ^ 2 := by omega
      _ = 2 ^ 4 * (2 ^ 2) ^ (Nat.log 2 (n + s) + 1) := by rw [← pow_mul, ← pow_mul, mul_comm 2]; norm_num
  calc (16 * (n + s) ^ 2) ^ s < (2 ^ (4 + 2 * (Nat.log 2 (n + s) + 1))) ^ s :=
        Nat.pow_lt_pow_left h1 (by omega)
    _ = 2 ^ (s * (4 + 2 * (Nat.log 2 (n + s) + 1))) := by rw [← pow_mul, mul_comm]
    _ < 2 ^ (s * (4 + 2 * (Nat.log 2 (n + s) + 1)) + 1) := Nat.pow_lt_pow_right (by norm_num) (by omega)

end PNP001.Counting

#print axioms PNP001.Counting.not_surjective_of_card_lt
#print axioms PNP001.Counting.exists_prefix_outside
#print axioms PNP001.Counting.card_desc
#print axioms PNP001.Counting.hard_prefix_circuits
#print axioms PNP001.Counting.k_suffices
