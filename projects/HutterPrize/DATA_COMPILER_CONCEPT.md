# Mathematischer Datencompiler – finale Kompressionsstufe

**Konzept V0.1 | 16.12.2026 | Status: Forschungsentwurf**

## 1. Ziel

Eine stark verdichtete binäre Datenrepräsentation erzeugen, die sich mit kleinen, einfachen numerischen Operationen verarbeiten und rekonstruieren lässt. Der Ansatz verbindet klassische speichersparende Techniken (Bitfelder, Halbbytes, Tabellen, relative Adressen) mit hierarchischen Symbol-Maps, komprimierten Bitmaps und mathematischen Strukturmodellen.

Das experimentelle Größenziel beträgt 50.000.000 Bytes für einen Ausgangsbestand von 1.000.000.000 Bytes (95 % Reduktion; 0,4 Bit pro ursprünglichem Byte). Das ist kein gemessenes Ergebnis. Der übergeordnete Rekonstruktionsvertrag bleibt durch die Projektleitung zu bestimmen; die offiziellen Wettbewerbsbedingungen sind davon getrennt.

## 2. Position innerhalb der Kompressionsarchitektur

Die finale Stufe erhält strukturierte Zwischenrepräsentationen, nicht notwendigerweise einen bereits vollständig entropiekodierten Archivstrom.

1. Analyse der Daten und ihrer Reststruktur (Compression Fingerprint).
2. Gewinnung von Symbolen, wiederkehrenden Folgen, Grammatikregeln und algebraischen Beziehungen.
3. Globale Zuordnung kompakter numerischer IDs.
4. Absenkung in eine kompakte binäre Repräsentation (Lowering).
5. Auswahl der kleinsten qualifizierten Kodierung je Datenstrom, gegebenenfalls einschließlich abschließender Entropiekodierung.

Eine Anwendung auf bereits kodierte Archive ist als Kontrollversuch möglich. Eine erneute Bitaufteilung garantiert dort keine Reduktion. Die finale Stufe konkurriert mit der klassischen Entropiekodierung oder ergänzt sie dort, wo noch zugängliche Struktur existiert.

## 3. Compilerähnliche Zwischenrepräsentation

Die logische IR besteht aus folgenden getrennten Komponenten:

| Komponente | Inhalt | Kandidat für physische Repräsentation |
|---|---|---|
| Symbol-Map | Zeichen, Wortbestandteile, Wörter | Frequenzrang, kompakte IDs |
| Struktur-Map | Wiederkehrende Folgen und Regeln | DAG mit numerischen Referenzen |
| Typstrom | Art eines Symbols oder einer Operation | Bitfeld, Nibble oder Präfixcode |
| Operanden | IDs, Abstände, Parameter | Bitpacking, Delta, variable Breite |
| Positionsstrom | Auftreten von Symbolen und Ausnahmen | Adaptive Bitmap, Rang-/Selektstruktur |
| Residuen | Nicht durch Strukturmodelle erklärte Daten | Separate statistische Kodierung |

Die IR ist zunächst eine logische Schnittstelle, kein bereits verbindliches Binärformat. Gemeinsame Definitionen werden nur einmal gespeichert, sofern die Ersparnis die Kosten ihrer Referenzen übersteigt. Strukturregeln können andere Regeln referenzieren; azyklische Abhängigkeiten erleichtern begrenzte, deterministische Verarbeitung.

## 4. Numerische Maps und Halbbytes

Für ein Alphabet mit d Symbolen genügen bei fester Breite ceil(log2(d)) Bits je ID. Ein Halbbyte kann 16 Werte unterscheiden, aber nicht alle 26 lateinischen Kleinbuchstaben ohne zusätzliche Information.

Zwei vorhandene experimentelle Varianten:

- 15 häufige Symbole mit 4 Bit; der 16. Code kennzeichnet ein nachfolgendes 8-Bit-Literal. Bei Abdeckung p beträgt der ungerahmte Erwartungswert 12-8p Bit pro Eingabebyte.
- 16 häufige Symbole mit 4 Bit und eine separate Ausnahmen-Bitmap. Bei dichter Bitmap beträgt der ungerahmte Erwartungswert 9-4p Bit pro Eingabebyte.

