#![forbid(unsafe_code)]
use hutter_chain_lab::{algorithms,encode_chain,decode_chain,search};
use std::{env,fs};
fn number(s: &str) -> Result<usize,String> { s.parse::<usize>().map_err(|e|e.to_string()) }
fn run() -> Result<(),String> {
    let args: Vec<String> = env::args().skip(1).collect();
    let get = |i:usize| args.get(i).map(String::as_str).ok_or_else(||"missing argument".to_owned());
    let read = |s:&str| fs::read(s).map_err(|e|e.to_string());
    let write = |s:&str,data:&[u8]| fs::write(s,data).map_err(|e|e.to_string());
    match get(0)? {
        "list" => { for name in algorithms(){println!("{name}");} }
        "encode" => {
            let input=read(get(1)?)?; let names:Vec<&str>=get(3)?.split(',').filter(|s|!s.is_empty()).collect();
            let r=encode_chain(&input,&names,number(get(4)?)?)?;
            for s in &r.stages { eprintln!("{}\t{}\t{}\t{} ms",s.name,s.input_len,s.output_len,s.elapsed.as_millis()); }
            eprintln!("framed archive: {} B",r.archive.len()); write(get(2)?,&r.archive)?;
        }
        "decode" => { let data=read(get(1)?)?; let out=decode_chain(&data,number(get(3)?)?)?; write(get(2)?,&out)?; }
        "search" => {
            let data=read(get(1)?)?; let names:Vec<&str>=get(2)?.split(',').collect();
            let r=search(&data,&names,number(get(3)?)?,number(get(4)?)?,number(get(5)?)?)?;
            println!("archive_bytes\tchain");
            for c in r.candidates { println!("{}\t{}",c.archive_bytes,c.names.join(",")); }
            for (p,e) in r.errors { eprintln!("ERROR {}: {}",p.join(","),e); }
            eprintln!("attempted: {}",r.attempted);
        }
        _ => return Err("usage: list | encode INPUT OUTPUT COMMA_CHAIN MAX_STAGE_BYTES | decode INPUT OUTPUT MAX_STAGE_BYTES | search INPUT COMMA_CODECS DEPTH ATTEMPT_BUDGET MAX_STAGE_BYTES".into())
    }
    Ok(())
}
fn main() { if let Err(e)=run(){eprintln!("{e}");std::process::exit(1)} }
