#![forbid(unsafe_code)]
pub mod fingerprint;
pub mod cmix_residual;
pub mod recursive_grammar;
pub mod symbol_bitmap;
pub mod gf2_bitmap;
pub mod qice;
pub mod gf3_bitmap;
pub mod phrase_graph;
pub mod compression_graph;
use compcol::Status;
use std::io::{self, Write};
use std::time::{Duration, Instant};

pub type Result<T> = std::result::Result<T, String>;
const MAGIC: &[u8; 4] = b"HCL1";
const MAX_STAGES: usize = 64;
const CUSTOM: &[&str] = &["zoo-bsc", "zoo-zpaq", "zoo-ppmd8", "zoo-cmix-tiny", "zoo-cmix-medium", "zoo-cmix-residual-tiny", "zoo-cmix-residual-medium", "recursive-grammar", "zoo-cmix-context-tiny", "zoo-cmix-context-medium", "nibble-escape", "nibble-bitmap", "rank-bitplanes", "gf2-bitmap", "qice", "qice-gf3", "global-phrase-map"];
const PPMD_MEM: u32 = 1 << 20;
const PPMD_ORDER: u32 = 6;

pub fn algorithms() -> Vec<&'static str> {
    compcol::factory::names().iter().chain(CUSTOM.iter()).copied().collect()
}
fn known(name: &str) -> bool { algorithms().contains(&name) }
fn error<E: std::fmt::Debug>(e: E) -> String { format!("{e:?}") }
fn check_append(out: &mut Vec<u8>, bytes: &[u8], cap: usize) -> Result<()> {
    if bytes.len() > cap.saturating_sub(out.len()) { return Err("output limit exceeded".into()); }
    out.extend_from_slice(bytes);
    Ok(())
}

fn cc_encode(name: &str, input: &[u8], cap: usize) -> Result<Vec<u8>> {
    let mut enc = compcol::factory::encoder_by_name(name).ok_or_else(|| format!("unknown encoder {name}"))?;
    let mut out = Vec::new();
    let mut scratch = vec![0; 65536];
    let mut pos = 0;
    while pos < input.len() {
        let (p, s) = enc.encode(&input[pos..], &mut scratch).map_err(error)?;
        if p.consumed > input.len()-pos || p.written > scratch.len() { return Err("invalid codec progress".into()); }
        pos += p.consumed;
        check_append(&mut out, &scratch[..p.written], cap)?;
        if matches!(s, Status::StreamEnd) {
            if pos != input.len() { return Err("early encoder end".into()); }
            return Ok(out);
        }
        if p.consumed == 0 && p.written == 0 { return Err("encoder stalled".into()); }
    }
    loop {
        let (p, s) = enc.finish(&mut scratch).map_err(error)?;
        check_append(&mut out, scratch.get(..p.written).ok_or("invalid progress")?, cap)?;
        if matches!(s, Status::StreamEnd) { return Ok(out); }
        if p.written == 0 { return Err("encoder finish stalled".into()); }
    }
}
fn cc_decode(name: &str, input: &[u8], expected: usize) -> Result<Vec<u8>> {
    let mut dec = compcol::factory::decoder_by_name(name).ok_or_else(|| format!("unknown decoder {name}"))?;
    let mut out = Vec::new();
    let mut scratch = vec![0; 65536];
    let mut pos = 0;
    loop {
        let (p, s) = dec.decode(&input[pos..], &mut scratch).map_err(error)?;
        if p.consumed > input.len()-pos || p.written > scratch.len() { return Err("invalid codec progress".into()); }
        pos += p.consumed;
        check_append(&mut out, &scratch[..p.written], expected)?;
        match s {
            Status::StreamEnd => {
                if pos != input.len() { return Err("trailing compressed bytes".into()); }
                return Ok(out);
            }
            Status::InputEmpty if pos == input.len() => break,
            _ if p.consumed == 0 && p.written == 0 => return Err("decoder stalled".into()),
            _ => {}
        }
    }
    loop {
        let (p, s) = dec.finish(&mut scratch).map_err(error)?;
        check_append(&mut out, scratch.get(..p.written).ok_or("invalid progress")?, expected)?;
        if matches!(s, Status::StreamEnd) { return Ok(out); }
        if p.written == 0 { return Err("decoder finish stalled".into()); }
    }
}

