//! Rust port of theory/consolidation/DEPGRAPH-FORMAL-T000-T272-2026-12-05.gen.py (removed 2026-12-05).
//! Writes <out-prefix>.md and <out-prefix>.json byte-identically to the Python original.
//! Read-only on all sources. Usage: depgraph_gen <out-prefix>
mod data;
use data::*;
use regex::Regex;
use std::collections::{BTreeMap, BTreeSet};
use std::fs;

const B: &str = "/root/fruits/research/PNP-001/";
const C: &str = "/root/fruits/research/PNP-001/theory/consolidation/";
const KW: &str = r"(?:\*\*)?(?:LEAN_OK|LEAN_FALSE|BEREITS_FORMAL|NICHT_DECIDE|UNKLAR)";
// Python os.path.basename(__file__) of the original generator; kept for byte-identical output.
const GENERATED_BY: &str = "DEPGRAPH-FORMAL-T000-T272-2026-12-05.gen.py";

struct Node {
    id: String,
    t: i64,
    src: String,
    row: String,
    stmt: String,
    status: String,
    refs: Vec<(String, Vec<String>)>,
    axioms: String,
    assume: String,
    result: String,
    lean: Vec<String>,
    lean_not_found: Vec<String>,
}

fn strip_set<'a>(s: &'a str, set: &str) -> &'a str {
    s.trim_matches(|c| set.contains(c))
}

fn parse() -> Vec<Node> {
    let re_m = Regex::new(&format!(r"\|\s*({KW})")).unwrap();
    let re_ok = Regex::new(r"LEAN_OK|BEREITS_FORMAL|LEAN_FALSE").unwrap();
    let re_t = Regex::new(r"T(\d+)").unwrap();
    let re_ref = Regex::new(r"((?:C_T\d+[a-z]?)|formal/[\w/]+\.lean)(?:\.lean)?[:.]\s*([^;)]*)").unwrap();
    let re_ws = Regex::new(r"\s").unwrap();
    let re_teil = Regex::new(r"Teil|NICHT_DECIDE").unwrap();
    let re_ann = Regex::new(r"Annahme[^|]*?(?:\||$)").unwrap();
    let mut nodes: Vec<Node> = Vec::new();
    for fname in RES {
        let text = fs::read_to_string(format!("{C}{fname}")).expect("read LEAN-RESULT");
        for (i0, l) in text.split('\n').enumerate() {
            let i = i0 + 1;
            if !l.starts_with("| ") || l.contains("Bericht/Zeile") {
                continue;
            }
            let Some(m) = re_m.find(l) else { continue };
            let (head, rest) = (&l[..m.start()], &l[m.start() + 1..]);
            let hc: Vec<&str> = strip_set(head, "| ").splitn(2, '|').map(str::trim).collect();
            let parts: Vec<&str> = rest.trim().trim_end_matches('|').split(" | ").collect();
            let res = parts[0].trim();
            if !re_ok.is_match(res) {
                continue;
            }
            let Some(mm) = re_t.captures(hc[0]).or_else(|| re_t.captures(head)) else { continue };
            let mut refs = Vec::new();
            for fm in re_ref.captures_iter(res) {
                let names = fm[2]
                    .split(',')
                    .filter(|n| !n.trim().is_empty())
                    .map(|n| {
                        let n = strip_set(n, " `");
                        re_ws.split(n).next().unwrap().to_string()
                    })
                    .collect();
                refs.push((fm[1].to_string(), names));
            }
            let status = if res.contains("LEAN_FALSE") {
                "LEAN_FALSE"
            } else if res.contains("BEREITS_FORMAL") {
                "BEREITS_FORMAL"
            } else if re_teil.is_match(res) {
                "LEAN_OK_TEIL"
            } else {
                "LEAN_OK"
            };
            let ann: Vec<&str> = re_ann.find_iter(res).map(|x| x.as_str()).collect();
            let tail = parts.get(2..).unwrap_or(&[]).join(" | ");
            let tail = strip_set(&tail, " |");
            let assume = format!("{} {}", tail, ann.join(" "));
            nodes.push(Node {
                id: format!("N{:03}", nodes.len() + 1),
                t: mm[1].parse().unwrap(),
                src: format!("{fname}:{i}"),
                row: hc[0].to_string(),
                stmt: hc.get(1).unwrap_or(&"").to_string(),
                status: status.to_string(),
                refs,
                axioms: parts.get(1).map(|p| p.trim()).unwrap_or("").to_string(),
                assume: strip_set(&assume, " —").to_string(),
                result: res.to_string(),
                lean: vec![],
                lean_not_found: vec![],
            });
        }
    }
    nodes
}

