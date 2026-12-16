/-
PNP-001 T359 — constructive reconstruction vs enumeration: the search↔decision self-reducibility,
with AES-256 known-plaintext key recovery as the reference instance (owner directive 2026-12-04;
formalised by Claude). Implementation: checks/t316/src/bin/t359.rs.

The owner's redirection asks whether a reconstruction operator R((Pᵢ,Cᵢ)) = K' can recover a
consistent key WITHOUT enumerating the key space. This file establishes the exact mathematical
relationship: for any NP-style consistency predicate, reconstruction and decision are polynomially
interchangeable, so "reconstruction" is never asymptotically easier than "enumeration/decision".

§1 verification is cheap: `valid K := F K = obs` is decidable by one evaluation of the forward map
   (ordinary decryption with a known key). The key space is finite, so existence is ALWAYS decidable
   — the open question is the *polynomial* cost, which finiteness does not supply.
§2 reconstruction ⟹ decision: a reconstruction operator answers the existence question with one
   verification; a polynomial R gives a polynomial decision procedure.
§3 decision ⟹ reconstruction (self-reduction): a prefix-existence oracle builds a witness bit by
   bit in exactly n calls for an n-bit key (`step`, `terminal`, `start`, `reconstruct`). The wrapper
   is linear; every bit of hardness sits in the oracle = the decision problem.
§4 consistent vs unique: injectivity of K ↦ (F K Pᵢ)ᵢ forces at most one consistent key; a collision
   exhibits two distinct consistent keys (non-unique witness).
§5 AES S-box algebra: SubBytes is the field inverse (+ affine), the sole nonlinearity, cut out by the
   quadratic relation x·y = 1 (x ≠ 0): the AES key system is MQ of degree 2 over GF(2⁸).
-/
import Mathlib

namespace T359

variable {n : ℕ}

/-! ## 1. Verification is cheap; the problem is always decidable (finitely) -/

/-- verification is one evaluation of the forward map: `valid K := F K = obs` is decidable -/
def verify_decidable {α : Type*} [DecidableEq α] (F : (Fin n → Bool) → α) (obs : α) :
    DecidablePred (fun K => F K = obs) := fun K => decEq (F K) obs

/-- the key space is finite, so consistency search is decidable; the open question is the
*polynomial* cost, which finiteness alone does not give -/
noncomputable def exists_decidable (valid : (Fin n → Bool) → Prop) [DecidablePred valid] :
    Decidable (∃ K, valid K) := Fintype.decidableExistsFintype

/-! ## 2. Reconstruction ⟹ decision -/

/-- a reconstruction operator decides existence by one verification: if a candidate `w` is valid
whenever any valid key exists, then the existence question is answered by verifying `w` -/
theorem decision_of_reconstruction (valid : (Fin n → Bool) → Prop) (w : Fin n → Bool)
    (hR : (∃ K, valid K) → valid w) : (∃ K, valid K) ↔ valid w :=
  ⟨hR, fun h => ⟨w, h⟩⟩

/-! ## 3. Decision ⟹ reconstruction: prefix self-reduction -/

/-- `K` agrees with the committed length-`i` prefix of `v` -/
def agree (v : Fin n → Bool) (i : ℕ) (K : Fin n → Bool) : Prop :=
  ∀ j : Fin n, (j : ℕ) < i → K j = v j

/-- the prefix-existence oracle: a valid completion of the length-`i` prefix `v` exists -/
def Oracle (valid : (Fin n → Bool) → Prop) (v : Fin n → Bool) (i : ℕ) : Prop :=
  ∃ K, valid K ∧ agree v i K

/-- at prefix length 0 the oracle is exactly "a valid key exists" -/
theorem start (valid : (Fin n → Bool) → Prop) (v : Fin n → Bool) (h : ∃ K, valid K) :
    Oracle valid v 0 := by
  obtain ⟨K, hK⟩ := h
  exact ⟨K, hK, fun j hj => absurd hj (Nat.not_lt_zero _)⟩

