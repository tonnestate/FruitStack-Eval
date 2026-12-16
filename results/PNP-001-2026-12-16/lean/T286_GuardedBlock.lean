import Mathlib

/-!
# PNP-001 · T286 — Guarded affine elimination: normalisation and the cofactor identity

Provenance: V26 (https://zenodo.org/records/24747741, unchanged); T277, T278, T283, T284.
The d-ary normalisation and guarded block elimination are from the T285/T286 owner
directive. NEW (Claude, 2026-12-03), kernel-verified:
* 286.1 `normalise_d`: ∏ⱼ(x+ℓⱼ) = (x+ℓ₁)∏_{j≥2}(1+ℓ₁+ℓⱼ) for every d ≥ 1;
* 286.2 `guarded_row`: g(aᵀX+v) = 0 ⇔ g·aᵀX = g·v (guarded rows = rows of DA X = Dv);
* 286.3 `cofactor_form`: EVERY constraint C(x,Y)=0 is guarded-affine in x with
  guard g = C|₀ ⊕ C|₁, right-hand side v = C|₀ and side condition C|₀·C|₁ = 0;
* 286.4 `b1_is_shannon`: eliminating x from that form leaves exactly C|₀·C|₁ = 0,
  i.e. the T278 Shannon product Qₓ(C).
-/

namespace PNP001.T286

theorem normalise : ∀ x a b : ZMod 2, (x + a) * (x + b) = (x + a) * (1 + a + b) := by decide

/-- 286.1 -/
theorem normalise_d (x l₁ : ZMod 2) (L : List (ZMod 2)) :
    (x + l₁) * (L.map (x + ·)).prod = (x + l₁) * (L.map (1 + l₁ + ·)).prod := by
  induction L with
  | nil => simp
  | cons l L ih =>
    simp only [List.map_cons, List.prod_cons]
    linear_combination (L.map (x + ·)).prod * normalise x l₁ l + (1 + l₁ + l) * ih

/-- 286.2 -/
theorem guarded_row : ∀ g a v : ZMod 2, g * (a + v) = 0 ↔ g * a = g * v := by decide

/-- 286.3 A Boolean constraint `C(x) = C₀ + x(C₀ + C₁)` (Shannon form over F₂). -/
theorem cofactor_form : ∀ c₀ c₁ x : ZMod 2,
    c₀ + x * (c₀ + c₁) = 0 ↔ (c₀ * c₁ = 0 ∧ (c₀ + c₁) * (x + c₀) = 0) := by decide

/-- 286.4 -/
theorem b1_is_shannon : ∀ c₀ c₁ : ZMod 2,
    (∃ x, c₀ * c₁ = 0 ∧ (c₀ + c₁) * (x + c₀) = 0) ↔ c₀ * c₁ = 0 := by decide

end PNP001.T286

#print axioms PNP001.T286.normalise_d
#print axioms PNP001.T286.cofactor_form
#print axioms PNP001.T286.b1_is_shannon
