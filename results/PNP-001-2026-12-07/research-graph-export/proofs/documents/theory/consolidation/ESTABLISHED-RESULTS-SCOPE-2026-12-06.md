# PNP-001 — Etablierte Ergebnisse und ihr logischer Geltungsbereich (redaktionelle Konsolidierung, 2026-12-06)

Status: redaktionell. Diese Datei führt keine neuen Pflichten, Hypothesen oder Experimente ein. Der Vertrag `/root/contracts/PNP001-COST-COMPENSATION-RECONSTRUCTION-2026-12-05.md` ist beendet. MS und alle danach eingeführten architekturspezifischen Pflichten sind zurückgezogen. Abgeschlossene Richtungen bleiben geschlossen.

Labels: **BEWIESEN-Lean** (kompiliert, kein `sorry`, nur Standardaxiome) · **BEWIESEN-Papier** (Herleitung nachvollzogen, nicht formalisiert) · **BEDINGT** (Satz unter benannter Annahme) · **WIDERLEGT** · **EVIDENZ** (endliche Rechnung) · **EXTERN** · **AUTOR** (Schluss des Autors, nicht unabhängig verifiziert).

## 1. Unabhängig verifizierte Sätze

| Ergebnis | Aussage | Geltungsbereich | Status | Quelle |
|---|---|---|---|---|
| V17 Thm 11.5 (Teleskopierung) | w_i + Ψ_{i+1} − Ψ_i ≤ Q(u_i − u_{i+1}), Ψ, u ≥ 0 ⇒ Σw ≤ Ψ_0 + Q·u_0 | gültiger Kostensatz. Polynomial nur, wenn Ψ und u unabhängig von der Laufzeit beschränkt sind (sonst zirkulär) | BEWIESEN-Lean | `lean/consolidation/C_V17_Thm115_Equiv.lean` (`telescope_bound`) |
| Umkehrung zu 11.5 | jeder Lauf erfüllt die Prämisse mit Ψ = Restarbeit | schließt nur die zirkuläre Anwendung aus; entwertet den Satz nicht | BEWIESEN-Lean | dto. (`premise_of_any_run`) |
| V9 Kor. 5.3 | symbolischer Ausdruck mit ≤ 2m+n−1 Knoten, polynomial konstruierbar | Konstruktion. Die Auswertung ist laut V9 Z. 362 selbst „not necessarily polynomial“ | BEWIESEN-Papier | `manuscript/originals-V5-V9/…v9_EN.md` |
| Blockauswahl | ein rekursiver Halbierungsplan existiert polynomial | keine eigenständige Pflicht (Owner-Streichung, bestätigt) | BEWIESEN-Papier | COST-COMPENSATION §8 |
| T363 §16.3 | an hull-exakten Stillständen erhält jede einzelne Festlegung die Erfüllbarkeit | hull-exakte Zustände; 74/75 gemessene SAT-Stillstände sind hull-exakt (EVIDENZ) | BEWIESEN-Papier, Teile Lean (`T363S.affine_barrier`) | `theory/T363-…md` Z. 397–433 |
| T363 §23.2 | jeder Operator, der nur implizierte Konsequenzen ableitet, stoppt bei aff(Sol) | alle Operatoren dieses Typs | BEWIESEN-Lean | T363 Z. 711 |
| R_min(G) = \|Col₃(G)\|/3 | minimale affine Überdeckung über 𝔽₃ für zusammenhängende 3-färbbare G | betrifft nur die Größe der Lösungsraum-Darstellung, nicht die Zeugenkonstruktion | BEWIESEN-Papier | UNIFIED §14 |
| T141 | ∃x ∀i q_i(x,y) = 0 ⇔ U(y)V(y) = 0, x*(y) = U(y) | Identität universell; Kosten der U/V-Auswertung nicht Teil des Satzes | BEWIESEN (Lean, kompiliert) | UNIFIED §13 |
| T271 | d_P + d_D = k; W ≤ poly · Σ 2^{min(d_P,d_D)} | unabhängige Blöcke | BEWIESEN, klassenspezifisch | UNIFIED §13 |
| T283-Bilanz | S_{i+1} + D_i = S_i + C_i | Identität korrekt | BEWIESEN | T283 |
| Primal-duales Kriterium | Block erfüllbar ⇔ Hᵀv(y) ∈ span{h_i : i ∈ J(y)} | lineare Blöcke | BEWIESEN-Papier | COST-COMPENSATION §7 |
| V9 Thm 9.13–9.16 | Auswertung auf der Matching-Klasse, der Komponenten-Paritätsklasse und bei identischen Inzidenzspalten | nur diese Klassen (vgl. V17 §11.2.1) | AUTOR-Satz, klassenspezifisch | V9 |

