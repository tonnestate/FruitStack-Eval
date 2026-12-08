# R5 Dependency Audit — Reduktion auf die kleinste offene Pflicht (INTERN) — 2026-12-05

Priorität R5 (Owner 2026-12-05). OBL-Ω eingefroren (T160–T183; OBL-Ω ⇒ P ≠ NP, T183:52), nur unabhängig gültige Lemmata/Gegenbeispiele werden genutzt. Quellen: `VERIFIED-THEOREM-DEPENDENCIES.jsonl`, `recovery/A–D`, `FINAL-PROOF-CHAIN-STATUS-2026-12-05.md`.

## 1. Abhängigkeitsgraph von R (Zeugenrekonstruktion mit Uhr)

```
R1 Uhr-Entscheidung (T257, T359 §Selbstreduktion)          BEWIESEN
 └─ R ist poly auf SAT  ⇐  R2 ∧ R3 ∧ R4 ∧ R5
R2 Semantik + Zeugenrückgabe
   Cl-Soundness  T363S.affine_barrier (§16.1/16.2)           BEWIESEN Lean
   Kontraktion   T363P.contract (Equiv), contract_witness    BEWIESEN Lean
   Retraktion    §18.2; CSPLIT T363R.split_commit            BEWIESEN Lean
   Existenz-Elim REG8.exists_elim (nur Projektion)           BEWIESEN Lean
R3 Schrittzahl ≤ n, jeder Schritt poly (§16.4; Pivotsuche §23.20) BEWIESEN
   (V17 Thm 11.5 nur Format: Prop 11.8 UB-4 ⇔ poly)
R4 free_commit: S = aff(Sol) ⇒ jede Option zulässig (T363_Select) BEWIESEN Lean
R5 Fortschritt auf erreichbaren SAT-Zuständen                 OFFEN
   abstrakt: R5.reach_final (Lean) — R5_reach ⇒ Zeuge in ≤ μ(s₀) Schritten
```

Quantoren/Uniformität geprüft: R2–R4 gelten ∀F in der Klasse C = „positive 1-in-3 + affine Nebenbedingungen“ (§16.4), C ist unter Commit abgeschlossen und enthält alle Eingaben; Zeugenkonsistenz global, weil `contract` eine Bijektion der Lösungsmengen ist. Einzige nicht bestimmte Konstante: Gauß-Exponent c (mechanisch, kein Gap).

## 2. Was frühere Grenzen heute bedeuten (aufgehoben / überholt / weiter gültig)
| Grenze | Status für R5 | Beleg |
|---|---|---|
| Rang muss je Schritt sinken | überholt: k−1 ≤ k' ≤ k, nicht nötig | `rank_law` |
| Ein-Richtungs-Retraktion blockiert (§20.4) | überholt durch CSPLIT (Selbsttest 0) — nur n ≤ 18 | §20.4 |
| BRL / PC-Grad Ω(N) (Lemma Ü) | **irrelevant** für R (nur Widerlegungsweg) | REFUTER-LEMMA-U |
| MI-21 stark, OBL-Ω | nicht nötig | — |
| T360 `two_solutions` (keine lokale Deduktion) | trifft Deduktion, nicht Commits | T360 |
| T353 `tree_no_relation`, T358 `triangle_not_coset` | treffen lokale Merges / affine Darstellung, nicht R | Lean |
| Hull-Exaktheit von Cl | **widerlegt** auf erreichbarem SAT-Zustand `r13-n150-m97-17` | T363:433 |
| T361 φ>0 | hinreichend, nicht notwendig | T361 |

## 3. Scheinbar unabhängige Pflichten — erledigt oder redundant?
Keine ist anderswo bewiesen. Sie sind **redundante Formen derselben Pflicht** (je äquivalent zu „R poly auf C“): T349 Registerschranke · T359 Präfix-Orakel O(v,i) · T360 β-Verzweigung · T361 φ-Lücke · T362 konsistenter Selektionsvektor s (`mem_iff`) · V17 Prop 11.6 Zweig 4 · Portfolio-Abdeckung · §16.4 Hull-Exaktheit. **Nicht zu führen als getrennte Pflichten.**

## 4. Die kleinste offene Pflicht — exakte Form