Bei einer komprimierten Ausnahmen-Bitmap mit b Bit je Position lautet die zweite Kostenfunktion b+8-4p. Hinzu kommen Map-, Format- und Modellkosten. Diese Rechnungen zeigen, wann eine Halbbyte-Repräsentation gegenüber Rohbytes gewinnt, nicht wann sie einen starken Kompressor schlägt.

Auf Wort- und Phrasenebene zählt die Anzahl der dargestellten ursprünglichen Bytes pro ID. Für eine Phrase der Länge l mit f Verwendungen, Definitionskosten D und Referenzkosten r pro Vorkommen ergibt sich unter einem vereinfachten unabhängigen Kostenmodell der Nettogewinn f*(8l-r)-D Bit. Überlappungen, Typinformationen und Auswirkungen auf nachgelagerte Modelle müssen zusätzlich berücksichtigt werden.

## 5. Bitmaps als zentrale Repräsentation

Für ID-Folge s und Bitposition k gilt B_k(i)=(s_i >> k)&1. Rekonstruktion: s_i=sum_k 2^k B_k(i). Dichte Bitplanes reduzieren die Bitanzahl allein nicht; ihre Vorteile entstehen durch alternative Kodierung und zugängliche Struktur.

Für jede Bitmap kommen in Betracht:

- Konstante 0 oder 1.
- Gepackte Bits.
- Sparse Positionsliste mit Differenzen.
- Lauflängen.
- Geteilte, identische Teilsegmente.
- Periodische oder parametrische Beschreibung mit Residuen.
- Hierarchische Alphabetpartition, etwa Wavelet Tree oder Wavelet Matrix.

Die ersten vier Modi existieren bereits im Modul symbol_bitmap. Weitere Modi sind Forschungsaufgaben, keine fertigen Implementierungen. Roaring Bitmaps und Wavelet Matrix dienen als etablierte Vergleichsverfahren. Bitplanes können wesentlich größer sein als eine alternative Symbolkodierung; keine Darstellung wird allein wegen ihres Typs bevorzugt.

## 6. Mathematische Verdichtung

Untersucht werden generische, öffentlich bekannte Prinzipien; keine vertraulichen PNP-Formeln oder RustedDuck-Quellen werden hier offengelegt.

Für eine Bitmap B kann eine parametrische Darstellung (theta,R) mit Prädiktion F(theta) und XOR-Residuum R=B XOR F(theta) betrachtet werden. Für die reversible experimentelle Variante gilt B=F(theta) XOR R. Der Kostenvergleich lautet

C_model = C(theta)+C(R)+C(type)+C(metadata).

Ein Modell ersetzt eine Ausgangsdarstellung nur, wenn der tatsächliche Gesamtkostenvergleich es rechtfertigt. Bei einem anderen Rekonstruktionsvertrag ist die erlaubte Restinformation gesondert zu definieren.

Weitere Untersuchungen: gemeinsame Teilgraphen, exakte Zustandsäquivalenz, niedrigrangige Darstellungen, Segmentfaktorisierung und rekursive Wiederverwendung. Gleichheit muss im jeweiligen Definitionsbereich nachgewiesen werden; ein Hash oder eine ähnliche statistische Signatur reicht nicht. Modellreduktion allein belegt keine Reduktion des Archivs.

## 7. Lowering und Kostenoptimierung

Für einen Datenstrom x und mögliche Darstellungen E_j gilt

j* = argmin_j [C(E_j(x))+C(decoder_j)+C(metadata_j)].

Gemeinsam verwendete Decoder und Maps werden im Gesamtbudget nur einmal gezählt. Für mehrere Ströme sind die Kosten gekoppelter Definitionen sowie Wechselwirkungen der Kodierungen zu berücksichtigen; eine lokale Auswahl ist deshalb nicht notwendigerweise global optimal.

Ein erster Prototyp enumeriert bekannte Darstellungen und misst deren tatsächliche serialisierte Größe. Der Compression Fingerprint priorisiert Kandidaten. Negative Ergebnisse werden gespeichert. Mathematisch äquivalente Zustände dürfen nur unter gleichen Fortsetzungsbedingungen dedupliziert werden. Größere Zwischenrepräsentationen bleiben für nachgelagerte Kombinationen grundsätzlich zulässig.

## 8. Verarbeitung durch eine kompakte Rekonstruktionsmaschine

Das Layout soll sich für eine kleine native Decoderimplementierung eignen:

