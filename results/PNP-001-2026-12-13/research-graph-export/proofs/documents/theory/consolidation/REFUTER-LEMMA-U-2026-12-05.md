# Refuter-Prüfung Lemma Ü (PROOF-SYSTEM-PLACEMENT-2026-12-05.md) — 2026-12-05

Rolle: REFUTE-first, frischer Kontext (Claude Opus 5.5, Subagent). Methode: `/root/.claude/CLAUDE.md`, Wissenschaftliche Methode.
Gelesen: Ziel-Datei vollständig; T363 §16–§18, §20.1–20.6, §21.1–21.10, §23.14, §23.19–23.21; `lean/T363_Polar.lean` Z. 131–176;
FINAL-PROOF-CHAIN-STATUS Z. 38–92; arXiv:2306.00125 nur Abstract (WebFetch). Keine Experimente, kein Lean-Lauf (nicht nötig: alle
geprüften Schritte sind kurze algebraische Identitäten, unten hergeleitet).

Setting der Prüfung: PC über F₂ mit Boolean-Axiomen x²−x, **ohne** Twin-/Negationsvariablen. Über F₂ ist x̄ = 1+x affin,
daher ist PCR_F₂ gradgleich mit PC_F₂; die Wahl ist folgenlos.

## Urteile pro Teilbehauptung

| Teil | Urteil | Kern | Konfidenz |
|---|---|---|---|
| Ü1 Cl/PHASE/XOR | **confirmed** | Grad 2, dynamische Wiederverwendung affiner Zeilen | 0.92 |
| Ü2 Polar-/AND-Kontraktion, n Runden | **confirmed** | Grad wächst nicht mit der Rundenzahl (Herleitung unten) | 0.88 |
| Ü3 FORCE2 | **confirmed** (falls Probe-Schachtelung beschränkt) | +1 lokal, Ergebnis affin | 0.85 |
| Ü4a §18.2 Retraktion | **confirmed** | echte PC-Simulation, nicht nur sat-erhaltend | 0.87 |
| Ü4b §23.14 retract3 | **confirmed mit Reparatur** | Fall S_v = ∅ fehlt, leicht ergänzbar | 0.82 |
| Ü4c §20.2 CSPLIT „Grad ≤ 6“ | **kill** | +1 *kumulativ pro CSPLIT-Commit*, nicht konstant | 0.85 (für „Lücke real“) |
| Ü5 3^{ν₀}-Auswertung | **confirmed** | Entscheidungsbaum Tiefe 2ν₀, Blätter Grad 2 | 0.9 |
| Transfer LN → Positive 1-in-3 | **confirmed** (affin, e = 1) | „over any field“ nur über Autor + Abstract | 0.93 |
| Folge „BRL falsch“ für §23.21-Zyklus *wörtlich* (Cl, XOR, Pivot, Kontraktion, 3^{ν₀}; ohne Retraktionen) | **prototype** (nahe confirmed) | Kette schließt | 0.80 |
| Folge „BRL falsch“ für Zyklus **inkl.** §20.2 CSPLIT | **research** | nur ν₀ + #CSPLIT/2 ≥ (cN−6)/2 bewiesen | – |

## 1. Gradwachstum über n Kontraktionsrunden (Angriff 1) — hält

- λ ist **linear**: `lean/T363_Polar.lean:137` `l_shift` benutzt `map_add`, `map_smul`; Vorwärtsabbildung `contract.toFun` Z. 152:
  `x.1 + l x.1 • d`. q⋆ ist nur über `hq : qs(x+d) = qs x + 1` (Z. 131 `qs_shift`) eingebunden, nicht in φ.
