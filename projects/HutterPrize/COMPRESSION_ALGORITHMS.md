# Kompressionsalgorithmen und ihre geordnete Komposition
## Wissenschaftliche Arbeitsfassung V0.1 — 16. Dezember 2026

**Status:** Literaturstudie, mathematische Grundlagen und Forschungsfragen. Keine eigenen Benchmarkresultate und kein Nachweis eines optimalen Verfahrens. Die endgültige Rekonstruktionsanforderung des Forschungsprojekts wird hier bewusst nicht festgelegt. Die Wettbewerbsbedingungen stehen separat in TARGET_CONDITIONS.md.

## Abstract

Diese Arbeit untersucht Kompressionsverfahren nicht ausschließlich als isolierte Encoder, sondern als geordnete Operatoren auf Informationsrepräsentationen. Im Mittelpunkt stehen die Kombination heterogener Verfahren, ihre Wechselwirkungen, die Reststruktur nach einer Kompression und die Frage, ob strukturelle Repräsentationen für weitere Verarbeitung oder Rekonstruktion erhalten werden können. Die Literatur belegt Vorteile einzelner mehrstufiger Pipelines, aber keine universell optimale Reihenfolge vollständiger Kompressoren. Aus dieser Differenz wird ein experimentelles Programm abgeleitet, das Transformationen, Modelle, vollständige Codecs und Rekonstruktionsoperatoren getrennt erfasst.

## 1. Forschungsfragen

1. Welche Arten von Redundanz erfassen die vorhandenen Algorithmen?
2. Welche vollständigen Codecs können nacheinander einen zusätzlichen Nettogewinn erzielen?
3. Welche internen Transformationen lassen sich getrennt von der abschließenden Entropiekodierung kombinieren?
4. Wie verändert sich der marginale Gewinn mit der Tiefe der Kette?
5. Welche Ausschlüsse sind mathematisch beweisbar, welche lediglich empirisch motiviert?
6. Welche Eigenschaften einer komprimierten Repräsentation bleiben für Rekonstruktion, Rekombination und weitere mathematische Verarbeitung zugänglich?

## 2. Begriffe und mathematisches Modell

Sei X eine Eingabe aus einer definierten Domäne. Eine Stufe T_i erzeugt eine Repräsentation X_i=T_i(X_{i-1}) einschließlich ihrer erforderlichen Metadaten. Eine Kette a=(a_1,...,a_k) erzeugt X_k=T_{a_k}∘...∘T_{a_1}(X).

Unterscheide vier Ebenen:

- Transformation: ändert die Repräsentation; kann die Länge unverändert lassen oder vergrößern.
- Modell: beschreibt oder prognostiziert Symbole, beispielsweise über bedingte Wahrscheinlichkeiten.
- Kodierung: überführt eine Repräsentation oder modellierte Symbolfolge in einen gespeicherten Bitstrom.
- Vollständiger Codec: verbindet mehrere dieser Schritte mit einem definierten Decoder.

Eine Dekompression kann nur relativ zu einem Rekonstruktionsvertrag bewertet werden. Für einen konventionellen verlustfreien Codec gilt D(C(X))=X. Allgemeiner kann ein Forschungsziel durch einen noch zu bestimmenden beobachtbaren Operator F oder eine Gütefunktion d(X,Y) beschrieben werden. Ein möglicher mathematischer Vertrag wäre F(D(C(X)))=F(X); ein anderer wäre d(X,D(C(X)))≤ε. Dies sind formale Kategorien, keine vorweggenommene Festlegung des Projektziels.

Für jede Kette sind Nutzlastgröße L, zusätzliche Metadaten M, erforderliches Modell W und gegebenenfalls zusätzliche Decoderbeschreibung P separat auszuweisen. Eine selbstständige Repräsentation hat den Gesamtkostenansatz S=L+M+W+P, ohne doppelte Zählung identischer bereits eingeschlossener Bestandteile. Eine konkrete externe Bewertungsregel kann andere Gewichtungen verlangen.

