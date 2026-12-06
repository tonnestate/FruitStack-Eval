# PNP-001 — Padding abwärts und Dichtetransfer: korrigiertes Audit (v2, 2026-12-06)

Ersetzt v1 (`PADDING-DOWNWARD-AUDIT-2026-12-06-v1-SUPERSEDED.md`). Satzregister: `RECOVERED-THEOREM-REGISTER-2026-12-06.md`.

**Status-Legende**

| Status | Bedeutung |
|---|---|
| LEAN | kernelgeprüft, ohne `sorry`, nur `propext`/`Classical.choice`/`Quot.sound` |
| PAPIER | eigener Beweis, hier vollständig ausgeschrieben |
| ZITAT | Primärquelle gelesen |
| EXTERN | nur Sekundärquelle gelesen |
| OFFEN | weder bewiesen noch widerlegt |
| WIDERLEGT (Umfang) | Gegenbeispiel mit genau angegebenem Umfang |

**Notation (modern):**
- E = ⋃_c DTIME(2^{cn}), NE = ⋃_c NTIME(2^{cn});
- EXP = ⋃_k DTIME(2^{n^k}), NEXP = ⋃_k NTIME(2^{n^k});
- QP = ⋃_c DTIME(2^{(log n)^c}).
- HIS85 schreibt EXPTIME/NEXPTIME für **E/NE** (HIS85 S. 162: „EXPTIME = ⋃_{c>0} TIME[2^{cn}]“).

---

## 1. Errata-Register

