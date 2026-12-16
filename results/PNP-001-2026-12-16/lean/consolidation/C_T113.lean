-- /root/contracts/T113-UMSRL-UNIVERSAL-MODULAR-SPECTRUM-REALISATION-OWNER-2026-11-29.md Z.18-20: "Einzelprimzahl-Fälle r=2,3,4,5 (q=3,7,10,21; n=3,35,210,20349): Zertifikat q mod r, ... Spektrum m<200 stimmt. Mehrprimzahl r=6 und r=12: nur Arithmetik gcd(m,r)|q (vollständige Matrix zu groß: r=6 -> n=736281)."
-- Formalisiert: Konstruktionsarithmetik r=prod p^(h+1), a=prod p^h, b=r-a+1, q=b(r-1)+1, n=C(q,r); q ≡ a (mod r);
-- Spektrum gcd(m,r) | q ⇔ v_p(m) ≤ h_p für m < 200. NICHT formalisiert: Matrixteil (Smith-Invarianten, Minimalitätsdeckung).
namespace C_T113

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def qOf (r a : Nat) : Nat := (r - a + 1) * (r - 1) + 1

/-- r = 2,3,4,5 (a = 1,1,2,1): q = 3,7,10,21; q mod r = a. -/
theorem single_q : [qOf 2 1, qOf 3 1, qOf 4 2, qOf 5 1] = [3, 7, 10, 21] ∧
    [3 % 2, 7 % 3, 10 % 4, 21 % 5] = [1, 1, 2, 1] := by decide

/-- n = C(q,r) für r = 2,3,4: 3, 35, 210. -/
theorem single_n_small : [choose 3 2, choose 7 3, choose 10 4] = [3, 35, 210] := by decide

/-- n = C(21,5) = 20349 und r = 6: q = 31, n = C(31,6) = 736281 (Produktformel). -/
theorem n_big : (21 * 20 * 19 * 18 * 17) / 120 = 20349 ∧ qOf 6 1 = 31 ∧
    (31 * 30 * 29 * 28 * 27 * 26) / 720 = 736281 ∧
    (21 * 20 * 19 * 18 * 17) % 120 = 0 ∧ (31 * 30 * 29 * 28 * 27 * 26) % 720 = 0 := by decide

/-- Spektrum m < 200: r=2 (h=0), r=3 (h=0), r=4 (p=2,h=1), r=5 (h=0), r=6 (h_2=h_3=0, q=31),
    r=12 (h_2=1, h_3=0, a=2, q=122). -/
theorem spectra :
    (List.range 199).all (fun i => let m := i + 1;
      ((Nat.gcd m 2 ∣ 3) == (m % 2 != 0)) &&
      ((Nat.gcd m 3 ∣ 7) == (m % 3 != 0)) &&
      ((Nat.gcd m 4 ∣ 10) == (m % 4 != 0)) &&
      ((Nat.gcd m 5 ∣ 21) == (m % 5 != 0)) &&
      ((Nat.gcd m 6 ∣ 31) == (m % 2 != 0 && m % 3 != 0)) &&
      ((Nat.gcd m 12 ∣ qOf 12 2) == (m % 4 != 0 && m % 3 != 0))) = true := by decide

end C_T113

#print axioms C_T113.single_q
#print axioms C_T113.single_n_small
#print axioms C_T113.n_big
#print axioms C_T113.spectra