Der marginale Gewinn einer weiteren Stufe ist G_i=S_{i-1}-S_i. G_i>0 ist eine Nettoverbesserung für das gewählte Kostenmodell. G_i≤0 schließt eine spätere Verbesserung nicht aus.

## 3. Klassifikation der Algorithmen

Die Kategorien bezeichnen Hauptmechanismen und sind nicht disjunkt; insbesondere moderne Codecs sind hybride Systeme.

| Klasse | Verfahren | Mechanismus | Ausgabe / Rolle |
|---|---|---|---|
| Lauflängen | RLE, PackBits | Ersetzung gleichartiger Symbolfolgen durch Länge und Symbol | Symbol- oder Bytestrom |
| Wörterbuch | LZ77, LZ78, LZW, LZSS, LZ4 | Referenzen auf wiederkehrende Sequenzen | Literale und Referenzen |
| Hybride Wörterbuchcodecs | DEFLATE, LZMA/LZMA2, Brotli, Zstandard | LZ-Parsing, Formatmodelle und Entropiekodierung | Vollständiger Bitstrom |
| Blocksortierung | BWT, Schindler-Transformation | Gruppierung ähnlicher Kontexte | Transformierter Strom und Index |
| Rangtransformation | MTF, QLFC | Kodierung von Rang bzw. Frequenz-/Lokalitätsinformation; QLFC verbindet dies mit Kodierung | Rangfolge bzw. kodierter Strom |
| Differenz | Delta, XOR-Differenz | Darstellung lokaler Änderungen statt absoluter Werte | Residuen und Startinformation |
| Grammatik | RePair, Sequitur, MR-RePair, RLZ-RePair | Hierarchische Regeln und Wiederholungsstrukturen | Grammatik und Startsymbolfolge |
| Wort-/Tokenrepräsentation | BPE, WRT, FOT | Tokenisierung und kompakte Symbolzuordnung | Tokenfolge und Vokabular |
| Statistische Modelle | PPM/PPMd, CTW, DMC | Kontextwahrscheinlichkeit, Baumgewichtung oder dynamische Zustände | Wahrscheinlichkeitsmodell |
| Kontextmischung | PAQ, CMIX, ZPAQ | Adaptive Kombination mehrerer Prädiktoren; ZPAQ programmierbare Modellierung | Wahrscheinlichkeiten bzw. vollständiger Codec |
| Neuronale Prädiktion | LSTM, Transformer | Gelernte oder adaptiv aktualisierte Kontextprognose | Modell und Wahrscheinlichkeiten |
| Entropiekodierung | Huffman, Arithmetic Coding, Range Coding, ANS | Kodierung nach Symbolwahrscheinlichkeit | Finaler Bitstrom |
| Algebraische Repräsentation | Faktorisierung, Quotienten, Projektionen | Beschreibung mathematischer Abhängigkeiten | Struktur, Parameter, ggf. Residuen |
| Semantische Repräsentation | SemanticZip, modellbasierte Rekonstruktion | Kompakte Beschreibung ausgewählter Bedeutungsinformationen | Rekonstruktionsbeschreibung |

### 3.1 Wörterbuch und Grammatik

LZ-Verfahren speichern wiederholte Teilfolgen als Referenzen. Bei RePair werden wiederkehrende Paare durch neue Nichtterminale ersetzt; Regeln können ihrerseits bereits eingeführte Nichtterminale enthalten. Sequitur baut eine hierarchische Grammatik inkrementell auf [1,2]. Diese Verfahren sind für strukturelle Untersuchungen interessant, weil die Grammatik eine explizite Beschreibung wiederverwendeter Sequenzen bietet. Eine kleine Grammatik bedeutet jedoch nicht automatisch eine kleine serialisierte Datei; Symbol-IDs, Regeln und Kodierung sind einzubeziehen.

### 3.2 Transformation und statistische Kodierung

BWT gruppiert ähnliche Kontexte, ist allein jedoch keine Längenkompression. MTF ersetzt Symbole durch Positionen in einer dynamisch aktualisierten Rangliste. RLE kann entstehende Läufe verkürzen. Delta ist bei korrelierten numerischen Folgen plausibel, bei bereits kodierten Strömen nicht automatisch geeignet. Die Wahl der Byte- oder Symbolrepräsentation beeinflusst nachfolgende Modelle.