- Eigene Herleitung der Schlüsselidentität (Ziel Z. 91): Für y ∈ H sei q_j'(y) = q_j(y + q⋆(y)d), φ(x) = x + λ(x)d.
  q⋆(φ(x)) = q⋆(x) + λ(x)·Δ_d q⋆ = q⋆(x) + λ(x), also φ(x) + q⋆(φ(x))d = x + q⋆(x)d und
  **q_j'∘φ = q_j(x + q⋆(x)d) = q_j + q⋆·c_j** als Boolesche Funktionen. Die gradgleiche (≤ 2, §23.19 (B)) multilineare
  Darstellung von q_j' komponiert mit linearem φ hat Grad 2; die Differenz zu q_j + q⋆c_j (Grad 3) liegt im Boolean-Ideal in Grad 3.
  q⋆c_j ist aus Γ in Grad 3 ableitbar (q⋆ ∈ span q_k, c_j affin). ✔
- Mehrere Runden: Sei D_{r+1} der Grad der Widerlegung von Γ_{r+1}. Pullback über das lineare φ_r gibt Grad D_{r+1},
  plus Ableitungen Γ_r ⊢ Γ_{r+1}∘φ_r in Grad 3 ⇒ **D_r = max(D_{r+1}, 3)**. Keine Akkumulation; die Komposition wird nie
  als Polynom gebildet, nur rekursiv rückgezogen. Boolean-Axiome von Koordinatenformen: (Σx_i)² = Σx_i² über F₂ ✔.
- Produktdarstellung nach Kontraktion (§23.20 (1), L·uv = L·f_L): überall gültige Identität, von mir für alle 6 Tabellenfälle
  nachgerechnet ✔. Keine Extension-Variable. Angriff 1 **gescheitert**.

## 2. 3^{ν₀}-Auswertung (Angriff 2) — hält

- §21.7/21.9 (T363 Z. ~630–660): Fixieren der 2ν₀ Faktorformen von J₀; jeder Nicht-Packungsdefekt hat eine Faktorkombination
  in W₀, wird also affin. In PC: (ℓ_i − β)k_i bzw. ℓ_i(k_i − ℓ_i − c) liegen im Ideal der fixierten Formen in Grad 2; Gauß Grad 1;
  der verbotene Ast (1,1) ist q_j = 1, Grad 2. Baumtiefe ≤ 2ν₀, (F2) +1 pro Ebene ⇒ **≤ 2 + 2ν₀** ✔.

## 3. Retraktionen (Angriff 3) — §18.2/retract3 halten, §20.2 bricht

- **Prinzip ist korrekt.** Die Simulation braucht keine Implikation Γ ⊨ (ℓ = 0). Sie zieht die Widerlegung π von Γ ∪ {ℓ}
  über das *affine* R zurück: π∘R widerlegt Γ∘R ∪ {ℓ∘R}, mit ℓ∘R ≡ 0 als Polynom, und Γ ⊢ Γ∘R in Grad ≤ 4–5 (Zertifikat + (F3)).
  Damit ist die erfüllbarkeitserhaltende Regel durch eine echte PC-Ableitung von Γ ersetzt. Bei §18.2 liegt d ∈ dir(S), also
  e_k∘R = e_k ✔.
- **retract3 (Ziel Z. 117–129):** C1 gibt ℓ∘R' ≡ k∘R' ≡ 0 ✔; die Gruppe G_j(v) ist ⊆ {00, s} (adm_closed), also verschwindet
  Δ_{d_v}q_j auf S_v ✔. **Lücke (reparierbar):** Für v mit S_v = ∅ verlangt §23.14 (T363 Z. 836) C1 nicht; dann ist ℓ∘R' ≢ 0.
  Reparatur: Γ ⊢ ℓ(1+k) aus der Cl-Widerlegung von S_10, mit ℓk ∈ Γ folgt Γ ⊢ ℓ, also ℓ∘R' ableitbar. Grad bleibt konstant.
