# Reconstruction Coverage Register (INTERN) — 2026-12-05

Frage: Welche bewiesenen Verfahren rekonstruieren SAT-Zeugen in Polynomialzeit, auf welcher Klasse — und deckt ihre Vereinigung alle erfüllbaren Instanzen ab (Portfolio-Form, FINAL-PROOF-CHAIN-STATUS „Portfolio-Form“)?

## 1. Bewiesene polynomielle Zeugenkonstruktion auf eingeschränkten Klassen (established)
| Verfahren | Klasse | Kosten | Beleg |
|---|---|---|---|
| V23 Prop 3.4 / Matching | jede Variable ≤ 2 Vorkommen | poly | V23 (S. ~5) |
| V17 Thm 9.21 (extremaler Rang) | Extremalklasse | poly | V17; Prop 11.6 Zweig 2 |
| V17 Thm 9.22 (Cone) | Cone-Klasse | poly | V17; Prop 11.6 Zweig 3 |
| V17 9.15 Matching-Quotient | Matching-Komponenten | exakt | V17 |
| T287 GuardedGauss | geschützte affine Systeme, ein Block | G ≤ 5m(b+1)², Lean | C-Slice |
| T269.4 Potentialabstieg / T361 Decoder | Slice φ > 0 | poly, Lean `sound`,`descent` | T361 |
| T271.6 | unabhängige Faktoren → 2-SAT | poly | C-Slice |
| T258.3/.7/.8 | dort benannte Klassen | poly | C-Slice |
| T261.4 | azyklische Strukturen (Yannakakis, EXTERN) | poly | C-Slice |
| T272 Prop 1.1 | Normalisierung | poly | T272 |
| T360 FORCING | forcing-vollständige Klasse | O(n³), Lean | T360 |
| T363 Zyklus + Commit | hull-exakte erreichbare Zustände (free_commit) | poly je Schritt, ≤ n Schritte | T363 §16 |
| V26 Prop 7.2 | gelieferte Zerlegung, Breite w = O(log N) | 2^{O(w)}·poly | V26 (BEDINGT) |
| V26 Thm 4.1 / T267 / DNNF H_G / V17 Thm 9.13 | Expander-/Pfadfamilien | linear / O(n²) | trivial entscheidbar |

## 2. Abdeckung der Vereinigung — Stand
- **Keine Quelle zeigt, dass die Vereinigung alle erfüllbaren Instanzen abdeckt.** (A, B, C, D übereinstimmend.)
- V17 Prop 11.6 ist bereits ein etabliertes Portfolio (Zweige 1–3 poly mit Zeuge, Zweig 4 exponentiell); V17:1363 nennt eine Familie, deren Bilder Zweig 4 mit 2^{Θ(N)} Kandidaten erreichen (dort UNSAT-Bilder).
- V17 Prop 11.8: UB-4 ⇔ polynomielle Laufzeit; Thm 11.5 ist Zertifikatsformat, keine Quelle von Polynomialität.

## 3. Bekannte Hindernisse gegen einzelne Mechanismen (established, keine Untergrenze für SAT)
| Hindernis | trifft | Beleg |
|---|---|---|
| `two_solutions` | lokale Deduktion | T360 Lean |
| `tree_no_relation` | beschränkte lokale Merge-Zertifikate | T353 Lean |
| `triangle_not_coset` | affine Darstellungen | T358 Lean |
| β = Θ(n) | FORCING ohne Verzweigung | T360 |
| φ ≤ 0 bei SAT | T361-Decoder | T361 |
| PC_F₂-Grad Ω(N) | Widerlegungsweg ohne CSPLIT (nicht der R-Weg) | REFUTER-LEMMA-U |
| `r13-n150-m97-17` | Hull-Exaktheit + blinder Commit | T363:433 |
| T258.9, T298 (M₄), T299/T300 (B21) | Abdeckung durch die Klassen in §1 | C-Slice |

## 4. Offene Prämissen, an denen universelle Aussagen hängen
PolyElim · Log-Tiefe (T281) · PolyShared (T283, `def`, OFFEN) · (U) ≡ P=NP · (CANCEL) · (PD) · Vollständigkeit von A_d auf konstanter Stufe · T349 Registerschranke · T359 Präfix-Orakel · T362 Selektionsvektor · R5.
