-- theory/T162-relational-forcing-certificates-2026-11-30.md (Prop 162.3): "XOR(c,c) via `xor_via_G`: z=G(G(c,c),G(G(c,c),G(c,c)))=NOR(¬c,c); LFC muss c beschriften (Ergänzung (0,0)→1, (0,1)→0 nicht erzwungen); RFC mit 3 Zeilen (u+c=1; v+c=0; z=0 ...)".
-- Formalisiert: die Gatteridentität (G = E(a,b,1) wie in formal/temporal/TEOSC.lean) und dass z konstant 0 ist,
-- sowie die drei RFC-Zeilen u+c=1, v+c=0 (über F₂) für u = G(c,c), v = G(u,u) mit z = G(u,v) = 0.
-- NICHT formalisiert: die LFC-Aussage (Beschriftungsmodell).
namespace C_T162

def E (a b c : Bool) : Bool := decide (a.toNat + b.toNat + c.toNat = 1)
def G (a b : Bool) : Bool := E a b true

theorem xor_cc : ∀ c : Bool,
    G (G c c) (G (G c c) (G c c)) = !((!c) || c) ∧ G (G c c) (G (G c c) (G c c)) = false := by decide

theorem rfc_rows : ∀ c : Bool, let u := G c c; let v := G u u;
    (u.toNat + c.toNat) % 2 = 1 ∧ (v.toNat + c.toNat) % 2 = 0 ∧ G u v = false := by decide

end C_T162

#print axioms C_T162.xor_cc
#print axioms C_T162.rfc_rows