- **§20.2 CSPLIT (Ziel Z. 130–134) — kill für „Grad ≤ 6“.** Die angegebene Simulation splittet nach (F2) auf γ und wendet in jedem
  Ast §18 auf **die gesamte nachfolgende Widerlegung π** an. (F2) erhöht den Grad *dieser* Widerlegung um 1:
  **D_r = max(D_{r+1}, 5) + 1**. Bei k CSPLIT-Commits auf dem Pfad folgt Grad ≤ max(6, 2+2ν₀) + k, mit k bis n. Der Autor
  zählt den Split als lokale Konstante und setzt δ = 0 (Ziel Z. 13, Z. 152). Ein CSPLIT ist aber genau ein zweiseitiger Split,
  der den Rest umschließt. Die Alternative, π über das quadratische R = z + ℓd₀ + ℓγ(d₀+d₁) zurückzuziehen, verdoppelt den Grad;
  das ist schlechter.
- **Selbstwiderspruch im Ziel:** Z. 244 nennt als P-verlassend „(b) PR-Retraktionen mit nichtlinearer Zeugenabbildung, d. h.
  bedingte Zuweisungen“. CSPLIT *ist* das (Zeuge quadratisch in (ℓ, γ); T363 Z. 501 nennt es selbst „affine form of a conditional
  autarky“, SBC⁻-artig). Z. 135–140 argumentiert genau gegen solche Regeln.
- Gewicht: §20.4 (T363 Z. 508–514) zeigt, dass gerade CSPLIT die Restblockaden auflöst (Stalls 1 → 0). CSPLIT ist also nicht
  marginal.
- Gegenhypothese, offen: CSPLIT könnte konstant-gradig simulierbar sein, mit einem Trick, den ich nicht sehe. Probe (discovery):
  entweder eine Grad-O(1)-Simulation eines CSPLIT-Schritts konstruieren, oder eine Familie mit PC_F₂-Grad Ω(N) suchen, die durch
  poly viele CSPLIT-Commits plus Cl widerlegt wird. Kandidat: eine Positive-1-in-3-Kodierung von PHP, analog
  Bonacina–Bonet–Kolokolova–Lauria.

## 4. Transfer der Untergrenze (Angriff 4) — hält

- P(G) (Ziel Z. 179–189): Die Kanten-Constraints 1-in-3(x_uc, x_vc, z) erzwingen „höchstens ein Endpunkt hat Farbe c“, z ist
  funktional bestimmt; equisatisfiable ✔.
- Substitution z := 1 + x_u + x_v. Nachgerechnet: x+y+z+1 ↦ 0; xz ↦ x + x² + xy ≡ xy (Grad 2); Boolean-Axiom für z in Grad 2 ✔.
  Eine PC_F₂-Widerlegung vom Grad D von P(G) ergibt eine vom Grad max(D, 2) für (2.2) ✔.
- LN Thm 3.7 „over any field“: Das Abstract (arXiv:2306.00125, gelesen) bestätigt die lineare PC-Gradschranke für k-Färbung,
  nennt aber keinen Körper. Die Körperunabhängigkeit ist für mich **EXTERN** (Autor: §3-Kopf und Thm 1.1 gelesen). Mit k = 3
  fest und Grad O(1) gilt N = Θ(n) ✔.
- Rechenfehler zugunsten des Autors: Aus 2 + 2ν₀ ≥ cN folgt ν₀ ≥ (cN−2)/2. Die angegebene Schranke (cN−6)/2 ist schwächer und
  korrekt.

## 5. Weitere Lücken (Angriff 5)

- (a) **Umfang:** Der Zyklus §23.21 (3) (T363 Z. 1139–1157) enthält wörtlich *keine* Retraktionen. Lemma Ü (Ziel Z. 8–11) nimmt
  §18, §20.2 und §23.14 hinzu. Für den wörtlichen Zyklus schließt die Kette. Für die factorsel-Konfiguration mit `CSPLIT=1`
  schließt sie nicht.