### 3.3 Wahrscheinlichkeitsmodelle

Für ein Modell q und eine Symbolfolge x_1,...,x_n ist die idealisierte Codekostenfunktion

$$
L_q(X)=-\sum_{t=1}^{n}\log_2 q(x_t\mid x_{<t}).
$$

PPM modelliert variable Kontexte und Rückfälle auf kürzere Kontexte. CTW kombiniert Kontextbaumhypothesen, DMC passt ein Zustandsmodell an. Context Mixing verwendet mehrere Prädiktoren und adaptive Mischmodelle; eine Mischung kann beispielsweise im Logit-Raum erfolgen. Die tatsächlich erreichbare Länge enthält zusätzlich Rundungs-, Terminierungs-, Modell- und Formatkosten. Mehr Prädiktoren bedeuten daher nicht zwingend einen besseren Nettowert.

### 3.4 Strukturelle und semantische Verfahren

Struktur- und Semantikkompression sind nicht allein anhand der Größe eines herkömmlichen Archivs zu bewerten. Die erhaltenen Eigenschaften, der Decoder, die Kosten eventuell erforderlicher Zusatzinformation und die Rekonstruktionsgüte müssen dokumentiert werden. SemanticZip ist ein öffentliches Beispiel eines Ansatzes mit modellgestützter Rekonstruktion [8]. Aus dieser Literatur wird weder eine Gleichsetzung semantischer und verlustfreier Kompression noch eine Übertragbarkeit konkreter Ergebnisse auf unser Projekt abgeleitet.

## 4. Wissenschaftlicher Stand zur Reihenfolge

### 4.1 Geordnete Transformationen

Eine Arbeit von 2026 vergleicht BWT–MTF–RLE–Huffman mit BWT–RLE–MTF–Huffman. Die berichteten mittleren Platzersparnisse betragen 60,73 % bzw. 56,67 %, eine Differenz von 4,06 Prozentpunkten [3]. Das ist ein Befund über interne Transformationsreihenfolgen, nicht über die Hintereinanderschaltung vollständiger LZMA-, ZPAQ- oder CMIX-Archive. Die Ausgangsdaten und Methodik sind für eine eigene Reproduktion gesondert zu prüfen.

### 4.2 Vorkompression durch Wort- und Tokenkodierung

Die Arbeit Boosting Text Compression with Word-Based Statistical Encoding berichtet Verbesserungen durch eine wortbasierte Zwischenrepräsentation, die anschließend mit allgemeinen Kompressoren bearbeitet wird [4].

Kalcher, Frequency-Ordered Tokenization for Better Text Compression, arXiv v2 vom 10.10.2026, stellt einen neueren quantitativen Vergleich auf enwik8 bereit [5].

| Nachgelagerter Codec | Direkt, % der Eingabe | FOT, % der Eingabe | Gewinn, Prozentpunkte |
|---|---:|---:|---:|
| zlib-9 | 36,48 | 28,52 | 7,96 |
| bz2-9 | 29,01 | 28,07 | 0,94 |
| xz-6 | 26,38 | 24,14 | 2,24 |
| xz-9e | 24,83 | 23,46 | 1,37 |
| zstd-22 | 25,33 | 23,89 | 1,44 |
| brotli-11 | 25,74 | 23,78 | 1,96 |
| PPMd-16 | 22,83 | 22,90 | -0,07 |

Quelle: Tabelle I in [5]. Werte sind publizierte Verhältnisse, keine eigene Messung. Die Arbeit verwendet ein vortrainiertes Vokabular und eine feste Zuordnung; die vollständigen Kosten einer unabhängig decodierbaren Implementierung müssen entsprechend dem jeweiligen Bewertungsmodell erfasst werden. Die PPMd-Größendifferenz ist laut Autor im Rauschbereich; eine pauschale Unverträglichkeit folgt daraus nicht. Der Befund illustriert, dass eine Zwischenrepräsentation einem schwächeren Modell helfen kann, während ein stärkeres Modell denselben Effekt bereits erfasst.

