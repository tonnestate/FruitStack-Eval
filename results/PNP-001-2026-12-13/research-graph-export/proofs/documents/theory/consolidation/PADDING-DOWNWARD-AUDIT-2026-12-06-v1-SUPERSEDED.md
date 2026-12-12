> **SUPERSEDED 2026-12-06** — enthält die Fehler E1–E10 aus `PADDING-DOWNWARD-AUDIT-2026-12-06.md` (Errata). Nur zur Nachvollziehbarkeit aufbewahrt.

# PNP-001 — Padding abwärts: Audit von EXP=NEXP ⇒? P=NP (2026-12-06)

**Status-Legende:** LEAN = kernelgeprüft in `lean/PNP_PaddingDownward.lean`, ohne `sorry`, nur mit den Standardaxiomen `propext`, `Classical.choice` und `Quot.sound` · ZITAT = Primärquelle gelesen · EXTERN = nur Sekundärquelle · PAPIER = eigener Papierbeweis, nicht formalisiert · OFFEN · WIDERLEGT · NICHT GEPRÜFT.

Klassenaussagen über P, NP, EXP und NEXP sind **nicht** in Lean formalisiert. Mathlib besitzt kein NP/NEXP mit Zeitschranken. Lean-zertifiziert sind nur die kombinatorischen und arithmetischen Kerne, die wir selbst bewiesen haben.

## 1. Ergebnis in einem Satz

Ein Abwärtstransfer liegt im Korpus **nicht** als Satz vor. Nach der Primärquelle ist die Frage *exakt* äquivalent zu einem Dichtesprung: Er gilt genau dann, wenn aus „alle *dünnen* NP-Mengen liegen in P“ folgt „*alle* NP-Mengen liegen in P“. Padding erzeugt beweisbar nur dünne Mengen (LEAN §3) und erreicht deshalb den dichten Teil von NP nicht.

## 2. Schlussrichtungen

| Implikation | Status | Beleg |
|---|---|---|
| P=NP ⇒ E=NE ⇒ EXP=NEXP | klassisch bewiesen (Padding) | EXPTIME-Paper v0.92 §10.1 A2; T154 Z. 60; Kontraposition ebenso |
| Rücksubstitution: Polynomialzeit auf $N=n+1+2^{n^k}$ ergibt $c\,N^c\le c\,2^{c(n^k+n+1)}$ | **LEAN** | `back_substitution`, `padded_length_le` |
| Diese Schranke ist nicht polynomiell: $\neg\exists C,d\;\forall n:\ 2^n\le C(n+1)^d$ | **LEAN** | `two_pow_not_poly` |
| **EXP≠NEXP ⇔ es gibt eine dünne Menge in NP−P** | ZITAT | Hartmanis–Immerman–Sewelson 1985, Inf. Control 65, Theorem 1, S. 163 (siehe §4) |
| E≠NE ⇔ es gibt eine Tally-Menge in NP−P | EXTERN (Book 1974, von HIS zitiert; Book selbst nicht gelesen) | HIS S. 159 und 163 |
| Dünne Mengen in NP−P ⇔ Tally-Mengen in NP−P | ZITAT | HIS Corollary 4 |
| EXP=NEXP ⇒ P=NP | **OFFEN**; äquivalent zu „NP∩SPARSE⊆P ⇒ NP⊆P“ | folgt direkt aus HIS Thm 1 |
| Orakel A mit $P^A\ne NP^A$ und $EXP^A=NEXP^A$ | ZITAT (Wilson 1980, von HIS zitiert) | HIS S. 159 und 165. Die Zuschreibung an Dekhtyar 1976 stammt nur aus einer Kopie des Complexity Zoo (EXTERN); Dekhtyar selbst wurde nicht gelesen. |

**Folgerung (PAPIER, eine Zeile, aus HIS Thm 1):**
- Unter EXP=NEXP liegen alle dünnen NP-Mengen in P.
- Für P=NP fehlt dann genau der Übergang von dünnen zu beliebigen NP-Mengen.
- Wegen des Orakels gilt: Jeder Beweis dieses Übergangs relativiert nicht.

## 3. Warum Padding nicht abwärts wirkt — kernelgeprüft

- **Dünnheit, LEAN `pad_sparse`.** Sei $\mathrm{pad}(x)=x\,1\,0^{2^{|x|^k}}$ mit $k\ge1$. Für jede Ausgangsmenge $S\subseteq\{0,1\}^*$ und jedes $N$ gilt: Höchstens $N$ gepaddete Wörter haben die Länge $N$.
  - Grund: Die Länge $g(\ell)=\ell+1+2^{\ell^k}$ ist streng monoton.
  - Außerdem ist `pad` injektiv (`pad_injective`), und es gilt $2^\ell\le g(\ell)$.
- **Dichtelücke, LEAN `density_gap`.** In $\{0,1\}^N$ verfehlt jede gepaddete Sprache mindestens $2^N-N$ Wörter.
- **Lesart.** Padding transportiert Information nur über dünne Mengen. Ein Abwärtstransfer müsste dichte Instanzen wie SAT auf Länge $N$ behandeln, ohne die exponentielle Darstellung auszuwerten. Genau das ist die Forderung aus dem Owner-Text §4.
  - Unsere Rekonstruktion (T363, V28) liefert dies nur auf den aufgelisteten Klassen.
  - Für alle Eingaben ist es die offene Coverage-Lücke R5 bzw. MI-21, also NP⊆P selbst.

## 4. Primärquelle, wörtlich (OCR der Autoren-PDF people.cs.umass.edu/~immerman/HIS85.pdf)