struct CappedWriter { bytes: Vec<u8>, cap: usize }
impl Write for CappedWriter {
    fn write(&mut self, data: &[u8]) -> io::Result<usize> {
        check_append(&mut self.bytes, data, self.cap).map_err(io::Error::other)?;
        Ok(data.len())
    }
    fn flush(&mut self) -> io::Result<()> { Ok(()) }
}
struct ZpaqWriter { bytes: Vec<u8>, cap: usize, overflow: bool }
impl zpaq_rs::io::Writer for ZpaqWriter {
    fn put(&mut self, byte: u8) {
        if self.bytes.len() < self.cap { self.bytes.push(byte); } else { self.overflow = true; }
    }
}
fn cmix_config(name: &str) -> cmix_rs::orchestrator::Config {
    if name.ends_with("-medium") { cmix_rs::orchestrator::Config::medium() }
    else { cmix_rs::orchestrator::Config::tiny() }
}

pub fn encode_stage(name: &str, data: &[u8], cap: usize) -> Result<Vec<u8>> {
    if !known(name) { return Err(format!("unknown algorithm {name}")); }
    let mut out = Vec::new();
    match name {
        "zoo-bsc" => { bsc_rs::libbsc::compress(data, &mut out, 16, 128).map_err(error)?; }
        "zoo-zpaq" => {
            out = zpaq_rs::compress::compress_method(zpaq_rs::io::VecWriter::new(), data, "1").map_err(error)?.into_inner();
        }
        "zoo-ppmd8" => {
            out = sevenz::ppmd8::encode_one_shot(data, PPMD_MEM, PPMD_ORDER, sevenz::ppmd8::RestoreMethod::Restart);
        }
        "zoo-cmix-tiny" | "zoo-cmix-medium" => {
            cmix_rs::runner::encode_bytes_full(data, &mut out, cmix_config(name)).map_err(error)?;
        }
        "zoo-cmix-residual-tiny" | "zoo-cmix-residual-medium" => {
            return cmix_residual::encode(data, cmix_config(name), cap);
        }
        "zoo-cmix-context-tiny" | "zoo-cmix-context-medium" => return cmix_residual::encode_context(data,cmix_config(name),cap),
        "recursive-grammar" => return recursive_grammar::encode(data,cap),
        "nibble-escape" => return symbol_bitmap::encode(data,0,cap),
        "nibble-bitmap" => return symbol_bitmap::encode(data,1,cap),
        "rank-bitplanes" => return symbol_bitmap::encode(data,2,cap),
        "gf2-bitmap" => return gf2_bitmap::encode(data,cap),
        "qice" => return qice::encode(data,cap),
        "qice-gf3" => return gf3_bitmap::encode(data,cap),
        "global-phrase-map" => return phrase_graph::encode(data,cap),
        _ => return cc_encode(name, data, cap),
    }
    if out.len() > cap { return Err("stage output limit exceeded".into()); }
    Ok(out)
}

