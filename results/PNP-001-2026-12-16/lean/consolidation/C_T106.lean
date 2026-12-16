-- /root/contracts/T106-DIRECT-DECISION-RESTRICTION-AND-ML-BOUND-OWNER-2026-11-29.md Z.3 (R1): "Restriction: always-present clauses x_u+x_v+s_uv=1 for every conflict edge uv of the rook graph; optional fixing clause per node u present iff b_u=1, forcing x_u=1 ... Then D restricted = I_n(b) = [supp(b) independent in rook graph] ... [VERIFIED by hand + brute force n=2,3 all b]" (Fixing-Klausel in der korrigierten Form (x_u, z, z') mit z = z' = 0 erzwungen, CAVEAT-1).
-- Formalisiert: für n = 2, 3 und alle b: (∃ Boolesche x, s mit allen Klauseln) ⇔ supp(b) unabhängig im Turmgraphen.
namespace C_T106

def conflict (n u v : Nat) : Bool := u < v && (u / n == v / n || u % n == v % n)

/-- Erfüllbarkeit der eingeschränkten Formel F_b (Bitmasken über n² Knoten). Die s_uv werden kantenweise
    existenziell quantifiziert (jedes s_uv kommt in genau einer Klausel vor). Fixing-Klausel: x_u + 0 + 0 = 1. -/
def satB (n b : Nat) : Bool :=
  (List.range (2 ^ (n * n))).any fun x =>
    ((List.range (n * n)).all fun u => !b.testBit u || x.testBit u) &&
    ((List.range (n * n)).all fun u => (List.range (n * n)).all fun v =>
      !conflict n u v || [0, 1].any fun s => (x.testBit u).toNat + (x.testBit v).toNat + s == 1)

def indepB (n b : Nat) : Bool :=
  (List.range (n * n)).all fun u => (List.range (n * n)).all fun v =>
    !(conflict n u v && b.testBit u && b.testBit v)

theorem r1_n2 : (List.range (2 ^ 4)).all (fun b => satB 2 b == indepB 2 b) = true := by decide +kernel

set_option maxRecDepth 1000000 in
theorem r1_n3 : (List.range (2 ^ 9)).all (fun b => satB 3 b == indepB 3 b) = true := by decide +kernel

end C_T106

#print axioms C_T106.r1_n2
#print axioms C_T106.r1_n3
