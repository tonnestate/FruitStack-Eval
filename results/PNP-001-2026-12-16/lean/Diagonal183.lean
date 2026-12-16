/-!
# PNP-001, Lemmas 183.59 / 183.60 / (W): logical skeleton, machine-checked

Abstract setting, parametric in the clocked run predicate `acc`:
* `acc M x = true`  ⇔  machine `M` accepts input `x` within the clock τ₂ = n·2^{n²}.
* `code x`          :  the machine addressed by input `x` (diagonal coding).
* `D x := !acc (code x) x`  (the diagonaliser D_U).
* A certificate format is a predicate `E` ("a certificate of size ≤ B exists").
  * **Soundness:** `E x → acc (code x) x = false`.
* A searcher `k` decides `E` **within the clock**: `acc k x = true ↔ E x`.
  * This is the quantitative premise. Paper proof: under the assumption, k runs in poly(B)^c ≪ τ₂ (T183 §37).
  * It enters here only as a hypothesis.

Because every statement is parametric in `acc`, each proof is valid for every
oracle model: the skeleton **relativises** (formal form of the remark in T183 183.59).
-/

namespace PNP001

variable {X Mach : Type} (acc : Mach → X → Bool) (code : X → Mach)

/-- The diagonaliser D_U. -/
def D (x : X) : Bool := !acc (code x) x

/-- **Lemma 183.59 / 183.60 (skeleton).** A sound format whose clocked searcher is `k`
is incomplete on the diagonal input of `k`: no certificate exists, yet `D x = true`. -/
theorem diagonal_incomplete (E : X → Prop)
    (sound : ∀ x, E x → acc (code x) x = false)
    (k : Mach) (decides : ∀ x, acc k x = true ↔ E x)
    (x : X) (hx : code x = k) :
    ¬ E x ∧ D acc code x = true := by
  have hE : ¬ E x := by
    intro h
    have h1 := sound x h
    rw [hx] at h1
    have h2 := (decides x).mpr h
    rw [h1] at h2
    exact Bool.false_ne_true h2
  refine ⟨hE, ?_⟩
  have h3 : acc k x = false := by
    cases h : acc k x with
    | false => rfl
    | true => exact absurd ((decides x).mp h) hE
  simp [D, hx, h3]

/-- **(W) cannot hold together with a clocked searcher.** Completeness on the
searcher's own diagonal input contradicts 183.60. This is the formal content of
"(W) ⇔ no fast searcher". -/
theorem W_excludes_searcher (E : X → Prop)
    (sound : ∀ x, E x → acc (code x) x = false)
    (k : Mach) (decides : ∀ x, acc k x = true ↔ E x)
    (x : X) (hx : code x = k)
    (complete : D acc code x = true → E x) : False :=
  let h := diagonal_incomplete acc code E sound k decides x hx
  h.1 (complete h.2)

/-- Uniform form (183.60): for every sound format and every clocked searcher of it,
completeness fails on some diagonal input, provided the coding is surjective onto machines. -/
theorem every_format_incomplete (surj : ∀ M : Mach, ∃ x, code x = M)
    (E : X → Prop) (sound : ∀ x, E x → acc (code x) x = false)
    (k : Mach) (decides : ∀ x, acc k x = true ↔ E x) :
    ∃ x, ¬ E x ∧ D acc code x = true :=
  let ⟨x, hx⟩ := surj k
  ⟨x, diagonal_incomplete acc code E sound k decides x hx⟩

end PNP001