pub fn decode_stage(name: &str, data: &[u8], expected: usize) -> Result<Vec<u8>> {
    if !known(name) { return Err(format!("unknown algorithm {name}")); }
    let mut out = Vec::new();
    match name {
        "zoo-bsc" => {
            // libbsc's signed LE original-size field follows block size.
            if data.len() < 8 || i32::from_le_bytes(data[4..8].try_into().unwrap()) < 0 ||
                u32::from_le_bytes(data[4..8].try_into().unwrap()) as usize != expected {
                return Err("BSC length mismatch".into());
            }
            bsc_rs::libbsc::decompress(data, &mut out).map_err(error)?;
        }
        "zoo-zpaq" => {
            let mut reader = zpaq_rs::io::SliceReader::new(data);
            let mut writer = ZpaqWriter { bytes: Vec::new(), cap: expected, overflow: false };
            zpaq_rs::decompress::decompress(&mut reader, &mut writer).map_err(error)?;
            if writer.overflow { return Err("ZPAQ output limit exceeded".into()); }
            out = writer.bytes;
        }
        "zoo-ppmd8" => {
            if expected != 0 {
                let mut dec = sevenz::ppmd8::Ppmd8Decoder::new(PPMD_MEM, PPMD_ORDER, sevenz::ppmd8::RestoreMethod::Restart, data).map_err(error)?;
                for _ in 0..expected { out.push(dec.decode_symbol().map_err(error)?); }
            }
        }
        "zoo-cmix-tiny" | "zoo-cmix-medium" => {
            if data.len() < 40 || u64::from_be_bytes(data[..8].try_into().unwrap()) != expected as u64 {
                return Err("CMIX length mismatch".into());
            }
            let mut writer = CappedWriter { bytes: Vec::new(), cap: expected };
            cmix_rs::runner::decode_full(data, &mut writer, cmix_config(name)).map_err(error)?;
            out = writer.bytes;
        }
        "zoo-cmix-residual-tiny" | "zoo-cmix-residual-medium" => {
            out = cmix_residual::decode(data, expected, cmix_config(name))?;
        }
        "zoo-cmix-context-tiny" | "zoo-cmix-context-medium" => out=cmix_residual::decode_context(data,expected,cmix_config(name))?,
        "recursive-grammar" => out=recursive_grammar::decode(data,expected)?,
        "nibble-escape" => out=symbol_bitmap::decode(data,expected,0)?,
        "nibble-bitmap" => out=symbol_bitmap::decode(data,expected,1)?,
        "rank-bitplanes" => out=symbol_bitmap::decode(data,expected,2)?,
        "gf2-bitmap" => out=gf2_bitmap::decode(data,expected)?,
        "qice" => out=qice::decode(data,expected)?,
        "qice-gf3" => out=gf3_bitmap::decode(data,expected)?,
        "global-phrase-map" => out=phrase_graph::decode(data,expected)?,
        _ => { out = cc_decode(name, data, expected)?; }
    }
    if out.len() != expected { return Err(format!("{name}: decoded {} bytes, expected {expected}",out.len())); }
    Ok(out)
}

#[derive(Debug, Clone)]
pub struct Stage { pub name: String, pub input_len: usize, pub output_len: usize, pub elapsed: Duration }
#[derive(Debug)]
pub struct Chain { pub archive: Vec<u8>, pub stages: Vec<Stage> }

fn frame(payload: &[u8], stages: &[Stage]) -> Vec<u8> {
    let mut out = MAGIC.to_vec();
    out.push(stages.len() as u8);
    for s in stages {
        out.push(s.name.len() as u8);
        out.extend_from_slice(s.name.as_bytes());
        out.extend_from_slice(&(s.input_len as u64).to_le_bytes());
        out.extend_from_slice(&(s.output_len as u64).to_le_bytes());
    }
    out.extend_from_slice(payload);
    out
}
pub fn encode_chain(input: &[u8], names: &[&str], max_stage_bytes: usize) -> Result<Chain> {
    if names.len() > MAX_STAGES || input.len() > max_stage_bytes { return Err("chain or input exceeds configured limit".into()); }
    let mut payload = input.to_vec();
    let mut stages = Vec::new();
    for &name in names {
        let start = Instant::now();
        let next = encode_stage(name, &payload, max_stage_bytes)?;
        stages.push(Stage { name: name.into(), input_len: payload.len(), output_len: next.len(), elapsed: start.elapsed() });
        payload = next; // no requirement that an intermediate stage shrink
    }
    Ok(Chain { archive: frame(&payload, &stages), stages })
}
fn take<'a>(input: &mut &'a [u8], n: usize) -> Result<&'a [u8]> {
    if input.len() < n { return Err("truncated chain".into()); }
    let (a,b) = input.split_at(n); *input = b; Ok(a)
}
fn read_len(input: &mut &[u8], cap: usize) -> Result<usize> {
    let len = usize::try_from(u64::from_le_bytes(take(input,8)?.try_into().unwrap())).map_err(error)?;
    if len > cap { return Err("stage length exceeds configured limit".into()); }
    Ok(len)
}
pub fn decode_chain(mut archive: &[u8], cap: usize) -> Result<Vec<u8>> {
    if take(&mut archive,4)? != MAGIC { return Err("invalid chain magic".into()); }
    let count = take(&mut archive,1)?[0] as usize;
    if count > MAX_STAGES { return Err("too many stages".into()); }
    let mut stages = Vec::new();
    for _ in 0..count {
        let n = take(&mut archive,1)?[0] as usize;
        let name = std::str::from_utf8(take(&mut archive,n)?).map_err(error)?.to_owned();
        if !known(&name) { return Err(format!("unknown codec {name}")); }
        let a = read_len(&mut archive,cap)?;
        let b = read_len(&mut archive,cap)?;
        if let Some((_,_,prior)) = stages.last() {
            if *prior != a { return Err("inconsistent chain lengths".into()); }
        }
        stages.push((name,a,b));
    }
    if archive.len() > cap { return Err("payload too large".into()); }
    let mut payload = archive.to_vec();
    for (name,a,b) in stages.into_iter().rev() {
        if payload.len() != b { return Err("compressed stage length mismatch".into()); }
        payload = decode_stage(&name,&payload,a)?;
    }
    Ok(payload)
}

