# Algorithmic Performance, Refuted Necessities and Asymptotic Complexity — Kapitelentwurf (INTERN, nicht veröffentlichen)

Stand 2026-12-05. Entwurf für das Schlusskapitel; das Manuskript ist nicht verändert. Jede Zahl ist an der genannten Primärstelle geprüft. Statuslabels nach /root/.claude/CLAUDE.md.

## 1. Exponentieller Zustandsraum gegen exakte Auswertung (V5 Thm 9.13 = V17:836–870, ZITAT, BEWIESEN)

Familie F_r auf 4r−1 Variablen. Paritätsraum 2r; minimale globale Linearisierungsdimension r; die Greedy-Konstruktion aus §9.9 wählt Dimension 2r. Exakte Zählung durch eine Zwei-Zustands-Rekursion Z_r = 2Z_{r−1} + 2Z_{r−2}, Z₁ = 3, Z₂ = 8: O(r) Ganzzahloperationen, O(r²) Bitoperationen (V17 Beweis, Zahlen ≤ 2^{4i−1} in Schritt i).

| Variablen 4r−1 | r | Greedy-Features 2^{2r} | minimale Features 2^{r} | Rekursionsschritte |
|---|---|---|---|---|
| 99 | 25 | 2^50 | 2^25 | 25 |
| 199 | 50 | 2^100 | 2^50 | 50 |
| 499 | 125 | 2^250 | 2^125 | 125 |
| 999 | 250 | 2^500 ≈ 3,27·10^150 | 2^250 | 250 |

- Trennung: Enumeration der Greedy-Features 2^{Θ(n)} gegen Rekursion O(n²) Bitoperationen. Theoretische Operationszahlen, keine Laufzeitmessungen.
- Selbst die *minimale* globale Linearisierung ist 2^{Θ(n)}; die Trennung hängt also nicht an der Greedy-Wahl.
- **Reichweite:** Die Entscheidung ist trivial (Z_r ≥ 3). Getrennt werden Feature-Enumeration und exaktes Zählen, nicht die Entscheidung.

## 2. Algorithmusläufe (T363, Evidenz, keine Beweise)

**Selbsttest** (600 Brute-Force-Instanzen, n ≤ 18; T363 §16.1, §20.4):
- Ohne PHASE 94 SAT-Stalls; mit PHASE 75.
- Kette der zertifizierten Operatoren: lineares Zertifikat 75 → 59; alle Variablenliterale 58; Greedy für NAND-Mengen **1**; plus Fallsplit (§20.2, Lean `T363R.split_commit`) **0**.
- Ergebnis: 600/600 entschieden, nur zertifizierte Commitments, 442 SAT, 158 UNSAT, 0 Fehlentscheidungen.
- Grenze: n ≤ 18, endlich; sagt nichts über Asymptotik.

**Größere Kontrollen** (müssen mit in die Arbeit):
| Lauf | Konfiguration | Ergebnis | Quelle |
|---|---|---|---|
| DPLL-SAT r13 n150 | PHASE+FORCE2+RETRACT+ALLV, nur zertifiziert | 11/12 Sat verifiziert, 1 Stall, 0 Unsat | §20.6 |
| C1 n150/n300 | FORCE2 mit blindem Commit | 18/18 Sat verifiziert | §20.6 |
| C3, 34 SAC-UNSAT | FORCE2, Timeout 600 s, vom Host bei 19/34 gestoppt | 8 widerlegt, 7 Stall, 4 Timeout, 15 nicht gelaufen | §20.6 |
| r13 n150/n300, 120 Instanzen | PHASE+FORCE2, ohne Commits | 102 Unsat, 12 Sat, 6 Stall; ν₀ = 32 bei n300 | §23.13 |

Der polare/AND-Zyklus aus §23.21 ist auf keiner dieser Kontrollen gelaufen.

## 3. Widerlegte Notwendigkeiten (Register `STRUCTURAL-NOT-NECESSITY-REGISTER-2026-12-05.md`, 23 Zeilen)

| Behauptete Notwendigkeit | Ergebnis | Träger |
|---|---|---|
| Exponentieller Darstellungsraum erzwingt exponentielle Auswertung | WIDERLEGT auf unbeschränkten Familien | V17 Thm 9.13; V26 Thm 4.1; T267.4; DNNF H_G (§23.22, Lean); T31 C2 (BEDINGT) |
| Effiziente Auswertung braucht global kleine Rangparameter | WIDERLEGT auf Familien | Thm 9.13 (Linearisierungsdim. r); DNNF H_G (max. Polarrang n) |
| Nichtlineare Systeme müssen vollständig linearisiert werden | WIDERLEGT | T48 / Register 19; Thm 9.13 |
| Jede Kontraktion muss den Polarrang senken | WIDERLEGT | Rang-Gesetz k−1 ≤ k' ≤ k, Lean `T363_AndRank.rank_law`; Gegenbeispiel `cex_pivot` |
| P = NP / NP = coNP / SETH / ETH | **nicht berührt** | braucht universelle Schranke (BRL) |