**Definitionen (T363).** Zustand s = (S, Q|_S) in C, Cl = PHASE-Closure (§16.1). Kandidaten Γ(s): Optionen aktiver Defekte und alle Variablenliterale (§20.4). Ein *Zertifikat* für γ ∈ Γ(s) ist eine §18-Retraktionsrichtung d (Lean-geprüfte Soundness) oder ein CSPLIT-Paar (§20.2).

**Satz (§20.3, BEWIESEN).** Für festes γ existiert ein §18-Zertifikat ⇔ das Meta-System M(s,γ) = {a·d = 1, lineare Zeilen, Produkte p_i(d)·q_i(d) = 0} im Richtungsraum ist lösbar; M(s,γ) liegt wieder in C.

**Offene Pflicht R5\* (OFFEN).**
∀ s erreichbar von F ∈ C mit Sol(s) ≠ ∅ und Cl(s) stalled:
∃ γ ∈ Γ(s): M(s,γ) lösbar *oder* ein CSPLIT-Paar existiert —
**und** die gesamte Rekursion über Meta-Instanzen hat polynomielle Größe und Tiefe.

**Fehlende Inferenz (präzise).** Aus „s erfüllbar, Cl stalled“ folgt bisher weder
(i) die *Existenz* eines Zertifikats (Gegenstück: `m97-17` hat keines für blinden Commit; ob ein §18/CSPLIT-Zertifikat existiert, ist offen), noch
(ii) dass das Meta-System M(s,γ) *leichter* ist als s (§20.3: Schwierigkeit wird verlagert, nicht verringert; „progress occurs exactly when the meta-instance is easy“, T363:506).
Ein Beweis von R5\* braucht ein Maß, das beim Übergang s → M(s,γ) streng fällt (z. B. Dimension, aktive Defekte) und polynomiell beschränkt ist. **Ein solches Maß ist im Bestand nicht definiert.** Das ist die kleinste echte mathematische Lücke.

**Stärke.** R5\* impliziert P = NP (§16.4 Umkehrung: aff(Sol) berechnen entscheidet SAT). Keine Reduktion kann unter diese Stärke gehen; R5\* ist die schwächste im Bestand formulierbare Form, die nur bewiesene Operatoren nutzt.

## 5. Klassifikation
| Art | Einträge |
|---|---|
| Echte mathematische Lücke | R5\* (Maß für Meta-Rekursion; Existenz eines Zertifikats an erfüllbaren Stalls) |
| Formaler Mangel | T289 `φ_aff` sorry; 28 Lean-Dateien ohne Log; T287 `run`↔Schaltung nicht mechanisiert |
| Dokumentation | 1 077 Registerzeilen ungelesen; T264–T267; SHA256SUMS ab T290 |
| Unzugänglich | V20, V21; Sicherheitssperre (ein fachfremdes Beispiel in T360, für keine Pflicht nötig) |
| Redundant | §3-Liste; BRL; MI-21; Hull-Exaktheit; CSPLIT-Vollständigkeit; UNSAT-Zertifikate |

T259.1 = Levin 1973 Thm 2: Quelle geschlossen (Owner-Prüfung am Original, s. MISSING-PRIMARY-SOURCES). Portfolio-Form bleibt eine Umformulierung von R5\*, keine Abschwächung.

Cook–Reckhow (Owner-Hinweis, korrekt): polynomiell beschränkte Beweissysteme ⇔ NP = coNP, nicht P = NP; betrifft nur den Widerlegungsweg und ist für R5 ohne Belang.

## Nachtrag: unabhängige Bestätigung in V20/V21 (2026-12-05)
- V21 **Prop 8.2**: P = NP ⇔ die Klasse der paired-port-affinen Instanzen (2-CNF im Unterraum, ein verbotenes Paar je Block) ist poly entscheidbar. Das ist dieselbe Restklasse wie §16.4/§20.3 (Defekte der Kodimension 2 nach Thm 5.1) — R5\* ist also nicht eine neue Pflicht, sondern seit V20 als „remaining target“ benannt.
- V21 **Prop 8.1** (Finite-Prefix-Ressourcenzertifikat) = Zertifikatsformat wie V17 Thm 11.5; erzeugt keine Polynomialität (Text selbst).
- V21 **Thm 6.3**: beste bewiesene allgemeine Schranke O*(min{2^{⌊n/2⌋}, 3^{ρ/2}, 2^{2m−ρ}, 2^h}) ≤ O*(2^{0.885 m}); exponentiell, berührt R5\* nicht.
