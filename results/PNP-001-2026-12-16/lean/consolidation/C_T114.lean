-- /root/contracts/T114-UMSRL-CYCLIC-COMPRESSION-OWNER-2026-11-29.md Z.3, 8-9: "zyklische Familien S_i={0}∪G_i; Gitter={Summe=0 mod r}; n=q(b-1), k=r(b-1) (ohne S'). Ohne S' gemessen: r=4:20, r=5:84, r=6:155, r=8:144, r=9:342."
-- Formalisiert: nur die Arithmetik n = q(b-1), k = r(b-1) mit T113-Parametern (a = prod p^h, b = r-a+1, q = b(r-1)+1).
-- NICHT formalisiert: Gittergleichheit/SNF, Zeugen.
namespace C_T114

def nk (r a : Nat) : Nat × Nat × Nat :=
  let b := r - a + 1
  let q := b * (r - 1) + 1
  (q, q * (b - 1), r * (b - 1))

theorem table : [nk 4 2, nk 5 1, nk 6 1, nk 8 4, nk 9 3] =
    [(10, 20, 8), (21, 84, 20), (31, 155, 30), (36, 144, 32), (57, 342, 54)] := by decide

end C_T114

#print axioms C_T114.table