### 4.3 LZ-Vorkompression

Dinklage untersucht approximative LZ77-Zerlegungen als Vorkompression vor einem nachgelagerten Standardcodec [6]. Die Stärke liegt in großen, stark repetitiven Eingaben. Der Autor berichtet wesentlich ungünstigere vorläufige Beobachtungen für einen Wikipedia-Dump. Das ist eine datenspezifische Einschränkung, keine generelle Widerlegung von LZ-Ketten.

### 4.4 Reststruktur nach vollständiger Kompression

On the Randomness of Compressed Data untersucht die Abweichung kurzer Bitmuster von Zufallsreferenzen für mehrere Kompressionsmethoden [7]. Das Ergebnis motiviert weitere Untersuchungen zur Kaskadierung, beweist jedoch nicht, dass die gemessene Reststruktur von einem bestimmten zweiten Codec ausgenutzt werden kann. Tests auf Gleichverteilung kurzer Muster sind weder ein Beweis von Unkomprimierbarkeit noch ein universelles Maß für die verbleibende Redundanz.

### 4.5 Synthese von Kompressionsalgorithmen

Das LC-Framework kombiniert ausgewählte Komponenten in geordneten Pipelines und unterstützt automatische Suche sowie die Erzeugung inverser Ketten [9]. Dieses Prinzip ist ein methodischer Vergleichspunkt. Ergebnisse auf numerischen Daten dürfen nicht als Benchmarks für Text oder für vollständige Archivkaskaden behandelt werden.

## 5. Anzahl der Kompressionsstufen und Ausschlüsse

### 5.1 Keine universelle optimale Tiefe

Für m verfügbare Operatoren und maximale Tiefe k gilt bei erlaubten Wiederholungen:

$$
N(m,k)=\sum_{j=1}^{k}m^j=\frac{m^{k+1}-m}{m-1},\quad m>1.
$$

Für m=30: 900 Ketten genau der Tiefe 2, 810.000 der Tiefe 4, 729.000.000 der Tiefe 6. Die Zahl bis Tiefe 6 beträgt 754.137.930. Diese Werte betreffen Operatornamen; unterschiedliche Parameter und interne Zustände vergrößern den Suchraum.

Weder die Literaturbefunde dieser Arbeitsfassung noch die Informationstheorie liefern eine allgemeine maximale sinnvolle Tiefe. Die Frage ist abhängig von Daten, Operatorfamilie, Kosten und Rekonstruktionsvertrag.

### 5.2 Zählargument — Grenze universeller verlustfreier Verkürzung

Es existieren 2^n binäre Wörter der Länge n. Die Anzahl sämtlicher kürzerer binärer Wörter ist

$$
\sum_{j=0}^{n-1}2^j=2^n-1.
$$

Eine injektive Abbildung aller n-Bit-Wörter in kürzere Wörter ist unmöglich. Dies gilt auch für eine Kette verlustfreier Operatoren, sofern alle zur Rekonstruktion notwendigen Informationen mitgezählt und keine Gratis-Nebeninformationen vorausgesetzt werden.

**Status: BEWIESEN durch Zählargument.** Daraus folgt weder eine konkrete Untergrenze für enwik9 noch, dass eine bestimmte bereits komprimierte Datei nicht weiter verkleinert werden kann. Die klassische Entropiegrenze bezieht sich auf ein definiertes Quellenmodell [10].

### 5.3 Wann darf eine Kette ausgeschlossen werden?