- (b) FORCE2/Cl-Schachtelung: Ruft Cl auf einem Probe-Ast selbst FORCE2 auf, kostet jede Schachtelungsebene +1. Beschränkte
  Tiefe ist unkritisch; unbeschränkte Tiefe ist dieselbe Lücke wie CSPLIT. Nicht im Code geprüft (`checks/t316/src/bin/factorsel.rs`).
- (c) BRL-Ersatzformen in FINAL-PROOF-CHAIN-STATUS Z. 85–92 und MI-21′ (§23.20 (5)) erlauben ausdrücklich „case splits“. Jeder
  Split addiert +1 entlang des Pfads. Für sie gilt nur Grad ≤ 6 + 2ν₀ + (Splittiefe), nicht die Aussage „BRL widerlegt“.
- (d) Ü ist eine Gradaussage über UNSAT-Ausgaben. Auf LN-Instanzen erreicht der Zyklus nach ≤ n Runden immer einen blockierten
  Rest, und die 3^{ν₀}-Auswertung ist exakt (`branch_decomp`). Die Folge ν₀ = Ω(N) ist daher nicht vakuös ✔.

## 6. Konfidenz (hergeleitet)

- **Ü für den wörtlichen Zyklus.** Prior 0.6 (wie Autor). Ü1, Ü2 und Ü5 habe ich unabhängig nachgerechnet; der riskanteste Teil,
  die Mehrrunden-Identität, ist exakt bestätigt. Likelihood-Verhältnis ≈ 5, Odds 1.5·5 = 7.5, also **P ≈ 0.88**.
  Residuum: undokumentierte factorsel-Operatoren und Probe-Schachtelung.
- **Transfer.** 0.93. Residuum: Körperunabhängigkeit von LN aus zweiter Hand.
- **„BRL für den wörtlichen §23.21-Zyklus falsch“: 0.88 · 0.93 ≈ 0.82**, Urteil **prototype**. Für confirmed fehlen die
  Lean-Formalisierung von q_j'∘φ = q_j + q⋆c_j (Probe (1) des Autors) und die Prüfung von LN §3 durch eine zweite Person.
- **„BRL für den Zyklus inkl. CSPLIT falsch“:** nicht belegt, **research**. Die Gradschranke ≤ 6 für §20.2 ist **kill**.
  Konfidenz, dass die Lücke real ist, also kein konstant-gradiger Beweis existiert: 0.85, hergeleitet aus der expliziten
  Rekursion D_r = D_{r+1}+1 und der Übereinstimmung mit Ziel Z. 244.

## 7. Erforderliche Korrekturen am Ziel

1. Z. 10–13, 130–134, 152: §20.2 aus Ü herausnehmen oder δ := #CSPLIT-Commits auf dem Pfad (+ echte Splits) setzen.
2. Z. 21 und FINAL-PROOF-CHAIN Z. 85: „WIDERLEGT“ auf den Zyklus ohne CSPLIT bzw. ohne unbeschränkte Splits beschränken.
   Für CSPLIT gilt ν₀ + k_CSPLIT/2 ≥ (cN−6)/2.
3. Z. 117–129: Fall S_v = ∅ in retract3 ergänzen (Reparatur §3).
4. Ledger: „CSPLIT konstant-gradig in PC_F₂“ als OFFEN führen. Das ist ein Kandidat für einen Operator außerhalb von PC_F₂ mit
   Grad o(N), also genau die Klasse, die Ziel §6 als einzigen Ausweg nennt.

## Reproduce

Reine Lektüre, keine Rechnung. Dateien: `theory/consolidation/PROOF-SYSTEM-PLACEMENT-2026-12-05.md` (Z. 8–21, 85–152, 179–189,
242–247), `theory/T363-recursive-branch-contraction-2026-12-05.md` (Z. 436–473, 501, 508–514, 828–866, 962–1157),
`lean/T363_Polar.lean` Z. 131–176. Datum 2026-12-05.