fn decls(path: &str) -> BTreeSet<String> {
    let re = Regex::new(r"(?m)^\s*(?:theorem|lemma|def|abbrev)\s+([^\s({:]+)").unwrap();
    match fs::read_to_string(path) {
        Ok(s) => re.captures_iter(&s).map(|c| c[1].to_string()).collect(),
        Err(_) => BTreeSet::new(), // Python: os.path.exists(p) else set()
    }
}

fn verify(nodes: &mut [Node]) {
    let re_nm = Regex::new(r"^[A-Za-z][\w'.]*$").unwrap();
    for x in nodes.iter_mut() {
        let (mut ok, mut bad) = (vec![], vec![]);
        for (f, names) in &x.refs {
            let p = if f.starts_with("formal") { format!("{B}{f}") } else { format!("{B}lean/consolidation/{f}.lean") };
            let d = decls(&p);
            for nm in names {
                let nm = strip_set(nm, "`*:,.");
                if STOP.contains(&nm) || !re_nm.is_match(nm) {
                    continue;
                }
                if d.contains(nm) { &mut ok } else { &mut bad }.push(format!("{f}.{nm}"));
            }
        }
        x.lean = ok;
        x.lean_not_found = bad;
    }
}

// ---- minimal JSON writer matching Python json.dump(ensure_ascii=False, indent=1) ----
enum J {
    S(String),
    I(i64),
    Null,
    A(Vec<J>),
    O(Vec<(&'static str, J)>),
}

fn js(s: &str) -> J {
    J::S(s.to_string())
}
fn ja(v: &[String]) -> J {
    J::A(v.iter().map(|s| js(s)).collect())
}

fn esc(s: &str, out: &mut String) {
    out.push('"');
    for c in s.chars() {
        match c {
            '"' => out.push_str("\\\""),
            '\\' => out.push_str("\\\\"),
            '\n' => out.push_str("\\n"),
            '\r' => out.push_str("\\r"),
            '\t' => out.push_str("\\t"),
            '\u{8}' => out.push_str("\\b"),
            '\u{c}' => out.push_str("\\f"),
            c if (c as u32) < 0x20 => out.push_str(&format!("\\u{:04x}", c as u32)),
            c => out.push(c),
        }
    }
    out.push('"');
}

fn dump(v: &J, lvl: usize, out: &mut String) {
    let pad = |n: usize| " ".repeat(n);
    match v {
        J::S(s) => esc(s, out),
        J::I(i) => out.push_str(&i.to_string()),
        J::Null => out.push_str("null"),
        J::A(a) if a.is_empty() => out.push_str("[]"),
        J::O(o) if o.is_empty() => out.push_str("{}"),
        J::A(a) => {
            out.push('[');
            for (k, x) in a.iter().enumerate() {
                out.push_str(if k == 0 { "\n" } else { ",\n" });
                out.push_str(&pad(lvl + 1));
                dump(x, lvl + 1, out);
            }
            out.push('\n');
            out.push_str(&pad(lvl));
            out.push(']');
        }
        J::O(o) => {
            out.push('{');
            for (k, (key, x)) in o.iter().enumerate() {
                out.push_str(if k == 0 { "\n" } else { ",\n" });
                out.push_str(&pad(lvl + 1));
                esc(key, out);
                out.push_str(": ");
                dump(x, lvl + 1, out);
            }
            out.push('\n');
            out.push_str(&pad(lvl));
            out.push('}');
        }
    }
}

fn cut(s: &str, k: usize) -> String {
    let s: String = if s.chars().count() <= k { s.to_string() } else { s.chars().take(k - 1).collect::<String>() + "…" };
    s.replace('|', "\\|").replace('\n', " ")
}

struct Edge {
    typ: String,
    src: String,
    dst: String,
    evidence: String,
    cited: String,
    premise_formal: String,
    dst_nodes: String,
}

fn main() {
    let out = std::env::args().nth(1).expect("usage: depgraph_gen <out-prefix>  (writes <out-prefix>.md/.json)");
    let mut nodes = parse();
    verify(&mut nodes);

    // extra nodes: (id, T, file, status, short, note, decls)
    let extra: Vec<_> = EXTRA
        .iter()
        .map(|&(i, t, f, st, short, note)| (i, t, f, st, short, note, decls(&format!("{B}{f}")).into_iter().collect::<Vec<_>>()))
        .collect();
    struct H {
        id: &'static str,
        file: String,
        theorems: Vec<String>,
        missing: Vec<String>,
        status: String,
        stmt: &'static str,
    }
    let h: Vec<H> = T363
        .iter()
        .map(|&(i, f, th, short, line)| {
            let d = decls(&format!("{B}lean/{f}.lean"));
            let names: Vec<String> = th.split(',').map(|t| t.trim().to_string()).collect();
            let missing = names.iter().filter(|n| !n.contains('*') && !d.contains(*n)).cloned().collect();
            let status = match line {
                Some(l) if f == "T363_Polar" => format!("rc=0 laut REGISTER §4 Nachtrag + T363:{l}"),
                Some(l) => format!("rc=0 nur laut T363-Bericht Z.{l}; Register: Status unbekannt"),
                None if f == "T363_Polar" => unreachable!(),
                None => "Status unbekannt (kein rc-Beleg)".to_string(),
            };
            H { id: i, file: format!("lean/{f}.lean"), theorems: names, missing, status, stmt: short }
        })
        .collect();

    let mut edges: Vec<Edge> = Vec::new();
    for &(s, d, ev, cit, prem, dn) in E {
        edges.push(Edge {
            typ: "bericht".into(),
            src: format!("T{s}"),
            dst: format!("T{d}"),
            evidence: ev.into(),
            cited: cit.into(),
            premise_formal: prem.into(),
            dst_nodes: dn.into(),
        });
    }
    for &(s, d, ln) in LC {
        edges.push(Edge {
            typ: "lean-kommentar (kein import)".into(),
            src: s.into(),
            dst: d.into(),
            evidence: format!("lean/consolidation/{s}.lean:{ln}"),
            cited: "Dateiaufteilung/Querverweis".into(),
            premise_formal: "—".into(),
            dst_nodes: "—".into(),
        });
    }
    for &(fid, st, title, mat, cons) in FIND {
        edges.push(Edge {
            typ: format!("kombination (Befund {fid})"),
            src: fid.into(),
            dst: String::new(),
            evidence: mat.into(),
            cited: title.into(),
            premise_formal: st.into(),
            dst_nodes: cons.into(),
        });
    }
    let ts: BTreeSet<i64> = nodes.iter().map(|x| x.t).collect();
    let n_t = ts.len();
    let mut stat: BTreeMap<&str, usize> = BTreeMap::new();
    for x in &nodes {
        *stat.entry(x.status.as_str()).or_default() += 1;
    }
    let notfound: Vec<(&str, &str)> = nodes.iter().flat_map(|x| x.lean_not_found.iter().map(move |n| (x.id.as_str(), n.as_str()))).collect();

    // components over report edges with formal premise (JA/TEIL)
    let mut adj: BTreeMap<&str, BTreeSet<&str>> = BTreeMap::new();
    for e in &edges {
        if e.typ == "bericht" && (e.premise_formal == "JA" || e.premise_formal == "TEIL") {
            adj.entry(&e.src).or_default().insert(&e.dst);
            adj.entry(&e.dst).or_default().insert(&e.src);
        }
    }
    let mut seen: BTreeSet<&str> = BTreeSet::new();
    let mut comps: Vec<Vec<String>> = Vec::new();
    for &v in adj.keys() {
        if seen.contains(v) {
            continue;
        }
        let (mut st, mut comp) = (vec![v], BTreeSet::new());
        while let Some(u) = st.pop() {
            if comp.insert(u) {
                st.extend(adj[u].iter().filter(|w| !comp.contains(*w)));
            }
        }
        seen.extend(comp.iter().copied());
        let mut c: Vec<String> = comp.into_iter().map(String::from).collect();
        c.sort_by_key(|t| t[1..].parse::<i64>().unwrap());
        comps.push(c);
    }

    // ---- JSON ----
    let jnodes = J::A(
        nodes
            .iter()
            .map(|x| {
                J::O(vec![
                    ("id", js(&x.id)),
                    ("T", J::I(x.t)),
                    ("src", js(&x.src)),
                    ("row", js(&x.row)),
                    ("stmt", js(&x.stmt)),
                    ("status", js(&x.status)),
                    ("refs", J::A(x.refs.iter().map(|(f, n)| J::A(vec![js(f), ja(n)])).collect())),
                    ("axioms", js(&x.axioms)),
                    ("assume", js(&x.assume)),
                    ("result", js(&x.result)),
                    ("lean", ja(&x.lean)),
                    ("lean_not_found", ja(&x.lean_not_found)),
                ])
            })
            .collect(),
    );
    let jextra = J::A(
        extra
            .iter()
            .map(|(i, t, f, st, short, note, d)| {
                J::O(vec![
                    ("id", js(i)),
                    ("T", t.map_or(J::Null, J::I)),
                    ("file", js(f)),
                    ("status", js(st)),
                    ("stmt", js(short)),
                    ("assume", js(note)),
                    ("lean", ja(d)),
                ])
            })
            .collect(),
    );
    let jh = J::A(
        h.iter()
            .map(|x| {
                J::O(vec![
                    ("id", js(x.id)),
                    ("T", J::I(363)),
                    ("file", js(&x.file)),
                    ("theorems", ja(&x.theorems)),
                    ("missing", ja(&x.missing)),
                    ("status", js(&x.status)),
                    ("stmt", js(x.stmt)),
                ])
            })
            .collect(),
    );
    let jedges = J::A(
        edges
            .iter()
            .map(|e| {
                J::O(vec![
                    ("type", js(&e.typ)),
                    ("src", js(&e.src)),
                    ("dst", js(&e.dst)),
                    ("evidence", js(&e.evidence)),
                    ("cited", js(&e.cited)),
                    ("premise_formal", js(&e.premise_formal)),
                    ("dst_nodes", js(&e.dst_nodes)),
                ])
            })
            .collect(),
    );
    let mut sources: Vec<String> = RES.iter().map(|s| s.to_string()).collect();
    sources.push("REGISTER-T000-T272-2026-12-05.md".into());
    sources.push(T363F.into());
    let top = J::O(vec![
        ("generated_by", js(GENERATED_BY)),
        ("sources", ja(&sources)),
        ("nodes", jnodes),
        ("extra_nodes", jextra),
        ("t363_nodes", jh),
        ("edges", jedges),
        ("components", J::A(comps.iter().map(|c| ja(c)).collect())),
        ("out_of_scope_formal_imports", js(OUTIMP)),
    ]);
    let mut json = String::new();
    dump(&top, 0, &mut json);
    fs::write(format!("{out}.json"), json).expect("write json");

    // ---- Markdown ----
    let mut l: Vec<String> = Vec::new();
    let mut w = |s: &str| l.push(s.to_string());
    w("# Abhängigkeitsgraph der formal verifizierten Sätze T000–T272 (2026-12-05)\n");
    w("Erzeugt von `DEPGRAPH-FORMAL-T000-T272-2026-12-05.gen.py` (gleiches Verzeichnis); maschinenlesbar: `DEPGRAPH-FORMAL-T000-T272-2026-12-05.json`.");
    w("Nur Lesen: keine neuen Experimente, keine T-Nummern, keine Neukompilierung, Satzaussagen unverändert. Status nach Wissenschaftlicher Methode:");
    w("LEAN_OK = BEWIESEN für genau die formalisierte Fassung; LEAN_OK_TEIL = BEWIESEN nur für den genannten Teil, Rest behält Berichtsstatus;");
    w("LEAN_FALSE = Berichtsaussage WIDERLEGT (Teile BEWIESEN); BEREITS_FORMAL = rc=0 laut REGISTER §4, `#print axioms` dort nicht einzeln geprüft.\n");
    let stat_s: Vec<String> = stat.iter().map(|(k, v)| format!("{k} {v}")).collect();
    let nf_s: Vec<String> = notfound.iter().map(|(a, b)| format!("{a}:{b}")).collect();
    let nf_s = if nf_s.is_empty() { "—".to_string() } else { nf_s.join(", ") };
    let cnt = |p: &str| E.iter().filter(|e| e.4 == p).count();
    w(&format!(
        "**Zählung.** {} Knoten aus LEAN-RESULT ({} Berichte; {}), {} Lean-Namen per grep in ihrer Datei gefunden, {} nicht gefunden (Parserreste: {}); \
+ {} Knoten formal/** bzw. lean/ (T≤272) + {} T363-Knoten (nur für §5). Kanten: {} Bericht-Kanten (davon JA {}, TEIL {}, NEIN {}), \
{} Lean-Kommentar-Verweise, 0 Lean-`import`-Kanten im Bereich, {} Kombinations-Befunde.\n",
        nodes.len(),
        n_t,
        stat_s.join(", "),
        nodes.iter().map(|x| x.lean.len()).sum::<usize>(),
        notfound.len(),
        nf_s,
        extra.len(),
        h.len(),
        E.len(),
        cnt("JA"),
        cnt("TEIL"),
        cnt("NEIN"),
        LC.len(),
        FIND.len()
    ));
    w(&format!("**Kernbefund Kantenstruktur (BEWIESEN durch grep, Reproduce unten).** Keine Datei unter `lean/consolidation/`, `formal/**`, `lean/Diagonal183.lean` importiert eine andere Projektdatei; \
alle formalen Abhängigkeiten im Bereich T000–T272 sind daher Bericht-Ebene oder Duplikate. Formale `import`-Kanten gibt es nur außerhalb des Bereichs: {OUTIMP}.\n"));

    w("## 1. Knotenliste\n");
    w("### 1a. Konsolidierungsdateien `lean/consolidation/C_T*.lean` (rc=0 laut LEAN-RESULT-Kompilierlisten)\n");
    w("| ID | T | Quelle | Lean (Datei.Satz, grep-geprüft) | Aussage kurz | Status | offene Annahmen |");
    w("|---|---|---|---|---|---|---|");
    let or_dash = |s: String| if s.is_empty() { "—".to_string() } else { s };
    for x in &nodes {
        w(&format!(
            "| {} | T{} | {} | {} | {} | {} | {} |",
            x.id,
            x.t,
            x.src.replace("LEAN-RESULT-", "LR-"),
            or_dash(cut(&x.lean.join(", "), 160)),
            cut(&format!("{}: {}", x.row, x.stmt), 110),
            x.status,
            or_dash(cut(&x.assume, 150))
        ));
    }
    w("\n### 1b. `formal/**` und `lean/*.lean` mit T ≤ 272\n");
    w("| ID | T | Datei | Aussage kurz | Status | Anmerkung | #Deklarationen |");
    w("|---|---|---|---|---|---|---|");
    for (i, t, f, st, short, note, d) in &extra {
        // Python: ('T%d' % T) if T else '—'
        let ts = match t {
            Some(t) if *t != 0 => format!("T{t}"),
            _ => "—".to_string(),
        };
        w(&format!("| {i} | {ts} | {f} | {} | {st} | {} | {} |", cut(short, 120), cut(note, 120), d.len()));
    }
    w("\n### 1c. T363-Lean-Dateien (außerhalb T000–T272; nur Bezug H-21/MI-21)\n");
    w("| ID | Datei | Sätze | Inhalt | Status | im File nicht gefunden |");
    w("|---|---|---|---|---|---|");
    for x in &h {
        w(&format!(
            "| {} | {} | {} | {} | {} | {} |",
            x.id,
            x.file,
            cut(&x.theorems.join(", "), 120),
            cut(x.stmt, 90),
            x.status,
            or_dash(x.missing.join(", "))
        ));
    }

    w("\n## 2. Kantenliste\n");
    w("Typen: **bericht** = ein T-Bericht stützt sich auf Satz X eines anderen (Beleg Datei:Zeile; `*` = Dateinamen-Glob, eindeutig); Spalte „Prämisse formal“: JA = zitierte Aussage ist ein formaler Knoten, \
TEIL = nur Instanzen/Teil, NEIN = zitierter Teil nicht formal. **lean-kommentar** = Verweis zwischen C_T-Dateien in Kommentaren (Dateiaufteilung), keine Beweisabhängigkeit. \
Kombinationen stehen in §4. Ausgeschlossen nach Sichtung (82 Roh-Treffer in 70 Paaren → 36 Kanten): Nummerierungsnotizen (T107, T176:4, T179, T237:3, T243:3), Code-Wiederverwendung (T237:5, T242:5, T247:5), \
Audit-/Literaturverweise (T64, T65, T75, T189, T145, T232:16, T234), Falschtreffer auf interne Lemmanamen (T45 „Lemma T1/T2“, T122 „t1“).\n");
    w("| Typ | von | nach | Beleg | zitierte Aussage | Prämisse formal | Zielknoten |");
    w("|---|---|---|---|---|---|---|");
    for e in &edges {
        if !e.typ.starts_with("kombination") {
            w(&format!(
                "| {} | {} | {} | {} | {} | {} | {} |",
                e.typ,
                e.src,
                e.dst,
                e.evidence,
                cut(&e.cited, 90),
                e.premise_formal,
                cut(&e.dst_nodes, 120)
            ));
        }
    }

    w("\n## 3. Komponenten und Ketten\n");
    let in_comps = comps.iter().flatten().filter(|c| ts.iter().any(|t| **c == format!("T{t}"))).count();
    w(&format!(
        "Zusammenhangskomponenten über Bericht-Kanten mit Prämisse JA/TEIL (sonst isoliert: alle übrigen {} Berichte mit formalen Knoten):\n",
        n_t as i64 - in_comps as i64
    ));
    for c in &comps {
        w(&format!("- {}", c.join(", ")));
    }
    w("\nKetten (gerichtet, „stützt sich auf“; formal gedeckt = JA):");
    w("- T130 (TEOSC, F01/F02) → T160 → (T174 → T160: NEIN, 26/27-Befund L2); T130 → T162 → {T175, T176, T178} – letzter Schritt nur über Thm 162.1 (Prosa, L1).");
    w("- T174.1 (C_T174b, allgemein) → T175 (K4); T174 ≡ T232 Selektor (K5).");
    w("- T183 (Diagonal183) → T257 ← T254 §9 (C_T254.contraction_rule) → [K3] T363 §21.4 Zeile „AND-Definition“.");
    w("- T98 (Konstanten) → T106; T199 (Setting) → T200 (K6); T131 ↔ T132 (CutRank); T126/T127 → T128 → T129 (Temporal/Jump/Counting, Kanten NEIN/TEIL).");
    w("- Duplikat-Cluster (gleiche Aussage mehrfach formalisiert, ohne import): Exact-One {C_T151.f3_equiv, C_T199.exact_one_mod3, ExactOne.four_forms, T363A.one3_mod, SAC_Soundness} (K1); \
char-2-Produktverschiebung {C_T070.residual_conservation, T363R3.shift_prod, T363P.prod_polar} (K2); F₃-Selektor {C_T174.elimination_sum, C_T232.select_sum} (K5); \
w*-Lemmata {Blowup, WStar, WStarLower} (Textkopien); T363_Pack ⊂ T363_PairDrop (Textkopie).\n");

    w("## 4. Übersehene konstruktive Implikationen (nur exakte Prämissendeckung)\n");
    w("Status höchstens BEDINGT, wenn eine Brücke nur Prosa ist. Keine Aussage wurde umformuliert; „Brücke“ nennt jeden nicht formalen Schritt.\n");
    for &(fid, st, title, mat, cons) in FIND {
        w(&format!("**{fid} – {title}. Status: {st}.**"));
        w(&format!("- Deckung: {mat}"));
        w(&format!("- Folgerung/Brücke: {cons}\n"));
    }
    w("**Prosa-Prämissen, die mehrere Berichte tragen (keine Implikation, Formalisierungsziele):**");
    for &(gid, txt) in GAPS {
        w(&format!("- {gid}: {txt}"));
    }
    w("\n## 5. Bezug zu H-21 und MI-21\n");
    w(&format!("{H21_TXT}\n"));
    w(&format!("{MI21_TXT}\n"));
    w("## Restannahmen und Grenzen (explizit)\n");
    w("- Lean-Status: nicht neu kompiliert. C_T*: rc=0 laut Kompilierlisten der drei LEAN-RESULT-Dateien; formal/** und Diagonal183: REGISTER §4 (axioms nicht einzeln). T363-Dateien außer T363_Polar: rc=0 nur im T363-Bericht; T363_Nullity, T363_Repair, SAC_Soundness: Status unbekannt.");
    w("- Name-Prüfung = grep auf `theorem|lemma|def|abbrev <name>` in der genannten Datei, kein Typvergleich. Aussage-Kurztexte stammen wörtlich aus LEAN-RESULT (gekürzt).");
    w("- Bericht-Kanten: Rohsuche per Schlüsselwort-Regex (uses/by/via/nach/Satz/Lemma/Thm/… + T-Nummer) nur in Berichten der Knoten-Ts (theory/T*.md, für T100/T105–T115 /root/contracts/T*.md), dann manuell gesichtet. \
Kanten ohne solches Schlüsselwort können fehlen (z.B. reine Abschnittsverweise). T183 und weitere Berichte sind laut REGISTER §5 nur teilweise gelesen.");
    w("- K1–K6: jeweils eine Prosa-Brücke (Kodierung/Instanziierung); keine wurde in Lean ausgeführt. Falls die Brücke scheitert, entfällt nur die Kombination, nicht die Einzelsätze.");
    w("- Ledger-Hinweis: Diese Datei ist ein Konsolidierungsbefund; DO-NOT-RE-ATTACK-Einträge entstehen nicht (nichts wurde widerlegt).\n");
    w("## Reproduce\n");
    w("```\ncd /root/fruits/research/PNP-001/theory/consolidation && python3 -I DEPGRAPH-FORMAL-T000-T272-2026-12-05.gen.py");
    w("grep -h '^import' ../../lean/consolidation/*.lean ../../formal/*/*.lean ../../lean/Diagonal183.lean | grep -v Mathlib   # leer");
    w("grep -Hn '^import' ../../lean/*.lean | grep -v Mathlib   # nur T281…T297\n```");
    w("Eingaben (sha256, erste 16 Hex): LEAN-RESULT-T000-T090 26139b927d283915, -T091-T180 c51045b61a2cfd69, -T181-T272 23c0d03298ee19bd, REGISTER c14d330f4a490bea, \
T363-Bericht 7c54ddc5a3ca55b9 (1123 Zeilen; wurde während der Arbeit erweitert, §23.20). Datum 2026-12-05. Toolchain: Python 3 (stdlib), kein Lean-Lauf.");
    fs::write(format!("{out}.md"), l.join("\n") + "\n").expect("write md");
    println!("{} {} {} {} {:?} {:?}", nodes.len(), extra.len(), h.len(), edges.len(), comps, notfound);
}
