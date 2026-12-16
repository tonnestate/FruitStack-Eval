-- theory/T138-exact-one-residual-closure-degree-transfer-2026-11-29.md Z.13-14 (§2): "E(s₁,s₂,s₃),E(s_i,¬ℓ_i,w_i), Komplemente E(x,x̄,f), Konstanten E(t,f,g),E(t,f,h),E(t,g,h): äquierfüllbar; N=2n+6m+4, M=n+4m+3".
-- Formalisiert: lokale Prüfungen (Konstanten erzwingen t=1, f=g=h=0; Komplement x̄ = ¬x bei f=0; Klauselgadget bei gegebenen
-- Literalwerten genau dann erfüllbar, wenn ℓ1 ∨ ℓ2 ∨ ℓ3). Zählformeln N, M nicht formalisiert (reine Abzählung der Konstruktion).
-- NICHT formalisiert: globale Äquierfüllbarkeit für beliebige 3-CNF.
namespace C_T138

def E (a b c : Bool) : Bool := a.toNat + b.toNat + c.toNat == 1

theorem constants : ∀ t f g h : Bool, (E t f g && E t f h && E t g h) = (t && !f && !g && !h) := by decide

theorem complement : ∀ x xb : Bool, E x xb false = (xb == !x) := by decide

theorem clause_gadget : ∀ l1 l2 l3 : Bool,
    (∃ s1 s2 s3 w1 w2 w3 : Bool, E s1 s2 s3 ∧ E s1 (!l1) w1 ∧ E s2 (!l2) w2 ∧ E s3 (!l3) w3) ↔ (l1 || l2 || l3) := by
  decide

end C_T138

#print axioms C_T138.constants
#print axioms C_T138.complement
#print axioms C_T138.clause_gadget
