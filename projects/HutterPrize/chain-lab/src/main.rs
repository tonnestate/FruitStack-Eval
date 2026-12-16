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
        "fingerprint" => {
            let data=read(get(1)?)?;
            let f=hutter_chain_lab::fingerprint::analyze(&data);
            println!("{f:#?}");
            for p in hutter_chain_lab::fingerprint::rank(&f,&algorithms()){println!("{}\t{:.6}\t{}",p.name,p.score,p.basis);}
        }
        "probe-pairs" => {
            let data=read(get(1)?)?;
            let candidates:Vec<&str>=get(3)?.split(',').collect();
            let r=hutter_chain_lab::probe_pairs(&data,get(2)?,&candidates,number(get(4)?)?,number(get(5)?)?)?;
            println!("{r:#?}");
        }
        "cmix-ablation" => {
            let data=read(get(1)?)?; let profile=get(2)?; let cap=number(get(3)?)?;
            if !matches!(profile,"tiny"|"medium"){return Err("profile must be tiny or medium".into());}
            let base=format!("zoo-cmix-{profile}"); let augmented=format!("zoo-cmix-residual-{profile}");
            println!("codec\tpayload_bytes\tarchive_bytes\tencode_ms\tdecode_ms");
            let context=format!("zoo-cmix-context-{profile}");
            for name in [&base,&augmented,&context]{
                let a=encode_chain(&data,&[name.as_str()],cap)?;
                let start=std::time::Instant::now();let restored=decode_chain(&a.archive,cap)?;
                let elapsed=start.elapsed();if restored!=data{return Err(format!("{name}: inverse mismatch"));}
                println!("{}\t{}\t{}\t{}\t{}",name,a.stages[0].output_len,a.archive.len(),a.stages[0].elapsed.as_millis(),elapsed.as_millis());
            }
        }
        "grammar-ablation" => {
            let data=read(get(1)?)?;let cap=number(get(3)?)?;
            let grammar=encode_chain(&data,&["recursive-grammar"],cap)?;
            if decode_chain(&grammar.archive,cap)?!=data{return Err("grammar inverse mismatch".into());}
            println!("codec\tsingle_archive_bytes\tgrammar_chain_archive_bytes\tgain_bytes\tsingle_ms\tchain_ms");
            for name in get(2)?.split(','){
                let a=encode_chain(&data,&[name],cap)?;
                let b=encode_chain(&data,&["recursive-grammar",name],cap)?;
                if decode_chain(&a.archive,cap)?!=data||decode_chain(&b.archive,cap)?!=data{return Err(format!("{name}: inverse mismatch"));}
                println!("{}\t{}\t{}\t{}\t{}\t{}",name,a.archive.len(),b.archive.len(),a.archive.len() as i128-b.archive.len() as i128,a.stages.iter().map(|s|s.elapsed.as_millis()).sum::<u128>(),b.stages.iter().map(|s|s.elapsed.as_millis()).sum::<u128>());
            }
            eprintln!("grammar alone: {} B",grammar.archive.len());
        }
        "bitmap-ablation" => {
            let data=read(get(1)?)?;let cap=number(get(3)?)?;
            eprintln!("{:#?}",hutter_chain_lab::symbol_bitmap::stats(&data));
            println!("codec\ttransform\tarchive_bytes\tgain_bytes");
            for name in get(2)?.split(','){
                let base=encode_chain(&data,&[name],cap)?;
                if decode_chain(&base.archive,cap)?!=data{return Err(format!("{name}: inverse mismatch"));}
                println!("{}\tnone\t{}\t0",name,base.archive.len());
                for transform in ["nibble-escape","nibble-bitmap","rank-bitplanes","gf2-bitmap","qice","qice-gf3"]{
                    match encode_chain(&data,&[transform,name],cap).and_then(|a|{
                        if decode_chain(&a.archive,cap)?!=data{return Err("inverse mismatch".into());}
                        Ok(a.archive.len())
                    }) {
                        Ok(size)=>println!("{}\t{}\t{}\t{}",name,transform,size,base.archive.len() as i128-size as i128),
                        Err(e)=>eprintln!("{transform},{name}: {e}")
                    }
                }
            }
        }
        "gf2-ablation" => {
            let data=read(get(1)?)?;let cap=number(get(2)?)?;
            let start=std::time::Instant::now();
            let (encoded,report)=hutter_chain_lab::gf2_bitmap::encode_report(&data,cap)?;
            let ms=start.elapsed().as_millis();
            if hutter_chain_lab::gf2_bitmap::decode(&encoded,data.len())?!=data{return Err("GF2 inverse mismatch".into());}
            eprintln!("{report:#?}");
            println!("representation\tpayload_bytes\tencode_ms");
            println!("raw\t{}\t0",data.len());
            println!("gf2-bitmap\t{}\t{}",encoded.len(),ms);
            for name in ["nibble-escape","nibble-bitmap","rank-bitplanes","recursive-grammar"]{
                let start=std::time::Instant::now();
                match hutter_chain_lab::encode_stage(name,&data,cap){
                    Ok(a)=>{
                        let ms=start.elapsed().as_millis();
                        if hutter_chain_lab::decode_stage(name,&a,data.len())?!=data{return Err(format!("{name}: inverse mismatch"));}
                        println!("{}\t{}\t{}",name,a.len(),ms);
                    },
                    Err(e)=>eprintln!("{name}: {e}")
                }
            }
        }
        "qice-ablation" => {
            let data=read(get(1)?)?;let cap=number(get(3)?)?;
            let start=std::time::Instant::now();
            let (qice,report)=hutter_chain_lab::qice::encode_report(&data,cap)?;
            let qice_ms=start.elapsed().as_millis();
            if hutter_chain_lab::qice::decode(&qice,data.len())?!=data{return Err("QICE inverse mismatch".into());}
            eprintln!("{report:#?}");
            println!("chain\tbytes\tencode_ms");
            println!("raw\t{}\t0",data.len());
            println!("qice-payload\t{}\t{}",qice.len(),qice_ms);
            for name in get(2)?.split(','){
                for path in [vec![name],vec!["gf2-bitmap",name],vec!["qice",name],vec!["qice-gf3",name],vec!["rank-bitplanes","qice",name],vec!["rank-bitplanes","qice-gf3",name],vec!["recursive-grammar","qice",name]]{
                    match encode_chain(&data,&path,cap).and_then(|a|{
                        if decode_chain(&a.archive,cap)?!=data{return Err("inverse mismatch".into());}
                        Ok((a.archive.len(),a.stages.iter().map(|s|s.elapsed.as_millis()).sum::<u128>()))
                    }){
                        Ok((size,ms))=>println!("{}\t{}\t{}",path.join(","),size,ms),
                        Err(e)=>eprintln!("{}: {e}",path.join(","))
                    }
                }
            }
        }
        "gf3-ablation" => {
            let data=read(get(1)?)?;let cap=number(get(2)?)?;
            let start=std::time::Instant::now();
            let (a,r)=hutter_chain_lab::gf3_bitmap::encode_report(&data,cap)?;
            let ms=start.elapsed().as_millis();
            if hutter_chain_lab::gf3_bitmap::decode(&a,data.len())?!=data{return Err("GF3 inverse mismatch".into());}
            eprintln!("{r:#?}");
            println!("representation\tpayload_bytes\tencode_ms");
            for name in ["gf2-bitmap","qice"]{
                let start=std::time::Instant::now();
                let b=hutter_chain_lab::encode_stage(name,&data,cap)?;
                let ms=start.elapsed().as_millis();
                if hutter_chain_lab::decode_stage(name,&b,data.len())?!=data{return Err(format!("{name}: inverse mismatch"));}
                println!("{}\t{}\t{}",name,b.len(),ms);
            }
            println!("qice-gf3\t{}\t{}",a.len(),ms);
        }
        "acg" => {
            use hutter_chain_lab::compression_graph::{optimize,Limits};
            let data=read(get(1)?)?;
            let candidates:Vec<&str>=get(3)?.split(',').collect();
            let limits=Limits{depth:number(get(4)?)?,attempts:number(get(5)?)?,stage_bytes:number(get(6)?)?,retained_bytes:number(get(7)?)?};
            let g=optimize(&data,&candidates,limits)?;
            write(get(2)?,&g.best_archive)?;
            println!("best_bytes\t{}\tchain\t{}",g.best_archive.len(),g.best_path.join(","));
            eprintln!("nodes={} edges={} attempts={} reused={} dominated={} retained_bytes={} memory_skips={} budget_exhausted={} errors={}",g.nodes.len(),g.edges.len(),g.attempts,g.deduplicated,g.dominated,g.retained_bytes,g.memory_skips,g.budget_exhausted,g.errors.len());
            println!("from\tto\tdepth\tcodec\tpayload_bytes\tframe_bytes\tencode_ms");
            for e in g.edges{
                println!("{}\t{}\t{}\t{}\t{}\t{}\t{}",e.from,e.to.map(|x|x.to_string()).unwrap_or_else(||"-".into()),e.depth,e.codec,e.bytes,e.frame_bytes,e.elapsed_ms);
            }
            for e in g.errors{eprintln!("edge error: {e:?}");}
        }
        "phrase-ablation" => {
            let data=read(get(1)?)?;let cap=number(get(3)?)?;
            let (a,report)=hutter_chain_lab::phrase_graph::encode_report(&data,cap)?;
            if hutter_chain_lab::phrase_graph::decode(&a,data.len())?!=data{return Err("phrase graph inverse mismatch".into());}
            eprintln!("{report:#?}");
            println!("chain\tarchive_bytes");
            for name in get(2)?.split(','){
                for path in [vec![name],vec!["global-phrase-map",name],vec!["global-phrase-map","qice-gf3",name]]{
                    match encode_chain(&data,&path,cap).and_then(|a|{
                        if decode_chain(&a.archive,cap)?!=data{return Err("inverse mismatch".into());}
                        Ok(a.archive.len())
                    }){
                        Ok(size)=>println!("{}\t{}",path.join(","),size),
                        Err(e)=>eprintln!("{}: {e}",path.join(","))
                    }
                }
            }
        }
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
        _ => return Err("usage: acg INPUT OUTPUT COMMA_CODECS DEPTH ATTEMPTS STAGE_CAP RETAINED_CAP | phrase-ablation INPUT COMMA_CODECS CAP | gf3-ablation INPUT CAP | qice-ablation INPUT COMMA_CODECS CAP | gf2-ablation INPUT CAP | bitmap-ablation INPUT COMMA_CODECS CAP | grammar-ablation INPUT COMMA_CODECS CAP | cmix-ablation INPUT tiny|medium CAP | fingerprint INPUT | probe-pairs INPUT FIRST COMMA_CANDIDATES BUDGET CAP | list | encode INPUT OUTPUT COMMA_CHAIN MAX_STAGE_BYTES | decode INPUT OUTPUT MAX_STAGE_BYTES | search INPUT COMMA_CODECS DEPTH ATTEMPT_BUDGET MAX_STAGE_BYTES".into())
    }
    Ok(())
}
fn main() { if let Err(e)=run(){eprintln!("{e}");std::process::exit(1)} }