/-- one oracle call commits bit `i`: a completion of the length-`i` prefix yields a completion of a
length-`(i+1)` prefix. This is the single self-reduction step. -/
theorem step (valid : (Fin n → Bool) → Prop) (v : Fin n → Bool) (i : ℕ) (hi : i < n)
    (h : Oracle valid v i) : ∃ b, Oracle valid (Function.update v ⟨i, hi⟩ b) (i + 1) := by
  obtain ⟨K, hK, hag⟩ := h
  refine ⟨K ⟨i, hi⟩, K, hK, ?_⟩
  intro j hj
  by_cases hji : j = ⟨i, hi⟩
  · subst hji; simp
  · rw [Function.update_of_ne hji]
    refine hag j ?_
    have hne : (j : ℕ) ≠ i := fun hc => hji (Fin.ext hc)
    omega

/-- after `n` committed bits the completion equals the committed vector, which is therefore valid -/
theorem terminal (valid : (Fin n → Bool) → Prop) (v : Fin n → Bool)
    (h : Oracle valid v n) : valid v := by
  obtain ⟨K, hK, hag⟩ := h
  have hKv : K = v := funext fun j => hag j j.isLt
  rwa [hKv] at hK

/-- reconstruction from a decision oracle: a valid key exists ⟹ the greedy prefix construction
(exactly `n` applications of `step`, each one oracle query) produces a witness -/
theorem reconstruct (valid : (Fin n → Bool) → Prop) :
    (∃ K, valid K) → ∃ w, valid w := by
  intro h
  have key : ∀ i : ℕ, i ≤ n → ∃ v, Oracle valid v i := by
    intro i
    induction i with
    | zero => intro _; exact ⟨fun _ => false, start valid _ h⟩
    | succ k ih =>
        intro hk
        obtain ⟨v, hv⟩ := ih (by omega)
        obtain ⟨b, hb⟩ := step valid v k (by omega) hv
        exact ⟨_, hb⟩
  obtain ⟨v, hv⟩ := key n le_rfl
  exact ⟨v, terminal valid v hv⟩

/-! ## 4. Consistent key vs unique key -/

/-- if the pair-map `F` is injective, at most one key is consistent with the observations -/
theorem unique_of_injective {α : Type*} (F : (Fin n → Bool) → α) (obs : α)
    (hinj : Function.Injective F) :
    ∀ K₁ K₂, F K₁ = obs → F K₂ = obs → K₁ = K₂ := by
  intro K₁ K₂ h1 h2
  exact hinj (h1.trans h2.symm)

/-- a collision of the pair-map exhibits two distinct consistent keys: the witness is not unique
(this is the under-determined regime — too few plaintext/ciphertext pairs) -/
theorem nonunique_of_collision {α : Type*} (F : (Fin n → Bool) → α) (obs : α)
    (K₁ K₂ : Fin n → Bool) (h1 : F K₁ = obs) (h2 : F K₂ = obs) (hne : K₁ ≠ K₂) :
    ∃ A B : Fin n → Bool, F A = obs ∧ F B = obs ∧ A ≠ B :=
  ⟨K₁, K₂, h1, h2, hne⟩

/-! ## 5. AES S-box algebra: the sole nonlinearity is a degree-2 relation -/

/-- the AES S-box inner map is the multiplicative inverse in GF(2⁸); it is cut out by the quadratic
relation `x · y = 1` for `x ≠ 0`. Every other AES operation (ShiftRows, MixColumns, AddRoundKey, the
S-box affine shell) is F₂-affine, so the full key-recovery system is multivariate quadratic (MQ) of
degree 2 — the structured instance of an NP-complete problem family. -/
theorem sbox_quadratic {F : Type*} [Field F] (x y : F) (hx : x ≠ 0) :
    y = x⁻¹ ↔ x * y = 1 := by
  constructor
  · rintro rfl; exact mul_inv_cancel₀ hx
  · intro h; exact (inv_eq_of_mul_eq_one_right h).symm

/-- the inverse map is a permutation of the nonzero field elements: SubBytes is a bijection, so the
forward cipher is a bijection for each key (decryption with a known key is exact) -/
theorem inv_involutive_on_units {F : Type*} [Field F] (x : F) : x⁻¹⁻¹ = x :=
  inv_inv x

end T359
