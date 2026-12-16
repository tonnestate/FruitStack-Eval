# PNP/BTC — Algebraischer Zertifikattransport

Stand: 2026-12-14. Bereich: synthetische boolesche Gleichungssysteme. Dieses Dokument trennt Beweise, begrenzte Kontrollen und offene Implementierungsarbeiten.

## Ergebnis

Ein vorhandenes, lokal prüfbares algebraisches Zertifikat lässt sich durch andere lokal prüfbare Zertifikate ersetzen und anschließend mit weiteren Beweisen kombinieren. Die Größe des Transport-Beweises bleibt polynomial, wenn die Darstellung gemeinsame Teilausdrücke und die lokalen Prüfschritte bewahrt. Dies ist ein eingeschränkter Transport- und Kompositionssatz, kein Beweis, dass beliebige existierende Beweissysteme einander polynomial simulieren oder dass Zertifikate effizient gefunden werden.

Die bisherige PNP-Grundlage ist §5.5 des [Manuskripts](../../manuscript/PNP-001_FINAL_COMPLETE-2026-12-08.md): §5.5a Nullstellensatz, §5.5d affiner Eliminationslift, §5.5f Syndrom-Rekombination und Absorption, §5.5g polare Rückabbildung, §5.5h Selektorprojektion und §5.5k–n rekursiver Transport. Der vorhandene [Rust-Kern](../certtransport/src/main.rs) implementiert und prüft einen konkreten Lift durch affine Elimination und Macaulay-Suche; er ist kein allgemeiner Verifier für Resolution, LP oder beliebige Schaltkreise. Die vorliegende Kontrolle verwendet dessen boolesche Polynom-Arithmetik direkt.

## Satz: Transport mit expliziter Beweisableitung

Sei R ein kommutativer Ring, q₁,…,qₘ die Eingangspolynome. Für Hilfspolynome rᵢ und ein Ziel f seien Ableitungen der Identitäten

    rᵢ = Σⱼ Mᵢⱼ qⱼ,      f = Σᵢ aᵢ rᵢ

gegeben. Dann gilt mit pⱼ = Σᵢ aᵢ Mᵢⱼ die transportierte Identität f = Σⱼ pⱼqⱼ. Der Beweis ist Einsetzen und Distributivität. Das Ergebnis gilt insbesondere im booleschen Funktionenring; es gilt auch ohne die Annahme der Erfüllbarkeit. Eine identische Ableitung folgt bei wiederholtem Transport induktiv, solange die jeweils verwendete Ausgangsaussage und die Herkunft ihrer Generatoren übereinstimmen.

**Kostenaussage unter expliziten Annahmen.** Seien alle Ausdrücke Schaltkreis-DAGs, und jede angegebene Gleichheit werde durch einen expliziten, deterministisch in ihrer Länge überprüfbaren Ableitungs-Trace bezeugt, dessen Regeln Einsetzen, Addition, Multiplikation, Ringaxiome und boolesche Idempotenz enthalten. Sind E die nichtleeren Mᵢⱼ, dann kosten die neuen Produkt- und Summenknoten O(E+m+s); die Ableitung durch jeweiliges Einsetzen und Distributivität hat bei gemeinsam genutzten Knoten und lokal nachprüfbaren n-stelligen Summenschritten polynomiellen Umfang in den Eingabe-Traces, DAG-Größen und E. Die Verifikation kostet polynomiell in der tatsächlichen Größe dieses ausgegebenen Traces; Suche und Prüfung der Eingabezertifikate sowie die Größe des gesamten Traces sind einzurechnen. Bei mehreren Stufen wird die gesamte DAG geteilt und jede Transportkante genau einmal in Rechnung gestellt. Eine durchgeführte Prüfung eines solchen allgemeinen DAG-Verifiers wird hier **nicht** behauptet.

