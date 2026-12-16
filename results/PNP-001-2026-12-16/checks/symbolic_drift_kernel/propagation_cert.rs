use std::{env, fs, process};
use serde_json::{json, Value};

type Clause = [usize; 3];
#[allow(dead_code)]
mod fiber_count;
use fiber_count::{LocalFact, PropagationCertificate};

macro_rules! field {
    ($v:expr, $name:expr) => {
        serde_json::from_value($v.get($name).ok_or_else(|| format!("missing {}", $name))?.clone())
            .map_err(|e| format!("invalid {}: {e}", $name))
    };
}

fn run() -> Result<(), String> {
    let args: Vec<_> = env::args().collect();
    if args.len() != 5 || !["discover", "verify"].contains(&args[1].as_str()) {
        return Err("usage: propagation_cert discover|verify triples.txt problem.json certificate.json (clause indices are one-based)".into());
    }
    let problem: Value = serde_json::from_str(&fs::read_to_string(&args[3]).map_err(|e| e.to_string())?).map_err(|e| format!("problem JSON: {e}"))?;
    let n: usize = field!(&problem, "n")?;
    let inputs: Vec<usize> = field!(&problem, "inputs")?;
    let anchor: Vec<i8> = field!(&problem, "anchor")?;
    let dirs: Vec<Vec<u8>> = field!(&problem, "dirs")?;
    let selected: Vec<Vec<usize>> = field!(&problem, "selected")?;
    let pair: [usize; 2] = field!(&problem, "pair")?;
    let value: u8 = field!(&problem, "value")?;
    let mut clauses = Vec::new();
    for (line_no, line) in fs::read_to_string(&args[2]).map_err(|e| e.to_string())?.lines().enumerate() {
        let line = line.trim();
        if line.is_empty() || line.starts_with('#') { continue; }
        let items: Vec<usize> = line.split_whitespace().map(|s| s.parse().map_err(|_| format!("invalid clause at line {}", line_no+1))).collect::<Result<_,_>>()?;
        if items.len()!=3 || items.iter().any(|&v| v==0 || v>n) { return Err(format!("invalid clause at line {}",line_no+1)); }
        clauses.push([items[0]-1,items[1]-1,items[2]-1]);
    }
    let mut unique = inputs.clone(); unique.sort_unstable(); unique.dedup();
    if unique.len()!=inputs.len() || anchor.len()!=n || inputs.iter().any(|&i| i>=n || !matches!(anchor[i],0|1))
        || dirs.iter().any(|d| d.len()!=n || inputs.iter().any(|&i| d[i]>1))
        || selected.iter().flatten().any(|&i| i>=dirs.len()) || pair[0]>=n || pair[1]>=n
        || pair[0]==pair[1] || pair.iter().any(|i| inputs.contains(i)) || value>1 {
        return Err("invalid problem parameters".into());
    }
    let cert = if args[1]=="discover" {
        fiber_count::discover_propagation(&clauses,n,&inputs,&anchor,&dirs,&selected,pair,value)
            .ok_or("no propagation contradiction found")?
    } else {
        let v: Value = serde_json::from_str(&fs::read_to_string(&args[4]).map_err(|e| e.to_string())?).map_err(|e| format!("certificate JSON: {e}"))?;
        let steps: Vec<Value> = field!(&v,"steps")?;
        PropagationCertificate { steps: steps.iter().map(|s| Ok(LocalFact {
            fiber: field!(s,"fiber")?, clause: field!(s,"clause")?, variable: field!(s,"variable")?, value: field!(s,"value")?
        })).collect::<Result<_,String>>()?, fiber: field!(&v,"fiber")?, clause: field!(&v,"clause")? }
    };
    if !fiber_count::verify_propagation(&clauses,n,&inputs,&anchor,&dirs,&selected,pair,value,&cert) {
        return Err("certificate rejected".into());
    }
    if args[1]=="discover" {
        let steps: Vec<_> = cert.steps.iter().map(|s| json!({"fiber":s.fiber,"clause":s.clause,"variable":s.variable,"value":s.value})).collect();
        let encoded = serde_json::to_string_pretty(&json!({"steps":steps,"fiber":cert.fiber,"clause":cert.clause})).map_err(|e| e.to_string())?;
        fs::write(&args[4],encoded).map_err(|e| e.to_string())?;
    }
    println!("verified: selected fiber intersection is empty in parity branch {} ({} propagation facts)",value,cert.steps.len());
    Ok(())
}
fn main() { if let Err(e) = run() { eprintln!("{e}"); process::exit(1); } }
