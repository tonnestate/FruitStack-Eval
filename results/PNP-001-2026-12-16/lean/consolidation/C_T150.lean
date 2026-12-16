-- theory/T150-recursive-nonlinear-self-completion-2026-11-29.md Z.44 (Mechanismus Z.31-41): "Lemma S (PROVED, checked). A(new) ⊆ A(R1) ∪ A(R2)."
-- Mechanismus Z.32-38: R ist Indikator von A(R) = {F = 0}, F(R) Raum affiner Funktionen; Kopplung: Gauß liefert 1 = f1 + f2 (f_i ∈ F_i),
-- F_i = G_i ⊕ ⟨f_i⟩; neue Relation F = G1 + G2.
-- Formalisiert allgemein (Beweis des Berichts: an x ∈ A(G1+G2) ist f1(x)+f2(x)=1, also verschwindet ein f_i und damit F_i):
-- Funktionen X → ZMod 2 auf beliebiger Menge X, F_i ≤ G_i ⊔ span{f_i}. Offene Annahmen: keine (Affinität wird nicht benötigt).
import Mathlib.LinearAlgebra.Span.Defs
import Mathlib.LinearAlgebra.Pi
import Mathlib.Data.ZMod.Basic

namespace C_T150

variable {X : Type*}

/-- Nullstellenmenge A(F) eines Funktionenraums. -/
def A (F : Submodule (ZMod 2) (X → ZMod 2)) : Set X := {x | ∀ f ∈ F, f x = 0}

theorem lemma_S (G1 G2 F1 F2 : Submodule (ZMod 2) (X → ZMod 2)) (f1 f2 : X → ZMod 2)
    (h1 : F1 ≤ G1 ⊔ Submodule.span (ZMod 2) {f1}) (h2 : F2 ≤ G2 ⊔ Submodule.span (ZMod 2) {f2})
    (hf1 : f1 ∈ F1) (hf2 : f2 ∈ F2) (hsum : f1 + f2 = 1) :
    A (G1 ⊔ G2) ⊆ A F1 ∪ A F2 := by
  intro x hx
  -- Auswertung an x als lineare Abbildung; G_i ⊆ ker
  let ev : (X → ZMod 2) →ₗ[ZMod 2] ZMod 2 := LinearMap.proj x
  have hG1 : G1 ≤ LinearMap.ker ev := fun g hg => hx g (Submodule.mem_sup_left hg)
  have hG2 : G2 ≤ LinearMap.ker ev := fun g hg => hx g (Submodule.mem_sup_right hg)
  have hs : f1 x + f2 x = 1 := by simpa using congrFun hsum x
  have key : ∀ (G F : Submodule (ZMod 2) (X → ZMod 2)) (f : X → ZMod 2),
      G ≤ LinearMap.ker ev → F ≤ G ⊔ Submodule.span (ZMod 2) {f} → f x = 0 → x ∈ A F := by
    intro G F f hG hF hfx g hg
    have hspan : Submodule.span (ZMod 2) {f} ≤ LinearMap.ker ev := by
      rw [Submodule.span_le]; intro y hy; rw [Set.mem_singleton_iff.mp hy]; exact hfx
    exact (hF.trans (sup_le hG hspan)) hg
  have : f1 x = 0 ∨ f2 x = 0 := by
    revert hs; generalize f1 x = a; generalize f2 x = b; revert a b; decide
  rcases this with h | h
  · exact Or.inl (key G1 F1 f1 hG1 h1 h)
  · exact Or.inr (key G2 F2 f2 hG2 h2 h)

end C_T150

#print axioms C_T150.lemma_S
