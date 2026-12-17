# JSP-000558

**Problem (Justin Sun Prize catalog, `problems/catalog-0501-0600.md`):** Can every integer at least two be a ratio of
products of two disjoint equal-length positive-integer intervals, each of length at least two?

Formally: for every integer n ≥ 2, are there integers k ≥ 2 and intervals I = {a+1,…,a+k}, J = {b+1,…,b+k} of positive
integers with I ∩ J = ∅ and n = ∏I / ∏J?

| Field | Value (from the catalog, 2026-12-17) |
| --- | --- |
| Proposed | no later than 1979 |
| Area | number theory |
| Status | open |
| Lean proof | no |
| Bounty | none listed |

Source: https://github.com/TheJustinSunPrize/awards/blob/main/problems/catalog-0501-0600.md#JSP-000558

No results yet. Everything in this folder is unverified research material unless marked otherwise.

---

## Stand 2026-12-17

Erdős-Problem **#686** (erdosproblems.com/686). Lean-Formulierung: google-deepmind/formal-conjectures,
`FormalConjectures/ErdosProblems/686.lean` (offen: allgemein, Quadratzahlen, N=4, N=25; gelöst: Nicht-Quadrate, N=4 mit
k=2 und k=3, N=9).

Notation: P_k(x) = (x+1)(x+2)…(x+k); gesucht P_k(m) = N·P_k(n), k ≥ 2, m ≥ n+k.

| Aussage | Status | Beleg |
|---|---|---|
| Nicht-Quadrate N: Darstellung mit k=2 | BEWIESEN (bekannt) | X=2m+3, Y=2n+3 ⇒ X²−NY²=1−N; Startlösung (1,1) × Pell-Einheit; Parität passt (N gerade: Einheit quadrieren). |
| N=s², s≡2 (mod 4), s≥6: k=2 | BEWIESEN | m = s²/4−2, n = s/4−3/2, d.h. X=s²/2−1, Y=s/2; X²−1 = s²(Y²−1). |
| N=s², k=2 entscheidbar | BEWIESEN | (sY−X)(sY+X)=s²−1, endlich viele Teiler. `skripte/k2.py`: 7470/9999 Quadrate (s≤10⁴) ohne k=2-Lösung, `daten/k2_s_bis_10000.txt`. |
| N=4, k=16 unmöglich | BEWIESEN, nicht in Lean, unabhängige Prüfung ausstehend | siehe unten |
| N=4, k=4,6,8,12 unmöglich | EXTERN (ungeprüft) | Behauptung ohne Herleitung aus einer ChatGPT-Sitzung |
| Rang-Zertifikat rang[D∣e₂] > rang(D) | DO-NOT-RE-ATTACK | Gegenbeispiel k=2,n=1,m=3; Rang prüft reelle Lösbarkeit, nicht x=½·1 — liefert keine Aussage für alle k. |
| Früherer Beweis (JSP-000653 / SEP-002) | nicht auffindbar | lokal und in tonnestate-Repos kein Treffer |

### k=16, N=4

t = 2n+17, u = (t²−1)/8 ∈ ℤ. Dann P₁₆(n) = 2⁸·F(u), F(u) = ∏_{j=0}^{7}(u − j(j+1)/2).
Q(u) = u⁴−42u³+483u²−1562u−732, R = Q²−F = 65280u³−1045568u²+3874368u+535824 (`skripte/k16.py`, sympy).

1. P₁₆(m)=4P₁₆(n) ⇔ F(v)=4F(u) (v zu m).
2. Q(u) ≡ 4 (mod 8) für alle u ∈ ℤ ⇒ Q(v)−2Q(u) ≡ 4 (mod 8) ⇒ |Q(v)−2Q(u)| ≥ 4.
3. Q(v)²−4Q(u)² = R(v)−4R(u). Für x ≥ 16: 0 < R(x) < 65280x³. Für u ≥ 1000: v ≤ 2u (F wachsend, F(2u) > 4F(u)),
   Q(u) > √F(u) ≥ (u−28)⁴ > 0,89u⁴. Also |Q(v)−2Q(u)| < 65280·8u³ / (1,78u⁴) < 293000/u < 4 für u > 73400 (n > 375).
4. Rest n ≤ 2000 exakt gerechnet (`skripte/k16fin.py`): keine Lösung.

### Suche k=3…12

`skripte/kbig.py 200 12 1000000` (m ≤ 10⁶) über die 147 Quadrate s² (s ≤ 200) ohne k=2-Lösung: nur
9 (k=3, m=25, n=11), 16 (k=3, m=13, n=4), 140² = 19600 (k=3, m=47, n=0). Alle anderen 144, darunter 4, 25, 49, 64, 81,
ohne Treffer (`daten/kbig_S200_K12_X1e6.txt`). Empirische Evidenz, kein Beweis; k=3 (elliptische Kurven) ist am
schwächsten abgedeckt.

### Vermutung

Antwort auf #686 eher **nein** (Kandidat N=4 oder 25), Konfidenz ≈ 0,7. Für festes k ≥ 4 hat P_k(x)=N·P_k(z) Geschlecht ≥ 3,
also endlich viele Lösungen; offen ist die Gleichmäßigkeit in k.

Nächste Schritte: Runge-Ausschluss automatisiert für gerades k (4…40); ungerades k über 2-adische Bewertung /
Primzahlen in Intervallen (Sylvester-Typ).

Reproduzieren: Python ≥ 3.10; `k16.py` braucht sympy. Alles andere nur Standardbibliothek.