| # | Fehler in v1 bzw. früheren Antworten | Korrektur |
|---|---|---|
| E1 | „EXP≠NEXP ⇔ dünne Menge in NP−P“ als HIS Thm 1 zitiert | HIS Thm 1 betrifft **E/NE**: E≠NE ⇔ NP−P enthält eine dünne Menge. |
| E2 | „EXP=NEXP ⇒ P=NP ist äquivalent zu NP∩SPARSE⊆P ⇒ NP⊆P“ | Diese Äquivalenz gilt für **E=NE ⇒ P=NP**. Für EXP gilt (§3, C2): EXP=NEXP ⇒ P=NP ist äquivalent zu (NP∩SPARSE⊆QP ⇒ NP⊆P). |
| E3 | `back_substitution`/`two_pow_not_poly` als Beleg gelesen, dass Padding nicht abwärts wirkt | Das sind **obere Schranken einer bestimmten Simulation** bzw. eine Aussage über die Schrankenfunktion 2^n. Daraus folgt keine Untergrenze und kein Unmöglichkeitssatz. |
| E4 | `pad_sparse` gedeutet als „Padding erreicht den dichten Teil von NP nicht“ | Bewiesen ist nur: Das Bild **dieser einen** Padding-Abbildung ist dünn. Das ist eine Zutat der (⇐)-Richtungen von C1/C2 und kein allgemeines Verbot. |
| E5 | „nach der Primärquelle exakt äquivalent zu einem Dichtesprung“ (für EXP) | Falsche Klasse, vgl. E1. |
| E6 | Orakel P^A≠NP^A, EXP^A=NEXP^A „Wilson, ZITAT“ | HIS85 (S. 159, 165) zitiert Wilson 1980 für **E^A=NE^A**. Die EXP-Version folgt daraus durch relativiertes Padding (E^A=NE^A ⇒ EXP^A=NEXP^A). Wilson selbst wurde nicht gelesen (EXTERN). Für die Zuschreibung an Dekhtyar 1976 ist der Inhalt nicht gefunden. |
| E7 | „R5 bzw. MI-21“, „≡ NP⊆P“, „die eine Lücke für Clay“ | R5 und MI-21 sind verschieden; MI-21 ist laut R5-Audit (Abschnitte 2 und 5) für R5 **nicht nötig**. Belegt ist nur R5\* ⇒ P=NP. R5 ist die offene Stelle **einer** konstruktiven Route und keine Pflicht jedes Beweises. |
| E8 | „M21/R21 nicht gefunden“, M21 ↦ MI-21 | Laut Owner: R21 = R5 und M21 = H-21. H-21 ist bewiesen (LEAN `H21.h21`, `H21.h21_gf`, T363:623), mit Kosten 2^{2ks²}·poly. Als Zeichenketten kommen „M21“ und „R21“ im Korpus nicht vor; die Wortgrenzen-Suche ergab 0 Treffer, die Graph-Treffer sind Lauf-IDs wie R2110. |
| E9 | T283 „WIDERLEGT“ | Widerlegt ist nur `PolyShared` im **syntaktischen** DAG-Modell ohne Vereinfachung (LEAN `not_polyShared`, ≥2^{3m} Knoten). Gültig bleiben die Identitäten `compensation`, `accounting`, `dist_subst_le`, `dist_elim_le`, `dist_elimAll_le` (LEAN) sowie `decision_of_polyShared` (LEAN, bedingt). |
| E10 | S0037/E2 „WIDERLEGT“ | Widerlegt ist das „iff“ **wie formuliert**. Die gültige exakte Form lautet β(1−k(1+c)) > c−1+η; nur bei β=1 ist sie gleich 3−η > (1+k)(1+c). |
| E11 | V26 Prop 7.2 als „kein Abwärtstransfer“ abgetan | Der Satz ist gültig: 2^{O(w)}·poly(N) bei gelieferter Zerlegung, Speicher exponentiell in w (PAPIER). Er ist parametrisch, liefert aber keinen Klassentransfer. |
| E12 | V23 „NICHT GEPRÜFT“ | V23 §8 ist jetzt gelesen. Es enthält nur Klassendefinitionen und Hierarchien, keinen Transfersatz. |
| E13 | „Im Korpus gibt es dafür keinen Satz“ vor vollständiger Suche | Ersetzt durch die Suchlog-Aussage in §7. |
| E14 | `PNP_DensityTransfer.lean` verwies auf ein nicht existierendes Dokument | Es verweist jetzt auf dieses Dokument (§3). |
| E15 | V28 §11.1: „(★) is equivalent to P = NP for this procedure family“ | Belegt ist nur (★) ⇒ P=NP, die Umkehrung ist nicht gezeigt. Im Paper korrigiert zu „implies“. |
| E16 | `telescope_bound` als Thm 11.5 bezeichnet | Lean bewies die schwächere Form Σw ≤ Ψ₀+Q·u₀. Die exakte Form Σw ≤ Q(u₀−u_t)+Ψ₀−Ψ_t ist jetzt LEAN (`telescope_exact`). |
| E17 | Korpus-Inkonsistenz | `UNIFIED-RECONSTRUCTION-PROCEDURE`:132 nennt ΣM_i „nicht widerlegt“, Zeile 124 „WIDERLEGT“. Korrekt ist E9. Die Quelldatei ist nicht geändert, der Widerspruch ist nur hier vermerkt. |

---

## 2. Zulässige Schlussrichtungen

| Aussage | Status | Beleg |
|---|---|---|
| P=NP ⇒ E=NE ⇒ EXP=NEXP | klassisch (Padding), PAPIER | v0.92 §10.1 A2. Für E=NE ⇒ EXP=NEXP mit 2^{n^k}-Zeit auf Länge n^k padden. |
| (C1) E=NE ⇔ NP∩SPARSE ⊆ P | ZITAT HIS85 Thm 1 (S. 163–164, Beweis gelesen); Arithmetik LEAN | §3 |
| E=NE ⇔ NP∩TALLY ⊆ P | ZITAT HIS85 S. 159, 163 und Cor. 4 (Book-Teil EXTERN) | — |
| (C2) EXP=NEXP ⇔ NP∩SPARSE ⊆ QP | **PAPIER** (Beweis in §3), Arithmetik LEAN | Literatur: in den geprüften Quellen nicht gefunden; zwei Quellen noch ungelesen (§7) |
| E=NE ⇒ P=NP | OFFEN | äquivalent zu (NP∩SPARSE⊆P ⇒ NP⊆P) |
| EXP=NEXP ⇒ P=NP | OFFEN | äquivalent zu (NP∩SPARSE⊆QP ⇒ NP⊆P) |
| EXP=NEXP ⇒ E=NE | in den gelesenen Quellen nicht als Satz gefunden | nicht verwenden |
| Orakel: P^A≠NP^A ∧ E^A=NE^A (also auch EXP^A=NEXP^A) | Zitat der Zuschreibung in HIS85; Wilson selbst EXTERN | E6 |

