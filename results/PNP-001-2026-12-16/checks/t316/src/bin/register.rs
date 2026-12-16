// PNP-RECON-001 Research Register extractor (owner audit directive 2026-12-04).
// Builds the ordered inventory BACKBONE deterministically from local sources, keeping 600+ proofbook
// entries out of the PI's context. The reconstruction-analysis fields (input/output/forward/inverse/
// required-cert-knowledge/complexity/verified-assumptions-open/dependencies) are emitted EMPTY as a
// fixed schema, to be filled by the delegated FruitStack audit contracts and consolidated by the PI.
//
// Usage: register <proofbook.jsonl> <pnp_root> <out_dir>
// Emits: <out_dir>/register.jsonl (one row per result/artifact) and prints a grouped summary.

use serde_json::{json, Value};
use std::fs;
use std::io::{BufRead, BufWriter, Write};

fn head(s: &str, n: usize) -> String {
    let t = s.split_whitespace().collect::<Vec<_>>().join(" ");
    if t.chars().count() > n { t.chars().take(n).collect::<String>() + "…" } else { t }
}

// the fixed per-result analysis schema (empty placeholders for the delegated audit)
fn schema() -> Value {
    json!({
        "required_input": null, "generated_output": null, "dependencies": [],
        "forward_computation": null, "inverse_computation": null,
        "requires_original_certificate": null, "proven_complexity": null,
        "status": null, "assumptions": [], "open_obligations": [],
        "reversible_key_derivation_vs_unknown_secret": null
    })
}

fn first_heading(path: &str) -> String {
    if let Ok(txt) = fs::read_to_string(path) {
        for line in txt.lines() {
            let l = line.trim();
            if !l.is_empty() { return head(l.trim_start_matches(['#', '-', '/', '*', ' ']), 160); }
        }
    }
    String::new()
}

fn list_dir(root: &str, sub: &str, exts: &[&str], src: &str, out: &mut BufWriter<fs::File>, n: &mut usize) {
    let dir = format!("{root}/{sub}");
    let Ok(rd) = fs::read_dir(&dir) else { return };
    let mut names: Vec<String> = rd.filter_map(|e| e.ok().map(|e| e.file_name().to_string_lossy().into_owned()))
        .filter(|f| exts.iter().any(|e| f.ends_with(e))).collect();
    names.sort();
    for f in names {
        let p = format!("{dir}/{f}");
        let row = json!({"src": src, "id": f, "source_file": format!("{sub}/{f}"),
                         "title": first_heading(&p), "analysis": schema()});
        writeln!(out, "{}", row).ok();
        *n += 1;
    }
}

fn main() {
    let a: Vec<String> = std::env::args().collect();
    let (pb, root, outdir) = (&a[1], &a[2], &a[3]);
    fs::create_dir_all(outdir).ok();
    let out_f = fs::File::create(format!("{outdir}/register.jsonl")).unwrap();
    let mut out = BufWriter::new(out_f);
    let mut counts: std::collections::BTreeMap<String, usize> = Default::default();
    let mut total = 0usize;

    // 1. proofbook entries (ordered as stored = chronological)
    let f = fs::File::open(pb).expect("proofbook");
    for line in std::io::BufReader::new(f).lines().map_while(Result::ok) {
        let Ok(d) = serde_json::from_str::<Value>(&line) else { continue };
        let kind = d.get("kind").and_then(|v| v.as_str()).unwrap_or("?").to_string();
        *counts.entry(format!("proofbook:{kind}")).or_default() += 1;
        let row = json!({
            "src": "proofbook", "id": d.get("key").and_then(|v| v.as_str()).unwrap_or(""),
            "kind": kind, "seq": d.get("seq"), "mission": head(d.get("mission").and_then(|v| v.as_str()).unwrap_or(""), 40),
            "statement_head": head(d.get("statement").and_then(|v| v.as_str()).unwrap_or(""), 180),
            "analysis": schema()
        });
        writeln!(out, "{}", row).ok();
        total += 1;
    }

    // 2. local artifacts: theory notes, lean proofs, manuscripts, rust checks
    let mut n_theory = 0; list_dir(root, "theory", &[".md"], "theory", &mut out, &mut n_theory);
    let mut n_lean = 0; list_dir(root, "lean", &[".lean"], "lean", &mut out, &mut n_lean);
    let mut n_ms = 0; list_dir(root, "manuscript", &[".md", ".tex"], "manuscript", &mut out, &mut n_ms);
    let mut n_rs = 0; list_dir(root, "checks/t316/src/bin", &[".rs"], "rust_check", &mut out, &mut n_rs);
    out.flush().ok();

    println!("# PNP-RECON-001 Research Register backbone");
    println!("proofbook entries: {total}");
    for (k, v) in &counts { println!("  {k}: {v}"); }
    println!("theory notes: {n_theory}  |  lean proofs: {n_lean}  |  manuscripts: {n_ms}  |  rust checks: {n_rs}");
    println!("register rows: {}", total + n_theory + n_lean + n_ms + n_rs);
    println!("written: {outdir}/register.jsonl");
}