| Bedingung | Status / Entscheidung |
|---|---|
| Zwei Zustände sind vollständig gleich, einschließlich aller für die Fortsetzung relevanten Metadaten, Parameter, Budgets und Kosten | Bei deterministischen Fortsetzungen äquivalent; redundante Suche zulässig zu vermeiden |
| T gefolgt von seinem exakten Inversen, ohne beobachtbare Nebenwirkung | Identität auf dem betreffenden Definitionsbereich; Paar eliminierbar, sofern keine relevante Zustandsänderung |
| Nicht unterstützter Eingabe- oder Ausgabetyp | Unzulässig für diese Verkettung, sofern kein definierter Adapter existiert |
| Nächster Codec vergrößert den aktuellen Strom | Allein kein Ausschlussgrund |
| Entropiekodierung gefolgt von einem anderen vollständigen Codec | Empirisch prüfen; keine universelle Unmöglichkeit |
| Kein Gewinn auf mehreren Stichproben | Kandidat für empirische Prioritätsreduktion, keine mathematische Eliminierung |
| Bewiesene untere Kostenschranke aller möglichen Fortsetzungen überschreitet die beste bekannte Lösung | Exaktes Branch-and-Bound-Pruning zulässig |

Bei Zustandsdeduplizierung reicht ein Hash allein nicht als formaler Gleichheitsbeweis. Für eine exakte Implementierung muss eine mögliche Kollision ausgeschlossen oder der Zustand zusätzlich verglichen werden.

## 6. Geplante Vergleichsmatrix vollständiger Codecs

Die folgenden Paare sind **Messaufträge**, keine Literaturresultate oder vorab empfohlene Gewinnerketten. Jede Richtung wird getrennt erfasst.

| Erste Stufe | LZMA | ZPAQ | BSC | PPMd8 | CMIX | Zstd | Brotli |
|---|---|---|---|---|---|---|---|
| LZMA | offen | offen | offen | offen | offen | offen | offen |
| ZPAQ | offen | offen | offen | offen | offen | offen | offen |
| BSC | offen | offen | offen | offen | offen | offen | offen |
| PPMd8 | offen | offen | offen | offen | offen | offen | offen |
| CMIX | offen | offen | offen | offen | offen | offen | offen |
| Zstd | offen | offen | offen | offen | offen | offen | offen |
| Brotli | offen | offen | offen | offen | offen | offen | offen |

Für diese sieben Codecs sind 7 Einzeltests und 49 geordnete Zweierketten vorgesehen. Die Zweiermatrix enthält auch die sieben Selbstkompositionen. Die Reihenfolge A→B wird sowohl mit A allein als auch B allein verglichen:

$$
G_{A,B}=\min(S_A,S_B)-S_{A\to B}.
$$

Nur G_{A,B}>0 bedeutet, dass die Kombination beide Einzelverfahren im betrachteten Kostenmodell schlägt. Für die spätere Auswahl von Mehrfachketten sollen vollständige Codecs und interne Transformationen zunächst in getrennten Experimenten untersucht werden.

## 7. Implementierungsstand und Messprotokoll

Der aktuelle Rust-Integrationsstand befindet sich unter chain-lab/. Die Git-Abhängigkeiten sind festgeschrieben. Eingebunden sind Adapter für compcol und die Rust-Codecs aus compression-zoo, einschließlich des Branches cmix-rs-orchestrator. Es handelt sich nicht um eine vollständige physische Kopie der externen Quellen. RePair, MR-RePair, RLZ-RePair, CTW und weitere Quellen müssen noch eigenständig integriert bzw. qualifiziert werden.

Für jeden Versuch erfassen:

- Eingabe-ID, Größe, Hash und Datenklasse.
- Geordnete Algorithmen, Parameter und Quellrevisionen.
- Größe jeder Zwischenrepräsentation, Nutzlast und Metadaten.
- Modell-/Decoderkosten gesondert, mit dokumentierter Zählkonvention.
- Laufzeit und Speicherverbrauch jeder Stufe.
- Rekonstruktionsresultat nach dem definierten Vertrag. Bei Tests vorhandener reversibler Codecs wird deren tatsächliche Inverse geprüft; das legt das übergeordnete Forschungsziel nicht fest.
- Fehler, nicht unterstützte Kombinationen, abgebrochene Läufe und negative Resultate.
- Vergleich mit Einzelverfahren auf identischen Eingaben.