**Reichweite:** Bis auf T31 C2 (Parität, BEDINGT) haben alle Familien eine triviale Entscheidung. Widerlegt ist jeweils der Schluss „Struktur ⇒ Aufwand“, nicht eine Untergrenze für SAT.

## 4. Zusammenhang der beiden Forschungsphasen — beide Richtungen

**Wo die Konstruktion die Separationsstrukturen auswertet:** Thm 9.13, V26 Thm 4.1, T267, DNNF H_G, T31 C2: genau die Familien, auf denen die Separationsphase exponentielle Strukturen gemessen hat, werden polynomiell gezählt oder bezeugt.

**Wo sie es (bedingt) nicht tut — gehört ebenso in die Arbeit:**
- Lemma Ü (`PROOF-SYSTEM-PLACEMENT-2026-12-05.md`, Refuter `REFUTER-LEMMA-U-2026-12-05.md`: confirmed für den Zyklus ohne CSPLIT, kill für die Fassung mit CSPLIT): Jede UNSAT-Ausgabe des Zyklus ohne §20.2-Fallsplit ist eine PC_F₂-Widerlegung vom Grad ≤ 6 + 2ν₀.
- Lauria–Nordström Thm 3.7 und Alekhnovich–Razborov geben PC-Grad Ω(N) auf Positive-1-in-3-Kodierungen ⇒ dort ν₀ = Ω(N), Auswertung 2^{Ω(N)}.
- Messung passt dazu: ν₀ = 32 ≈ 0,3·dim S bei n300 (§23.13).
- Mit CSPLIT gilt die Gradschranke nicht (+1 pro bedingtem Commit); ob CSPLIT selbst kurze Widerlegungen jenseits von PC_F₂ liefert, ist OFFEN.
- Folge für den Zyklus ohne CSPLIT: Der dokumentierte Zyklus widerlegt weder Feiges Hypothese noch liefert er ein polynomiell beschränktes Beweissystem (Cook–Reckhow); der Abschluss braucht Operatoren außerhalb von PC_F₂ mit Grad o(N).

## 5. Globale Kostenbilanz (V17 Thm 11.5, UB-5)

T_total(N) = T_init + T_search + T_evolution + T_contraction + T_verification + T_output

| Term | Schranke | Status |
|---|---|---|
| T_init (Kodierung der Produkte) | O(N²) | BEWIESEN |
| T_search (Pivotsuche, §23.20) | O(m²)·T_Gauß pro Runde | BEWIESEN |
| T_evolution + T_contraction (≤ n Runden, §23.21) | O(N^{c+3}) | BEWIESEN; c nicht bestimmt |
| T_verification (Zeuge prüfen) | O(N) | BEWIESEN |
| T_output (Zeugenrekonstruktion, `contract_witness`) | O(N²) | BEWIESEN |
| Auswertung blockierter Reste | 3^{ν₀}·poly(N) | polynomiell ⇔ ν₀ = O(log N) = **BRL**: ohne CSPLIT WIDERLEGT (BEDINGT auf Ü, 0.82); mit CSPLIT OFFEN |

**Schluss:** Uniform polynomiell ist die Summe nur unter BRL. Ohne BRL ist der Hauptsatz nicht ziehbar. Für den Zyklus ohne CSPLIT ist BRL bedingt widerlegt; der einzige verbleibende Kandidat im Operatorbestand ist CSPLIT/MI-21′. **R-Weg (FINAL-PROOF-CHAIN-STATUS, Abschnitt „R-Weg“):** Die Entscheidung folgt auch ohne BRL aus einer polynomiellen Zeugenrekonstruktion R mit Uhr. Ü und die PC-Gradschranken betreffen nur Widerlegungen und beschränken R nicht. Offen ist dann allein R5: Totalität auf der SAT-Seite. Der Kapitelentwurf behauptet daher keine Widerlegung von P ≠ NP, ETH, SETH, Feige oder Cook–Reckhow.

## Reproduce
- Lean: `lean/T363_Polar.lean`, `T363_AndRank.lean`, `T363_HullCex.lean`, `T363_ExistElim.lean`, `T363_DnnfFamily.lean` — je `cd /opt/lean-mathlib && PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean -j1 <Datei>` (Speicher begrenzen, z. B. `systemd-run --scope -p MemoryMax=6G`); erwartet rc = 0, Axiome nur propext, Classical.choice, Quot.sound.
- Läufe: `checks/t316/src/bin/factorsel.rs`, Vorhersagen `scratchpad/fs/PRED-phase.txt` (flüchtig).
