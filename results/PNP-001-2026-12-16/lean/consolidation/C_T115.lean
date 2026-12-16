-- /root/contracts/T115-MINIMUM-REALISATION-MODULAR-SPECTRA-OWNER-2026-11-29.md Z.10 (Tabelle), Z.11 (Brute Force), Z.13-17 (B): "Tabelle (k,q): p=2: h1 (4,5), h2 (6,8), h3 (10,13), h4 (18,24); p=3: h1 (6,6), h2 (12,14); p=5 h1 (10,9)" aus k >= p^h+p und q >= ceil((4p^h+6)/3); "B: q=(s+1)(r-1)+1 ... (r,s)=(4,2): q10 n20 k8; (8,4): q36 n144 k32; (9,3): q33 n99 k27; (12,2): q34 n68 k24; (16,8): q136 n1088 k128 ... n=q·s, k=r·s"; "Zeile 477->261: 261 entspricht r=27,s=9; altes q wäre 495, nicht 477".
-- Formalisiert: nur die Arithmetik (Tabellenwerte aus den Schrankenformeln; Parameter q,n,k, gcd(r,q)=s; 495 vs 477).
namespace C_T115

/-- Schranken aus A.3/A.4: k ≥ p^h + p, q ≥ ⌈(4p^h+6)/3⌉. -/
def bound (p h : Nat) : Nat × Nat := (p ^ h + p, (4 * p ^ h + 6 + 2) / 3)

theorem table :
    [bound 2 1, bound 2 2, bound 2 3, bound 2 4, bound 3 1, bound 3 2, bound 5 1] =
      [(4,5), (6,8), (10,13), (18,24), (6,6), (12,14), (10,9)] := by decide

/-- B: optimiertes T113, q = (s+1)(r-1)+1, n = q·s, k = r·s, gcd(r,q) = s. -/
def opt (r s : Nat) : Nat × Nat × Nat × Nat := ((s + 1) * (r - 1) + 1, ((s + 1) * (r - 1) + 1) * s, r * s,
  Nat.gcd r ((s + 1) * (r - 1) + 1))

theorem optB :
    [opt 4 2, opt 8 4, opt 9 3, opt 12 2, opt 16 8] =
      [(10,20,8,2), (36,144,32,4), (33,99,27,3), (34,68,24,2), (136,1088,128,8)] := by decide

/-- Zeile "477 -> 261": r=27, s=9 gibt q=261; altes T113-q = b(r-1)+1 mit a=9, b=r-a+1 ist 495 ≠ 477;
    Owner-Zahl n = q(s+1) = 2610, q·s = 2349. -/
theorem row477 :
    (opt 27 9).1 = 261 ∧ (27 - 9 + 1) * (27 - 1) + 1 = 495 ∧ (27 - 9 + 1) * (27 - 1) + 1 ≠ 477 ∧
    261 * 10 = 2610 ∧ 261 * 9 = 2349 := by decide

end C_T115

#print axioms C_T115.table
#print axioms C_T115.optB
#print axioms C_T115.row477