- Dichte Integer-Arrays statt Zeigerstrukturen.
- Offsetbasierte Referenzen und gemeinsam genutzte Tabellen.
- Getrennte Typ- und Operandenströme.
- Sequentielle Speicherzugriffe und einfache Bitoperationen.
- Explizite Längen und begrenzte Expansionsregeln.

Zunächst wird eine Rust-Referenzimplementierung qualifiziert. Assembler ist weder Voraussetzung noch aktueller Implementierungsauftrag. Ein späterer Self-Extractor wäre lediglich eine physische Ausführungsform der qualifizierten Repräsentation; er ist kein eigener Nachweis von Kompressionsgewinn.

Gesamtgröße: binäre Nutzlast + Maps + Modellparameter + Formatmetadaten + benötigte Decoderbeschreibung. Werden externe Voraussetzungen zugelassen, sind diese separat zu erfassen. Keine Gratis-Nebeninformation im selbstständigen Größenvergleich.

## 9. Versuchsplan

Auf identischen Eingaben werden verglichen:

A. Originale Codecs (CMIX, PPMd8, ZPAQ, BSC).
B. Vorhandene Nibble- und Bitmap-Repräsentationen, jeweils ohne und mit nachgelagertem Codec.
C. Globale Wort-/Phrasen-Maps mit typisierten Operanden.
D. Mathematisch verdichtete Bitmaps und gemeinsam genutzte Strukturdefinitionen.
E. Zusammengesetzter Compiler mit Auswahl pro Datenstrom.

Erfassen: Nutzlast, jede Map, Modell- und Formatkosten, Decodergröße, Laufzeit, Speicherbedarf und Rekonstruktionsgüte nach dem jeweils definierten Vertrag. Die vorhandenen reversiblen Komponenten werden über ihre Inversen qualifiziert, ohne die Zielsetzung des gesamten Projekts festzulegen. Für Modellwahl werden Entwicklungs- und unabhängige Prüfdaten getrennt. Kleine Wikipedia-Teilmengen können Methoden aussortieren, belegen aber keinen enwik9-Rekord.

## 10. Implementierungsstand und nächste Schritte

| Modul | Status |
|---|---|
| Compression Fingerprint | Implementiert, nicht kompiliert oder gemessen |
| Rekursive blocklokale Grammatik | Implementiert, nicht kompiliert oder gemessen |
| CMIX-Residual- und Kontextmodelle | Implementiert, nicht kompiliert oder gemessen |
| Globale Byte-Map, Nibbles, adaptive Bitmaps | Implementiert, nicht kompiliert oder gemessen |
| Globale Mehrbyte-Symbol-/Phrasen-Map | Offen |
| Mathematische Bitmap-Faktorisierung | Offen |
| Einheitliche IR und kostenbasierter Lowering-Compiler | Offen |
| Native Self-Extractor-Qualifikation | Offen |

Die nächsten Schritte sind die lokale Qualifikation der vorhandenen Rust-Module, Integration etablierter Referenzverfahren, globale Mehrbyte-Maps und mathematische Bitmap-Kodierung mit einem gemeinsamen Kostenvergleich. Kein CI-Auftrag, keine GPU-Anforderung, keine private Quellcodeübernahme.

## 11. Referenzen

- [COMPRESSION_ALGORITHMS.md](COMPRESSION_ALGORITHMS.md): Literatur und Algorithmusklassen.
- [COMPRESSION_FINGERPRINT.md](COMPRESSION_FINGERPRINT.md): Auswahlheuristik.
- [SYMBOL_BITMAP.md](SYMBOL_BITMAP.md): vorhandene numerische Repräsentationen.
- [RECURSIVE_GRAMMAR.md](RECURSIVE_GRAMMAR.md): vorhandener Grammatikversuch.
- [CMIX_CONTEXT_QUOTIENT.md](CMIX_CONTEXT_QUOTIENT.md): internes Prädiktorexperiment.
- J. Pike (1981), Text compression using a 4 bit coding scheme: https://doi.org/10.1093/comjnl/24.4.324
- Roaring Bitmap Projekt: https://roaringbitmap.org/
- Wavelet Matrix und Wavelet Tree sind als Referenzstrukturen zu qualifizieren.

**Abgrenzung:** Dieses Konzept ist eine prüfbare Architekturhypothese. Eine allgemeine optimale Reihenfolge, die Erreichbarkeit von 95 % für enwik9 und ein zusätzlicher Gewinn gegenüber den besten bestehenden Codecs sind nicht nachgewiesen.
