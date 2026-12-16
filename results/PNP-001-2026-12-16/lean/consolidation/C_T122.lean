-- theory/T122-transcript-lemma-syndrome-compression-2026-11-29.md Z.8 und Z.18: "A product set inside the equality relation covers <= 1 diagonal point (checked exhaustively for B = 3)." "The 4-error collision {0,1,2,3} at r = 2 is confirmed."
-- Formalisiert: Rechtecklemma allgemein (jeder Typ, also auch {0,1}^B, B = 3); Kollision: Fehler mit Träger {0,1,2,3}
-- (Positionen als Elemente 0..3 von GF(2^k), Addition = XOR) hat s_0 = 4 mod 2 = 0 und s_1 = 0⊕1⊕2⊕3 = 0.
-- NICHT formalisiert: Syndrom-Lemma (Vandermonde über GF(2^k)), Summenschranke Σ_α 2^{w_α} ≥ 2^{2B}.
namespace C_T122

theorem rectangle {α : Type} (A B : α → Prop) (h : ∀ x, A x → ∀ y, B y → x = y) :
    ∀ x y, A x → B x → A y → B y → x = y := fun x y hxA _ _ hyB => h x hxA y hyB

theorem collision : 4 % 2 = 0 ∧ (0 ^^^ 1 ^^^ 2 ^^^ 3 : Nat) = 0 := by decide

end C_T122

#print axioms C_T122.rectangle
#print axioms C_T122.collision