---

## 3. Beweise von C1 und C2

### Lean-Bausteine (`lean/PNP_DensityTransfer.lean`, `lean/PNP_PaddingDownward.lean`)

| Baustein | Inhalt |
|---|---|
| `pad_sparse` | Das Bild von pad_k (k≥1) hat ≤ N Wörter der Länge N. |
| `eq_of_census` | T ⊆ S und |T| ≥ |S| ⇒ T = S. |
| `e_time_le_padded`, `padded_le_e` | 2^{cn} ≤ N^c und N ≤ 2^{2n+1} für N=n+1+2^n. |
| `log_padded_le`, `qp_time_padded` | log₂ N ≤ n^k+n+1 für N=n+1+2^{n^k}. |
| `e_time_on_log_queries` | 2^{c(a·log₂n+b)} ≤ 2^{cb}·n^{ca}. |
| `poly_mul_qp` | n^d·2^{C(L+1)^c} ≤ 2^{(C+d)(L+1)^{c+1}}, L=log₂n. |

### (⇐) Padding-Richtung

Annahme: NP∩SPARSE ⊆ 𝒞, mit 𝒞=P für C1 bzw. 𝒞=QP für C2.

1. Sei A ∈ NE (C1, Zeit 2^{cn}, k=1) bzw. A ∈ NEXP (C2, Zeit 2^{n^k}). Setze A' = pad_k(A) mit pad_k(x)=x10^{2^{|x|^k}} und N=|pad_k(x)|.
2. **A' ∈ NP:** Format prüfen in O(N), dann die nichtdeterministische Maschine laufen lassen. Ihre Zeit ist ≤ N^c (`e_time_le_padded`) bzw. ≤ N.
3. **A' ist dünn** (`pad_sparse`).
4. Also A' ∈ 𝒞. Um x zu entscheiden, bilde pad_k(x) in O(N) und frage A'.
   - C1: Zeit poly(N) ≤ 2^{O(n)} (`padded_le_e`), also A ∈ E.
   - C2: Zeit 2^{C(log N+1)^c} ≤ 2^{C(n^k+n+2)^c} (`log_padded_le`), also A ∈ EXP.

### (⇒) Census-Richtung, nach HIS85 S. 163–164

Sei S ∈ NP mit |S^{=m}| ≤ p(m) und Verifizierer-Zeit q(m). Definiere zwei Hilfsmengen; alle Zahlen sind binär kodiert.

- **S_cnt** = {⟨m,i⟩ : es gibt i paarweise verschiedene Wörter der Länge m in S}.
- **S_bit** = {⟨m,c,i,k,d⟩ : es gibt x₁<…<x_c in S^{=m}, und das k-te Bit von x_i ist d}.

**Eingabelänge.** Eine Anfrage hat ℓ = O(log m) Bits, weil i, c ≤ p(m) und k ≤ m.

**Nichtdeterministische Zeit.** Man rät ≤ p(m) Wörter und Zertifikate und prüft sie in poly(m) = 2^{O(ℓ)}. Also S_cnt, S_bit ∈ NE ⊆ NEXP.

**Algorithmus für x mit |x|=m:**
1. Bestimme die Census-Zahl c = max{i ≤ p(m) : ⟨m,i⟩ ∈ S_cnt}; das kostet ≤ p(m)+1 Anfragen.
2. Mit dem exakten c ist jede geratene Liste x₁<…<x_c genau S^{=m} (`eq_of_census`). Das i-te Element ist also eindeutig.
3. Rekonstruiere für i ≤ c alle m Bits des i-ten Elements; das sind c·m Anfragen.
4. Antworte genau dann mit ja, wenn x unter den rekonstruierten Elementen ist.