## 2. Widerlegungen (Geltungsbereich exakt)

| Behauptung | Gegenbeispiel | Geltungsbereich der Widerlegung | Status |
|---|---|---|---|
| `PolyShared` (T283, unveränderte syntaktische Substitution) | disjunkte Exact-One-Klauseln: ≥ 8^m Knoten | nur diese Implementierung, **nicht** die evolutionäre Architektur | WIDERLEGT, Lean (`C_T283_NotPolyShared.lean`) |
| polynomiales R für T358 (affine Überdeckung) | Prisma C_{2r}×K₂: R_min ≥ 2^{n/2} | Darstellungsgröße; ein Zeuge ist trotzdem linear konstruierbar | WIDERLEGT, Papier |
| COV(U) ⇔ Restkern-SAT ∈ P | — | nur „⇒“ gilt | korrigiert |
| „Stillstand ⇔ S ≠ aff(Sol)“ (Claude, 2026-12-06) | T363 Z. 404 | — | zurückgenommen (§10.7) |
| MS als notwendige Bedingung (Claude) | — | nur hinreichender Weg; Äquivalenz nur BEDINGT | zurückgezogen (§10.7, §10.9) |

## 3. Externe Quellen (nicht selbst bewiesen)
- OpenAI, „The Exponential Time Hypothesis is False“: Abstract-Aussage ZITAT, Primärquelle gelesen (revidiert 25.10.2026). #k-SAT in (n+m)^{O_k(1)} · 2^{n/(log n)^{1/2+o(1)}}. Beweis EXTERN. Keine Gegenschranke dieser Konsolidierung hängt von ETH ab.
- Marx; Darwiche; Darwiche–Marquis; Huang–Darwiche; Abo Khamis–Ngo–Rudra; Kimmig et al.: Sie stützen einzelne Mechanismen. EXTERN (Owner-Literaturabgleich).

## 4. Schluss des Autors (AUTOR, nicht unabhängig verifiziert)
- Arbeitshypothese: Die nötigen Mechanismen liegen im historischen Korpus vor, sind aber noch nicht zu einem vollständig verifizierten Beweis zusammengesetzt.
- Owner, 2026-12-06: Die Literatur unterstützt das Abrücken von statischen Strukturgrenzen. Sie liefert keinen externen Satz für universelle Polynomialität. „Ein abschließender P=NP-Beweis ist damit noch nicht belegt.“
- Owner, 2026-12-06: Die universelle polynomiale Auswertung des Gesamtplans ist „nicht abschließend belegt“.

## 5. Abgrenzung
- Unabhängig verifiziert sind die Sätze in §1 und die Widerlegungen in §2, jeweils nur in ihrem angegebenen Bereich.
- Ein unbedingter Beweis polynomialer Gesamtarbeit W(F) liegt im geprüften Korpus nicht vor. Das ist eine Feststellung über die geprüften Quellen, kein Satz über den Gesamtkorpus.
- Nicht geprüft wurden: archivierte Chats, die Volltexte von V18, V19, V23 und V26 (inzwischen gesichert, siehe §6) sowie die PDF-Volltexte von V20 und V22.

## 6. Gesicherte Originale
- `manuscript/originals-V5-V9/` (SHA256SUMS 5/5)
- `manuscript/recovered-from-branch/`: V18- und V19-Supplement (MD), V23 corrected (PDF), V26 (PDF), mit SHA256SUMS. Quelle ist Branch `recovery-2026-12-05` von `tonnestate/PNP-001-research`; am 2026-12-06 nur gesichert, nicht ausgewertet.
- `manuscript/`: V10, V12–V17, V22 (PDF); `manuscript/owner-uploads-2026-12-05/`: V20, V21, V24, V25.