Datenklassen sollen normale Textdaten, XML, hochrepetitive Sequenzen und bereits kodierte Streams umfassen. Für synthetische Fälle können bekannte Wiederholungs- und Abhängigkeitsstrukturen gezielt variiert werden. Die Datensatzauswahl bleibt erweiterbar. Kein Extrapolieren kleiner Messungen als Nachweis eines Wettbewerbsrekords.

## 8. Offene Forschungsfragen und Status

- OPEN: Empirische Matrix vollständiger Codecs, inklusive mehrfacher Anwendung desselben Codecs.
- OPEN: Optimale oder lokal optimale Tiefe für einzelne Datenklassen.
- OPEN: Prädiktive Merkmale für eine erfolgreiche Folgekompression.
- OPEN: Formale Äquivalenz- und Dominanzregeln über unterschiedliche Repräsentationstypen.
- OPEN: Vergleich von vollständig kodierten Zwischenarchiven und zugänglichen mathematischen Zwischenrepräsentationen.
- OPEN: Definition des übergeordneten Rekonstruktionsvertrags durch die Projektleitung.

Die Arbeit ist bewusst eine Grundlage für weitere Forschung. Keine universelle Ausschlussliste, kein behaupteter Durchbruch, keine eigenen Messwerte. Proprietäre Forschungsergebnisse werden nicht in diese öffentliche Literaturstudie übernommen.

## Literatur und öffentliche Referenzimplementierungen

[1] Nevill-Manning, C. G.; Witten, I. H. (1997): Identifying Hierarchical Structure in Sequences: A Linear-Time Algorithm. JAIR 7, 67–82. https://doi.org/10.1613/jair.374

[2] Larsson, N. J.; Moffat, A. (1999): Offline Dictionary-Based Compression. Data Compression Conference. https://avadeaux.net/larsson.dogma.net/dcc99.pdf

[3] Evaluating the Effect of Transformation Order on Lossless Text Compression Using BWT–MTF–RLE–Huffman Pipelines (2026). Jurnal SISFOKOM. https://doi.org/10.32736/sisfokom.v15i4.2913

[4] Boosting Text Compression with Word-Based Statistical Encoding (2012). The Computer Journal 55(1), 111 ff. https://academic.oup.com/comjnl/article-abstract/55/1/111/511683

[5] Kalcher, M. (2026): Frequency-Ordered Tokenization for Better Text Compression. arXiv:2602.22958v2, 10 October 2026. Preprint. https://arxiv.org/abs/2602.22958 ; implementation: https://github.com/avocardio/fot

[6] Dinklage (2026): Efficient Large-Scale Text Precompression via Approximate LZ77 Parsings. SEA 2026, LIPIcs 371, article 16. https://doi.org/10.4230/LIPIcs.SEA.2026.16

[7] On the Randomness of Compressed Data (2020). Information 11(4), 196. https://doi.org/10.3390/info11040196

[8] Trukhina, N.; Vashkelis, V. (2026): SemanticZip: A Pilot Framework for Lossy Text Compression with LLMs as Semantic Decompressors. Preprint. https://arxiv.org/abs/2605.24541

[9] Burtscher et al.: LC project and framework. https://userweb.cs.txstate.edu/~burtscher/LC/ ; https://github.com/burtscher/LC-framework

[10] Shannon, C. E. (1948): A Mathematical Theory of Communication. Bell System Technical Journal 27. https://doi.org/10.1002/j.1538-7305.1948.tb01338.x

[11] compression-zoo, selected source revision dcd6a9f2e30b225cb6fb7afb9c137f5a413576af. https://github.com/AlexMelanFromRingo/compression-zoo/tree/dcd6a9f2e30b225cb6fb7afb9c137f5a413576af

[12] compcol, selected source revision 4c6d887b1b59bfa33ed1f5c4ccddad6094cddbee. https://github.com/KarpelesLab/compcol/tree/4c6d887b1b59bfa33ed1f5c4ccddad6094cddbee

Literaturstand: 16.12.2026. Die Arbeit ist keine systematische Vollerhebung; weitere Primärquellen und Replikationen sind vorgesehen.