**Kosten.** Es sind poly(m) Anfragen.
- C1: Unter E=NE kostet eine Anfrage 2^{O(ℓ)} = poly(m) (`e_time_on_log_queries`), also S ∈ P.
- C2: Unter EXP=NEXP kostet eine Anfrage 2^{ℓ^{O(1)}} = 2^{O(log m)^{O(1)}}, und poly·QP ⊆ QP (`poly_mul_qp`), also S ∈ QP.

**Gesamtkosten in Lean.** Die Summe ist eine Instanz von `census_cost` (LEAN), dem Spezialfall Ψ=0 des Teleskopsatzes.

---

## 4. Wo der Census-Mechanismus bei dichten Mengen hält

Präzise, ohne Unmöglichkeitsbehauptung:

1. **Kurze Anfragen.** Der Mechanismus braucht nur Anfragen der Länge O(log m). Das trägt, weil ein Element durch seine Position i ≤ p(m) benannt wird. Bei dichten Mengen kann c bis 2^m groß sein. Die Positionen haben dann m Bits, und die Anfragen sind Θ(m) lang.
2. **Folge für die Kosten.** E-Zeit auf Länge Θ(m) ist 2^{Θ(m)}. Dieselbe Konstruktion liefert dann nur exponentielle Zeit.
3. **Was fehlt.** Gebraucht würde der Rang rank_S(x) = #{y∈S^{=m}: y<x} eines dichten Schnitts.
   - Er ist eine Zählgröße. Für x ∈ S gilt: Rang und Komplementrang ergeben zusammen mit 1 genau den Census (`census_position`, LEAN).
   - Für Mengen wie SAT ist kein Polynomialzeit-Zugang zu dieser Größe bekannt. Das ist eine Feststellung, kein Satz.
4. **Zeugenerhaltende many-one-Abbildungen.** Für Abbildungen, deren Bild allein die Lösungsmenge bestimmt, gilt eine **eingeschränkte**, bewiesene Aussage:
   - #verschiedene Lösungsmengen ≤ #Bilder (`witness_preserving_card`, LEAN).
   - k disjunkte Exact-One-Klauseln realisieren 2^k verschiedene Lösungsmengen (`semantic_density`, LEAN), bei Instanzlänge O(k log k).
   - Folge: Eine solche Abbildung kann nicht in eine dünne Menge mit polynomieller Bildlänge abbilden.
   - **Umfang:** Das gilt nicht für Turing-Rekonstruktion, bei der der Decoder die Eingabe mitliest. Census und Selbstreduktion gehören zu diesem Fall.
   - Rust-Evidenz: Zahl verschiedener Lösungsmengen über n Variablen, n = 3…8: 2, 16, 147, 1 498, 18 713, 299 820 (`checks/density/run-2026-12-06.out`; für n≤5 gegen Brute Force abgeglichen).

---

## 5. Integrierter Dichtetransfersatz

**Hypothese H_sp^T.** Es gibt eine dünne Menge S ∈ NP und eine deterministische Polynomialzeit-Orakelmaschine M mit SAT = L(M^S). Das heißt: SAT ist polynomiell Turing-reduzierbar auf eine dünne NP-Menge.

**Satz DT (PAPIER; Bausteine LEAN).** Unter H_sp^T gilt:
- (i) **E=NE ⇒ P=NP.** Für erfüllbare Formeln wird ein Zeuge in Polynomialzeit konstruiert.
- (ii) **EXP=NEXP ⇒ NP ⊆ QP**, ebenfalls mit Zeugen.

**Beweis in sieben Schritten**, in der Reihenfolge des Auftrags:

1. **Information.** M beantwortet SAT exakt. Vorverarbeitungen mit Lift sind erlaubt; ihre Korrektheit liefern `reconstruct_sound` und `reconstruct_complete` (LEAN, Bridge), etwa T141, T281, T287 und die polare Kontraktion.
2. **Zustandsraum.** Jede Orakelanfrage y hat |y| ≤ r(n). Der relevante Teil von S ist der Schnitt S^{=|y|} mit höchstens p(r(n)) Elementen.
3. **Elimination.** Sie entfällt: Der Schnitt wird nicht algebraisch eliminiert, sondern über Census und Position adressiert (§3).
4. **Rekonstruktion ohne vollständige Materialisierung.** Jedes Element wird bitweise aus Anfragen der Länge O(log n) gewonnen (`eq_of_census`). Materialisiert wird nur der polynomiell große Schnitt, nie eine exponentielle Tabelle.
5. **Kompensation.** Die Bitanfragen teilen sich die Census-Zahl c. Sie wird einmal je Länge bestimmt, nicht einmal je Anfrage.
6. **Amortisierte Kosten.**
   - Setze u = Zahl der noch offenen Teilanfragen und Ψ = 0.
   - Jede Teilanfrage kostet ≤ Q. Unter E=NE ist Q = poly(n) (`e_time_on_log_queries`); unter EXP=NEXP ist Q = QP (`poly_mul_qp`).
   - `telescope_exact`/`census_cost` (LEAN) ergeben Σw ≤ Q·u₀ mit u₀ = poly(n).
7. **Zeuge.** SAT ist selbstreduzierbar: n+1 Entscheidungen fixieren die Variablen nacheinander.

**Prüfpunkte.**
- **Uniformität:** M, p, r und die Hilfsmengen sind fest. Die deterministische Maschine für S_cnt und S_bit existiert nach Hypothese; der Algorithmus ist uniform, aber nur relativ zu dieser Existenz explizit.
- **Bit-Komplexität:** Alle Zahlen sind ≤ p(r(n)) bzw. ≤ r(n), also O(log n) Bits.
- **Quantoren:** ∃S ∃M (H_sp^T); ∀n ∀F.
- **Relativierung:** Der Beweis relativiert. ∎

**Korollare und Einordnung.**

| Aussage | Status |
|---|---|
| P=NP ⇒ H_sp^T (S=∅) | trivial |
| Unter E=NE: P=NP ⇔ H_sp^T (aus DT(i)) | PAPIER |
| E=NE ⇒ P=NP ⇔ E=NE ⇒ H_sp^T. Gilt für **jede** Beweisstrategie, weil P=NP ⇒ H_sp^T trivial ist. | PAPIER |
| H_sp^m (many-one) ⇔ P=NP | Mahaney Thm 3.3/Cor 3.6 ZITAT (Tech-Report); Umkehrung trivial. Umformulierung. |
| H_sp^btt ⇔ P=NP | Ogihara–Watanabe EXTERN. Umformulierung. |
| H_sp^T ⇒ NP ⊆ P/poly | Meyer, EXTERN |
| H_sp^T ⇒ PH ⊆ P^{SAT[log n]} | Kadin, ZITAT (Dissertation Thm 5.12 / Cor 5.13) |
| H_sp^T ⇒ P=NP | nicht bekannt |
| Wilson-Orakel A mit E^A=NE^A, P^A≠NP^A | Dort ist H_sp^T **falsch** (DT relativiert). Also hat „E=NE ⇒ H_sp^T“ keinen relativierenden Beweis. |
| EXP=NEXP-Version | H_sp^T liefert nur NP ⊆ QP. Für P=NP fehlt zusätzlich der Schritt QP → P, oder E=NE. |

---

## 6. Welche Prämissen von DT das Bestehende liefert und welche fehlt

| Prämisse von DT | geliefert durch |
|---|---|
| Census-Rekonstruktion (Schritte 2–5) | HIS85 (ZITAT) und LEAN-Kerne §3 |
| Kostenamortisierung (Schritt 6) | `telescope_exact`, `census_cost` (LEAN) |
| Exakte Vor- und Nachverarbeitung mit Lift (Schritte 1, 7) | T141 (LEAN `C_T141.projection`, `t141_lift`), T281/T282 (LEAN; polynomiell nur bei logarithmischer Tiefe), T287 (LEAN `decide_correct`, `witness_correct`, `gates_le`), Bridge `reconstruct_*` (LEAN) |
| Beobachtbare Reduktion | T76 „reduced interface“ dim Q = rank(VᵀU) (PAPIER und Skript, nicht Lean), V26 Prop 7.2 (PAPIER). Polynomiell nur bei Rang/Weite O(log N). Innerhalb von M nutzbar, erzeugt aber **kein** eingabeunabhängiges dünnes Orakel. |
| Stabilisierungsschranken T227/T229/T230 | Nur unter P=NP polynomiell (Register). Als Prämisse daher **zirkulär** und nicht verwendbar. |
| **H_sp^T** | **fehlt.** Kein Eintrag im durchsuchten Korpus konstruiert eine dünne NP-Menge, auf die SAT Turing-reduziert. |