#[derive(Debug)]
pub struct Candidate { pub names: Vec<String>, pub archive_bytes: usize, pub stages: Vec<Stage> }
#[derive(Debug, Default)]
pub struct Search { pub candidates: Vec<Candidate>, pub errors: Vec<(Vec<String>,String)>, pub attempted: usize }
/// Exhaustive ordered search with repetition, a caller-defined depth and attempt budget.
/// Intermediate expansion is allowed; candidates are never pruned by intermediate size.
pub fn search(input: &[u8], names: &[&str], depth: usize, budget: usize, cap: usize) -> Result<Search> {
    if depth > MAX_STAGES || input.len()>cap { return Err("search limit exceeded".into()); }
    if names.iter().any(|name| !known(name)) { return Err("unknown search codec".into()); }
    let mut result = Search::default();
    fn visit(data: &[u8], stages: &mut Vec<Stage>, names: &[&str], depth: usize, budget: usize, cap: usize, r: &mut Search) {
        if stages.len() == depth || r.attempted == budget { return; }
        for &name in names {
            if r.attempted == budget { return; }
            r.attempted += 1;
            let start = Instant::now();
            let mut path: Vec<String> = stages.iter().map(|s| s.name.clone()).collect();
            path.push(name.into());
            match encode_stage(name,data,cap) {
                Ok(next) => {
                    stages.push(Stage { name: name.into(), input_len: data.len(), output_len: next.len(), elapsed: start.elapsed() });
                    // Validate the actual inverse of each stage; this is a codec test,
                    // not a definition of the project's eventual research objective.
                    match decode_stage(name,&next,data.len()) {
                        Ok(back) if back == data => {
                            let archive_bytes = frame(&next,stages).len();
                            r.candidates.push(Candidate { names: path, archive_bytes, stages: stages.clone() });
                            visit(&next,stages,names,depth,budget,cap,r);
                        }
                        Ok(_) => r.errors.push((path,"roundtrip mismatch".into())),
                        Err(e) => r.errors.push((path,e)),
                    }
                    stages.pop();
                }
                Err(e) => r.errors.push((path,e)),
            }
        }
    }
    visit(input,&mut Vec::new(),names,depth,budget,cap,&mut result);
    result.candidates.sort_by(|a,b| a.archive_bytes.cmp(&b.archive_bytes).then(a.names.cmp(&b.names)));
    Ok(result)
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test] fn reorder_and_reverse() {
        let data = b"banana banana bandana banana".repeat(32);
        for chain in [&["bwt","mtf","rle","huffman"][..], &["bwt","rle","mtf","huffman"][..], &["zoo-ppmd8"][..], &["zoo-bsc"][..], &["zoo-zpaq"][..]] {
            let enc = encode_chain(&data,chain,1<<20).unwrap();
            assert_eq!(decode_chain(&enc.archive,1<<20).unwrap(),data);
        }
    }
    #[test] fn search_counts_repetitions() {
        let data = b"banana banana".repeat(16);
        let r = search(&data,&["mtf","rle"],3,14,1<<20).unwrap();
        assert_eq!(r.attempted,14);
        assert!(r.errors.is_empty(),"{:?}",r.errors);
        assert_eq!(r.candidates.len(),14);
    }
    #[test] fn malformed_frame() {
        assert!(decode_chain(b"HCL1\x01",100).is_err());
    }
    #[test] fn tiny_cmix() {
        let data=b"banana banana";
        let a=encode_chain(data,&["zoo-cmix-tiny"],1<<20).unwrap();
        assert_eq!(decode_chain(&a.archive,1<<20).unwrap(),data);
    }
}

