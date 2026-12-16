//! Standalone test orchestrator for the public fixed TC workload.
//! No DB implementation, scheduling algorithm, external crates or CI.
//! Compile with rustc --edition=2021 native-check.rs -o native-check
use std::{env, fs, path::{Path, PathBuf}, process::{Command, Stdio}};
type Res<T> = Result<T, String>;
type Row = Vec<String>;
type Relation = Vec<Row>;
type Section = (String, Relation);

fn read(path: &Path) -> Res<String> {
    fs::read_to_string(path).map_err(|e| format!("{}: {e}", path.display()))
}

// The fixture's CSV domain is deliberately restricted to integer, NULL,
// ASCII identifiers and headers, with optional CSV quoting. No embedded
// commas, quotes or line breaks occur in any expected value.
fn row(line: &str) -> Res<Row> {
    line.split(',').map(|s| {
        let v = if s.starts_with('"') {
            s.strip_prefix('"').and_then(|v| v.strip_suffix('"'))
                .ok_or_else(|| format!("unclosed quoted field: {s}"))?
        } else { s };
        if v.contains('"') || v.chars().any(|c| c.is_control()) {
            return Err(format!("invalid fixture field: {s}"));
        }
        Ok(v.to_owned())
    }).collect()
}
fn csv(text: &str) -> Res<Relation> {
    let rows: Relation = text.lines().map(row).collect::<Res<_>>()?;
    let width = rows.first().ok_or("empty relation")?.len();
    if rows.len() < 2 || rows.iter().any(|r| r.len() != width) {
        return Err("invalid or empty CSV data relation".into());
    }
    Ok(rows)
}
fn expected(dir: &Path, file: &str) -> Res<Relation> {
    csv(&read(&dir.join(file))?)
}
fn suite(dir: &Path, scale: bool) -> Res<Vec<Section>> {
    if scale { return Ok(vec![("SCALE".into(), expected(dir, "expected-scale.csv")?)]); }
    let mut candidates = expected(dir, "expected-candidate.csv")?;
    for name in ["expected-baseline.csv", "expected-online.csv"] {
        let r = expected(dir, name)?;
        if r[0] != candidates[0] { return Err(format!("header mismatch: {name}")); }
        candidates.extend(r.into_iter().skip(1));
    }
    let bound = expected(dir, "expected-bound.csv")?;
    let negatives = expected(dir, "expected-negative-bound.csv")?;
    if negatives[0].first().map(String::as_str) != Some("case")
        || negatives[0][1..] != bound[0][..] || negatives.len() != 6 {
        return Err("invalid negative fixture".into());
    }
    let mut sections = vec![
        ("EQUIVALENCE".into(), expected(dir, "expected.csv")?),
        ("FIXED_PLAN".into(), expected(dir, "expected-plan.csv")?),
        ("HANDOFF".into(), expected(dir, "expected-handoff.csv")?),
        ("HANDOFF_BINDING".into(), expected(dir, "expected-handoff-binding.csv")?),
        ("CANDIDATES".into(), candidates),
        ("CANDIDATE_HORIZON".into(), expected(dir, "expected-horizon.csv")?),
        ("BOUND".into(), bound.clone()),
    ];
    for (r, case) in negatives.into_iter().skip(1)
        .zip(["missing","inflated","boundary","initial","trace"]) {
        if r[0] != case { return Err("negative fixture order mismatch".into()); }
        sections.push((format!("BOUND_{}", case.to_uppercase()),
            vec![bound[0].clone(), r[1..].to_vec()]));
    }
    sections.push(("BOUND_RESTORED".into(), bound));
    sections.push(("HANDOFF_INCOMPLETE".into(), expected(dir, "expected-handoff-incomplete.csv")?));
    Ok(sections)
}
fn same(actual: &str, expected: &str) -> bool {
    if expected.is_empty() { return actual.is_empty() || actual == "NULL"; }
    match expected.parse::<i128>() {
        Ok(v) => actual.parse::<i128>() == Ok(v),
        Err(_) => actual == expected,
    }
}
fn compare(name: &str, actual: &Relation, expected: &Relation) -> Res<()> {
    if actual.len() != expected.len() {
        return Err(format!("{name}: expected {} lines, got {}", expected.len(), actual.len()));
    }
    if actual.first() != expected.first() { return Err(format!("{name}: header mismatch")); }
    for (i,(a,e)) in actual.iter().zip(expected).enumerate().skip(1) {
        if a.len()!=e.len() { return Err(format!("{name}: row {i} width mismatch")); }
        for (j,(v,w)) in a.iter().zip(e).enumerate() {
            if !same(v,w) {
                return Err(format!("{name}: row {i}, column {j}: expected {w:?}, got {v:?}"));
            }
        }
    }
    Ok(())
}
fn check_output(out: &str, expected: &[Section]) -> Res<usize> {
    let mut next=0;
    let mut active=false;
    let mut finished=false;
    let mut relation=Vec::new();
    let mut total=0;
    for line in out.lines() {
        if finished {
            if !line.trim().is_empty() { return Err("unexpected output after TC_END".into()); }
            continue;
        }
        if line == "TC_END" {
            if active || next!=expected.len() { return Err("premature TC_END".into()); }
            finished=true;
            continue;
        }
        if let Some(name)=line.strip_prefix("TC_BEGIN_") {
            if active || expected.get(next).map(|s|s.0.as_str())!=Some(name) {
                return Err(format!("unexpected section start: {name}"));
            }
            active=true;
            relation.clear();
        } else if let Some(name)=line.strip_prefix("TC_END_") {
            if !active || expected.get(next).map(|s|s.0.as_str())!=Some(name) {
                return Err(format!("unexpected section end: {name}"));
            }
            compare(name,&relation,&expected[next].1)?;
            total+=relation.len()-1;
            active=false;
            next+=1;
        } else if active {
            relation.push(row(line)?);
        }
        // Outside result sections, shell setup/transaction output is not data.
        // Process exit status and stderr are checked independently.
    }
    if !finished { return Err("missing TC_END".into()); }
    Ok(total)
}
fn run_one(dir:&Path, output:&Path, engine:&str, binary:&Path, scale:bool) -> Res<()> {
    let (stem, script)=if scale { ("scale","run-scale.sql") }
        else { ("regression","run-regression.sql") };
    let expected=suite(dir,scale)?;
    let input=fs::File::open(dir.join(script)).map_err(|e|format!("{script}: {e}"))?;
    let mut command=Command::new(binary);
    command.current_dir(dir).args(["-batch","-bail","-csv","-header"]);
    if engine=="rustedduck" { command.args(["-no-init","-no-agent"]); }
    let result=command.arg(":memory:").stdin(Stdio::from(input)).output()
        .map_err(|e|format!("{engine}: could not start: {e}"))?;
    for (suffix,bytes) in [("stdout",&result.stdout),("stderr",&result.stderr)] {
        fs::write(output.join(format!("{stem}.{suffix}.txt")),bytes)
            .map_err(|e|format!("save {stem} {suffix}: {e}"))?;
    }
    if !result.status.success() || !result.stderr.is_empty() {
        return Err(format!("{stem}: exit {:?}, stderr {} bytes; inspect captured files",
            result.status.code(),result.stderr.len()));
    }
    let stdout=std::str::from_utf8(&result.stdout).map_err(|e|format!("{stem}: {e}"))?;
    let count=check_output(stdout,&expected)?;
    println!("{engine} {stem}: PASS ({} sections, {count} result rows)",expected.len());
    Ok(())
}
fn run() -> Res<()> {
    let args:Vec<_>=env::args_os().skip(1).collect();
    if args.len()!=4 {
        return Err("usage: native-check rustedduck|duckdb BINARY WORKLOAD_DIR NEW_OUTPUT_DIR".into());
    }
    let engine=args[0].to_str().ok_or("invalid engine")?;
    if !matches!(engine,"rustedduck"|"duckdb") { return Err("unknown engine".into()); }
    let binary=PathBuf::from(&args[1]);
    let binary=if binary.components().count()>1 {
        fs::canonicalize(binary).map_err(|e|format!("binary path: {e}"))?
    } else { binary };
    let dir=fs::canonicalize(&args[2]).map_err(|e|format!("workload directory: {e}"))?;
    let output=PathBuf::from(&args[3]);
    // Never overwrite an earlier run.
    fs::create_dir(&output).map_err(|e|format!("new output directory: {e}"))?;
    run_one(&dir,&output,engine,&binary,false)?;
    run_one(&dir,&output,engine,&binary,true)?;
    Ok(())
}
fn main() {
    if let Err(e)=run() { eprintln!("FAIL: {e}"); std::process::exit(1); }
}