**Bezug zu den Selektionsvektoren.** Längenuniforme Daten wie ein Selektionsvektor s_n, der für alle Instanzen der Länge n passt, ergäben eine dünne Menge {⟨1^n, Präfix von s_n⟩}. In NP läge sie nur bei einem NP-prüfbaren Korrektheitskriterium. Die Korrektheit „für alle F der Länge n“ ist ein ∀-Kriterium. Ein NP-Verifizierer dafür liegt im Korpus nicht vor; das ist OFFEN, keine Unmöglichkeitsbehauptung.

**Nicht verlangt.** R5/R5\* und MI-21 sind für DT **nicht** nötig. R5\* ist die offene Stelle der Route R mit Uhr, siehe `R5-DEPENDENCY-AUDIT-2026-12-05.md`.

---

## 7. Quelleninventar und Suchlog

**Korpus** (nur gelesen):
- theory: 372 MD-Dateien; manuscript: 116 MD-Dateien und 7 PDFs (per pdftotext);
- Proofbook frozen mit 21 671 Zeilen und current mit 18 277 Zeilen;
- Graph-Kopie (`graph_nodes.label`/`statement`).

**Suchbegriffe:** sparse | tally | census | Mahaney | Karp–Lipton | Kadin | Ogihara | Hartmanis | Berman | P/poly | E=NE | EXP=NEXP | downward | M21/R21 (mit Wortgrenzen).

**Befund:**
- Dünne und Tally-Mengen kommen nur auf der **Separationsseite** vor: T124 OBL-3C (Book-Tally), T155, T163/T183 D_sp, CJW-Magnifikation.
- Census-basierte Rekonstruktion oder Dünn-zu-dicht-Transfer in P-Richtung: kein Treffer außerhalb dieser Arbeit.
- M21/R21 als Bezeichner: 0 Treffer.
- Die Befehle stehen im Register.

**Literatur**

| Quelle | Status | Fundstelle |
|---|---|---|
| HIS85 | ZITAT | Autoren-PDF, OCR |
| Aaronson, „P =? NP“, Prop. 17 | ZITAT | S. 23 |
| Mahaney | ZITAT | Cornell TR80-417; die JCSS-Fassung EXTERN |
| Kadin | ZITAT | Dissertation TR88-900; die JCSS-Fassung EXTERN |
| Karp–Lipton, Meyer-Zuschreibung, Ogihara–Watanabe, Book 1974, Wilson | EXTERN | über Hemaspaandra–Ogihara, *Companion* Kap. 1, bzw. HIS85 |
| Dekhtyar 1976 | Inhalt nicht gefunden | — |

Die QP-Charakterisierung C2 ist in den geprüften Quellen nicht gefunden. Ungelesen sind noch Cai–Ogihara 1997 und arXiv 1012.2394; ihre Neuheit ist deshalb nicht geklärt.

---

## 8. Reproduce

**Lean** (Lean 4.35.0, Mathlib unter /opt/lean-mathlib): `LEAN_PATH=<mathlib> lean <file>`.

| Datei | Prüfsumme (sha256) | Ergebnis |
|---|---|---|
| `lean/PNP_DensityTransfer.lean` | `8a7b11f04d4386b53dfe4cb8ef6b90a9b7bcd422fcb01de984d69fc962d193d2` | 12 Sätze, rc=0, 0× sorryAx |
| `lean/PNP_PaddingDownward.lean` | `5fc91171f71c29c9fe6ce201bdabd440e49d6198bd2823e9c2c98637038b376d` | 7 Sätze, rc=0; nur Kopfkommentar korrigiert, Beweise unverändert |

**Rust:** `cd checks/density && cargo build --release && ./target/release/semantic_density`. Exhaustiv und deterministisch; für n≤5 gegen Brute Force geprüft.