// Fingerprint-driven two-stage probe. The user supplies candidate set and budget.
#[derive(Debug)]
pub struct PairTrial {
    pub name:String,
    pub heuristic_score:f64,
    pub stage_bytes:usize,
    pub framed_pair_bytes:usize,
    pub framed_single_bytes:usize,
    pub gain_against_best_single:i128,
    pub residual:fingerprint::Fingerprint,
}
#[derive(Debug)]
pub struct PairProbe {
    pub input:fingerprint::Fingerprint,
    pub after_first:fingerprint::Fingerprint,
    pub first_bytes:usize,
    pub first_framed_bytes:usize,
    pub ranking:Vec<fingerprint::Priority>,
    pub trials:Vec<PairTrial>,
    pub errors:Vec<(String,String)>,
}
pub fn probe_pairs(input:&[u8],first:&str,candidates:&[&str],budget:usize,cap:usize)->Result<PairProbe> {
    if input.len()>cap {return Err("input exceeds configured limit".into());}
    if !known(first)||candidates.iter().any(|name|!known(name)){return Err("unknown codec".into());}
    let start=Instant::now();
    let once=encode_stage(first,input,cap)?;
    let first_stage=Stage{name:first.into(),input_len:input.len(),output_len:once.len(),elapsed:start.elapsed()};
    // Check adapter inverse, not the overarching research objective.
    if decode_stage(first,&once,input.len())?.as_slice()!=input{return Err("first codec inverse mismatch".into());}
    let residual=fingerprint::analyze(&once);
    let ranking=fingerprint::rank(&residual,candidates);
    let first_framed_bytes=frame(&once,std::slice::from_ref(&first_stage)).len();
    let mut report=PairProbe{input:fingerprint::analyze(input),after_first:residual,first_bytes:once.len(),first_framed_bytes,
        ranking,trials:Vec::new(),errors:Vec::new()};
    for candidate in report.ranking.iter().take(budget) {
        let name=candidate.name.as_str();
        let trial=(|| -> Result<PairTrial>{
            let start=Instant::now();
            let next=encode_stage(name,&once,cap)?;
            let second_stage=Stage{name:name.into(),input_len:once.len(),output_len:next.len(),elapsed:start.elapsed()};
            if decode_stage(name,&next,once.len())?!=once{return Err("second codec inverse mismatch".into());}
            let framed_pair_bytes=frame(&next,&[first_stage.clone(),second_stage]).len();
            let single=if name==first {first_framed_bytes} else {
                let single=encode_chain(input,&[name],cap)?;
                if decode_chain(&single.archive,cap)?.as_slice()!=input{return Err("single codec inverse mismatch".into());}
                single.archive.len()
            };
            Ok(PairTrial{name:name.into(),heuristic_score:candidate.score,stage_bytes:next.len(),framed_pair_bytes,
                framed_single_bytes:single,gain_against_best_single:first_framed_bytes.min(single) as i128-framed_pair_bytes as i128,
                residual:fingerprint::analyze(&next)})
        })();
        match trial{Ok(t)=>report.trials.push(t),Err(e)=>report.errors.push((name.into(),e))}
    }
    Ok(report)
}