Wird stattdessen jeder pⱼ als explizite algebraische Normalform ausgeschrieben, kann die Zahl der Monome auf bis zu 2ⁿ anwachsen; pro Multiplikation entstehen vor Zusammenfassung bis zu |A|·|B| Monompaare. Für die verwendete sortierbasierte Implementierung kostet deren Normalisierung O(P log P) Zeit und O(P) Zwischenplatz bei P erzeugten Paaren. Die DAG-Schranke ist deshalb keine Schranke für expandierte ANF-Ausgaben.

**Wichtig:** Eine Schaltkreisgleichheit als unbegründete Behauptung ist kein deterministisch in der Schaltkreisgröße prüfbarer Trace. Die Frage, ob ein boolescher Schaltkreis auf allen booleschen Eingaben null ist, ist coNP-vollständig: Komplement ist das Vorliegen einer erfüllenden Belegung. Das ist von formaler Polynomidentität über einem Körper zu unterscheiden. Der [Ideal Proof System-Ansatz](https://www.cs.toronto.edu/~toni/Papers/jacm-gp.pdf) behandelt Schaltkreiszertifikate und deren Zusammenhang mit Identitätstests; daraus folgt keine deterministische effiziente Prüfung beliebiger boolescher Funktionsidentitäten. Auch die universellen Teleskop-Multiplikatoren lösen den Identitätsnachweis nicht.

## Konkreter Anschluss verschiedener Beweisarten

Die Resolution zweier Klauseln (C ∨ x) und (D ∨ ¬x) transportiert sich in den Algebraansatz: Für die Verletzungsindikatoren c,d gilt q₁=(1+x)c, q₂=xd und q_res=cd. Die lokale Identität

    cd = d q₁ + c q₂

verwendet im Körper F₂ die Gleichung (1+x)+x=1. Sie ist eine konkrete einseitige Übersetzung eines Resolutionsschritts, keine Aussage über beliebige umgekehrte Übersetzungen. In Kombination mit vorhandenen algebraischen Spuren können die Multiplikatoren anschließend nach dem Satz ersetzt und Ergebnisse per Gauß-Addition kombiniert werden.

| Quelle | Inhalt und kontrollierbare Übersetzung | Nicht gezeigt |
|---|---|---|
| Gauß | Zeilenkombinationen affine Eingangsgleichungen; Bitoperationen als Trace | Allgemeine nichtlineare Konsequenzen |
| Polynomialkalkül | Addieren/Multiplizieren mit ausgewiesener Herkunft; lokale Ableitung | Effiziente Suche bzw. kurze ANF bei allen Systemen |
| Resolution | obige lokale Klauselidentität, sofern Kodierung und Clause-Schritte mitgeliefert werden | Umkehrung und allgemeiner Aufwand eines fremden Resolutionsbeweises |
| Polarisation / Rang | Transport nur mit verifizierter Identität und korrekten Nebenbedingungen | Rangwert allein beweist keine gewünschte affine Konsequenz |
| Matroidparität / T369 | Rang- oder Optimalitätszeugnis der tatsächlich verwendeten Instanz | Automatischer Algebra-Übersetzer; Minimierung folgt nicht aus Maximierung |
| Elimination / Reverse Lift | PNP §5.5d und rekursiver Lift mit ausgewiesenen Pivotidentitäten | Beibehaltung aller Lösungen oder der exakten affinen Hülle durch einen einzelnen Zeugen |
| LP | rationale Farkas-Zertifikate nur mit exakter Prüfung von Ungleichungen und Kodierung | Direkte Reduktion der rationalen Ungleichungen modulo 2 |
| Möbius / Absorption / Spektral / Tensor | transportierbar, wenn ein prüfbarer exakter Identitäts- bzw. Kontraktionsnachweis mit expliziter Domäne vorliegt | Gleichheit numerischer Fingerabdrücke oder approximative Kontraktion als algebraischer Beweis |

Die Aussagen über diese Systeme sind Eingrenzungen, keine vollständigen Implementierungs- oder Komplexitätsvergleiche. §5.5 wurde anhand des Manuskripts untersucht; eine lückenlose Inventur aller PNP-/BSD-Artefakte ist nicht abgeschlossen.

## Endliche Kontrolle

Es wurden die gekoppelten Faktoren q=(xy,(1+x)z,(1+y)z,xw,(1+x)w) verwendet. Die ausgewiesene Rechnung ist

    yz = y q₂ + z q₁;     z = yz + q₃;     w = q₄ + q₅.

Resolution liefert den ersten Zwischenschritt, Addition die beiden affinen Konsequenzen; zusammen folgt z+w=0. Die transportierten Multiplikatoren für z+w sind (z,y,1,1,1). Jedes q ist ein Produkt affiner Faktoren. Die einzigen Lösungen sind 0000, x=1 und y=1: Sie bezeugen gemeinsam mit z=w=0 die affine Hülle exakt, Codimension 2.

[experiment.rs](experiment.rs) verwendet die vorhandenen PNP-Normalformenoperationen, prüft die expandierte Identität und eine manipulierte Negativkontrolle und vergleicht alle 16 Belegungen für sämtliche 24 Variablenpermutationen. Ergebnis: 24 bestandene Permutationen, 3 Lösungen je Instanz, 5 Monome in den ausgegebenen Multiplikatoren. Das sind 24 Umbenennungen **einer** Instanz und keine unabhängigen Fälle. Die kompilierte Kontrolle benötigte laut `/usr/bin/time -v` weniger als 0,01 s und 2028 KiB maximalen RSS auf diesem Lauf; Start- und Messauflösung dominieren. Die Suche nach den Identitäten wurde nicht automatisiert. Dies ist ein algebraischer Konsistenztest, kein Benchmark gegen konkurrierende vollständige Algorithmen und kein Nachweis einer Beschleunigung.

Reproduktion:

```sh
cd /root
/root/.cargo/bin/rustc -O fruits/research/PNP-001/checks/unified-transport/experiment.rs -o /tmp/pnp-unified-transport
/usr/bin/time -v /tmp/pnp-unified-transport
PATH=/opt/lean/lean-4.35.0-linux/bin:$PATH lake env lean /root/fruits/research/PNP-001/checks/unified-transport/Transport.lean
```

Der letzte Befehl muss im Verzeichnis `/opt/lean-mathlib` ausgeführt werden. Der Lean-Quelltext enthält die Zweigeneratoren-Instanz des Transportsatzes und die lokale Resolutionsidentität. Der Status des tatsächlichen Lean-Laufs wird unten ausdrücklich angegeben.

## Offene Aufgaben und Grenzen

Ein erfolgreicher Suchprozess müsste zusätzlich automatisch Kandidaten erzeugen, die jeweilige lokale Ableitung prüfen und die Zeugen- und Konsequenzräume bis zur Dimensionengleichheit vervollständigen. Es fehlt ein implementierter gemeinsamer Trace-Verifier, eine automatische Übersetzung existierender PNP-Zertifikate und ein fairer End-to-End-Vergleich von vollständigen Einzelsystemen und Kombinationen auf mehreren unabhängig erzeugten wachsenden Instanzen. Insbesondere wäre es irreführend, aus der Kombination zweier ausgewählter Schritte einen Vorteil gegenüber vollständiger Resolution oder vollständigem Polynomialkalkül abzuleiten. Ein algorithmischer Vorteil und eine allgemeine effiziente Nullzertifizierung sind nicht belegt.

Lean-Prüfung: Die ursprüngliche Fassung wurde mit Lean 4.35.0/Mathlib erfolgreich und ohne `sorry` geprüft; die Warnung zu einer unbenutzten Voraussetzung wurde anschließend im Quelltext entfernt. Die Prüfung umfasst die lokale Zweigeneratoren-Identität, nicht die allgemeine Komplexitätsschranke oder die Rust-Implementierung.