- **S. 159:** „THEOREM. There exists a sparse set in NP−P, PSPACE−NP, or PSPACE−P if and only if, respectively, NEXPTIME ≠ EXPTIME, EXPSPACE ≠ NEXPTIME, and EXPSPACE ≠ EXPTIME. This result has the interesting implication that if P≠NP but EXPTIME=NEXPTIME then any sparse set in NP is already in P.“
- **S. 159:** „…it has been shown by Wilson (1980; Book, Wilson, and Xu, 1981) that there exist oracle sets A such that P^A≠NP^A but EXPTIME^A = NEXPTIME^A.“
- **Theorem 1:** „There exists a sparse set S in NP−P if and only if EXPTIME ≠ NEXPTIME.“
- **S. 165:** „Since Theorem 1 relativizes, this is equivalent to the case in which there are no sparse sets in NP^A−P^A but yet EXPTIME^A = NEXPTIME^A (Kurtz, 1985).“
- **Corollary 4:** „There exist sparse sets in NP−P if and only if there exist tally sets in NP−P.“

## 5. Fundstellen im Korpus

| Fundstelle | Mechanismus | Richtung | Status |
|---|---|---|---|
| **T123** (29.11.) | Rückwärtsdiagonale: P=NP ⇒ kompakte EXP-Tableaus ⇒ P=EXP ⇒ ⊥ | — | §3 dort: Unter P=NP ist die Obligation Q *falsch* (Karp–Lipton–Meyer: P=NP ⇒ EXP⊄P/poly). Q ist äquivalent zu P≠NP, also eine Umformulierung und kein Schritt. Die Kette ist geschlossen und negativ. PAPIER, klassisch. |
| T27 / T117 §3 | D ∈ NP ⇔ NP = EXP | — | als Route geschlossen (T123 §3, Provenienz) |
| T154 Z. 60, v0.92 §10.1 A2 | P=NP ⇒ E=NE, EXP=NEXP | aufwärts | korrekt, klassisch |
| **Proofbook 17926** | t-Kopien-Padding von $U_G$: $X_{v,c}\mapsto\prod_{i\le t}X_{v,i,c}$; Rückprojektion $X_{v,0,c}\mapsto X_{v,c}$, sonst 1 | strukturell, polynomielle Größe | **LEAN** `proj_pad`, `padAlg_injective`: exakte Rückprojektion für jedes Polynom über jedem kommutativen Ring. Die Größe wächst nur um $O(tn)$, die Längen bleiben also polynomiell. Darum ist dies **kein** Klassen-Abwärtstransfer. Owner-Entscheid dort: Padding gilt als negatives Wissen. |
| **T11-O** Lemma A | Padding-Floor im GCT-Modell: $P_\lambda|_{Y_{m,n}}\equiv0$, falls $\lambda_1<d(n-m)$ | algebraisch, keine Klassen | Pieri-Regel: ZITAT bzw. klassisch. Der arithmetische Kern $\sum(\lambda_i-\mu_i)\le\lambda_1$ ist **LEAN** (`padding_floor`). Die Umkehrung ist WIDERLEGT (Gegenbeispiel (8,2,2,2,2,2)). |
| T19 Lemma K | Koszul-Rang unter Padding zerfällt blockdiagonal | algebraisch | PAPIER plus 30 numerische Fälle, nicht Lean. Die Reznick-Deckelung für Koszul ist WIDERLEGT (1155 vs 1120). |
| V26 Prop 7.2 | Rekursive Zerlegung mit $2^{O(w)}\mathrm{poly}(N)$ | parametrisch | Polynomiell genau dann, wenn $w=O(\log N)$. Das ist derselbe Mechanismus wie Padding aufwärts: Die Kosten werden in einer großen Länge gemessen. Kein Abwärtstransfer. PAPIER. |
| S0037 / E2 | Exponentenarithmetik der Hardness Magnification (CJW20/MMW19) | — | „iff“ WIDERLEGT als formuliert, gilt nur bei β=1 (B12, Zeile 12). Kein Padding-Transfer. |
| T283 | DAG-Sharing / PolyShared | Ressourcentransfer | WIDERLEGT für diese Implementierung, LEAN `C_T283_NotPolyShared.lean` mit ≥ $8^m$ Knoten |
| V23; 26.11. Padding harter Wahrheitstabellen | — | — | NICHT GEPRÜFT in dieser Runde. Nächster Schritt: `grep -rn -i "truth table" theory/ \| grep -i pad` |

## 6. Was für Clay fehlt

- Ein Abwärtstransfer ist äquivalent zu NP∩SPARSE⊆P ⇒ NP⊆P (§2).
- Die Antezedenz ist unter EXP=NEXP gegeben. Der Schluss auf dichte Mengen ist offen und muss nichtrelativierend sein.
- Im Korpus gibt es dafür keinen Satz, sondern nur die Coverage-Lücke R5 bzw. MI-21 (siehe `FINAL-PROOF-CHAIN-STATUS`). Diese ist bereits äquivalent zu NP⊆P.

## Reproduce

- Lean-Datei: `lean/PNP_PaddingDownward.lean`, sha256 `bb97d964038aaf10b0098a45edef1ff6a7d8946a64cc4c245167935d207e3677`.
- Aufruf: `LEAN_PATH=<mathlib> lean PNP_PaddingDownward.lean`
- Ergebnis: rc=0, 0× `sorryAx`; die 7 `#print axioms` zeigen nur Standardaxiome. Lean 4.35.0 mit Mathlib unter `/opt/lean-mathlib`.
- HIS85: Autoren-PDF, OCR mit tesseract (24 Seiten); die Zitate oben stammen aus dem OCR-Text.
