//! Descriptive statistics and explicitly uncalibrated codec prioritization.
//! No score is a proof of compressibility, dominance or reconstruction quality.
use std::collections::HashSet;

const SAMPLE_WINDOWS: usize = 262_144;
const LAGS: [usize; 10] = [1,2,3,4,8,16,32,64,128,256];

#[derive(Debug, Clone)]
pub struct Fingerprint {
    pub bytes: usize,
    pub distinct_bytes: usize,
    pub entropy0: f64,
    pub entropy1: f64,
    pub context_gain: f64,
    pub collision_baseline: f64,
    pub adjacent_equal: f64,
    pub longest_run: usize,
    pub repeated4: f64,
    pub repeated8: f64,
    pub windows4: usize,
    pub windows8: usize,
    pub lag_matches: Vec<(usize,f64,usize)>,
    pub max_lag_excess: f64,
    pub ascii_text_fraction: f64,
    pub markup_byte_fraction: f64,
}
fn ratio(a:usize,b:usize)->f64 { if b==0 {0.0} else {a as f64/b as f64} }
fn entropy(counts:&[u64],n:u64)->f64 {
    if n==0 {return 0.0}
    counts.iter().filter(|&&c|c!=0).map(|&c| {
        let p=c as f64/n as f64;
        -p*p.log2()
    }).sum()
}
fn sample_stride(n:usize)->usize { n.div_ceil(SAMPLE_WINDOWS).max(1) }
fn repeats(data:&[u8],k:usize)->(f64,usize) {
    if data.len()<k {return (0.0,0)}
    let count=data.len()-k+1;
    let mut seen=HashSet::with_capacity(count.min(SAMPLE_WINDOWS));
    let mut total=0usize;
    for i in (0..count).step_by(sample_stride(count)) {
        // Exact keys for k<=8; no hash-only equality.
        let mut v=0u64;
        for &b in &data[i..i+k] {v=(v<<8)|u64::from(b);}
        seen.insert(v);
        total+=1;
    }
    (ratio(total-seen.len(),total),total)
}
pub fn analyze(data:&[u8])->Fingerprint {
    let n=data.len();
    let mut counts=[0u64;256];
    let mut prev_counts=[0u64;256];
    let mut next_counts=[0u64;256];
    let mut pairs=vec![0u64;65536];
    let (mut adjacent,mut longest,mut run,mut text,mut markup)=(0usize,0usize,0usize,0usize,0usize);
    for (i,&b) in data.iter().enumerate() {
        counts[b as usize]+=1;
        if b.is_ascii_graphic() || matches!(b,b' '|b'\n'|b'\r'|b'\t') {text+=1;}
        if matches!(b,b'<'|b'>'|b'='|b'/'|b'{'|b'}'|b'['|b']') {markup+=1;}
        if i>0 {
            let a=data[i-1];
            pairs[a as usize*256+b as usize]+=1;
            prev_counts[a as usize]+=1;
            next_counts[b as usize]+=1;
            if a==b {adjacent+=1;run+=1;} else {run=1;}
        } else {run=1;}
        longest=longest.max(run);
    }
    let entropy0=entropy(&counts,n as u64);
    let transitions=n.saturating_sub(1) as u64;
    let entropy1=(entropy(&pairs,transitions)-entropy(&prev_counts,transitions)).max(0.0);
    // Compare the same sample population: only next-byte marginal counts.
    let context_gain=(entropy(&next_counts,transitions)-entropy1).max(0.0);
    let collision_baseline=if n==0 {0.0} else {counts.iter().map(|&c| {let p=c as f64/n as f64;p*p}).sum()};
    let (repeated4,windows4)=repeats(data,4);
    let (repeated8,windows8)=repeats(data,8);
    let lag_matches:Vec<_>=LAGS.into_iter().filter(|&lag|lag<n).map(|lag|{
        let count=n-lag;
        let (mut hits,mut total)=(0usize,0usize);
        for i in (0..count).step_by(sample_stride(count)) {
            hits+=usize::from(data[i]==data[i+lag]);total+=1;
        }
        (lag,ratio(hits,total),total)
    }).collect();
    let max_lag_excess=lag_matches.iter().filter(|(lag,_,_)|*lag>1)
        .map(|&(_,p,_)|(p-collision_baseline).max(0.0)).fold(0.0,f64::max);
    Fingerprint {bytes:n,distinct_bytes:counts.iter().filter(|&&c|c!=0).count(),entropy0,entropy1,context_gain,
        collision_baseline,adjacent_equal:ratio(adjacent,n.saturating_sub(1)),longest_run:longest,
        repeated4,repeated8,windows4,windows8,lag_matches,max_lag_excess,
        ascii_text_fraction:ratio(text,n),markup_byte_fraction:ratio(markup,n)}
}

#[derive(Debug,Clone)]
pub struct Priority {pub name:String,pub score:f64,pub basis:&'static str}
/// Untrained, dimensionless scores, only for ordering experiments.
/// Unknown families remain eligible. No thresholds or hard exclusions.
pub fn rank(f:&Fingerprint,names:&[&str])->Vec<Priority> {
    let skew=(1.0-f.entropy0/8.0).clamp(0.0,1.0);
    let context=(f.context_gain/8.0).clamp(0.0,1.0);
    let run=(f.adjacent_equal-f.collision_baseline).max(0.0);
    let repetition=(f.repeated4+f.repeated8)/2.0;
    let mut result:Vec<_>=names.iter().map(|&name|{
        let (score,basis)=match name {
            "rle"|"rle90"|"packbits" => (run,"excess adjacent equality"),
            "delta" => (f.max_lag_excess,"lag-equality proxy; not a measured residual entropy"),
            "huffman"|"range" => (skew,"marginal byte distribution"),
            "bwt"|"mtf"|"bzip2"|"zoo-bsc" => ((context+repetition)/2.0,"short context and repeated windows"),
            "zoo-ppmd8"|"zoo-cmix-tiny"|"zoo-cmix-medium"|"zoo-zpaq" => ((skew+context+repetition)/3.0,"skew, context and repeated windows"),
            "lzma"|"lzma2"|"xz"|"lz4"|"lz4-frame"|"lzss"|"lzw"|"lzo"|"lzf"|"snappy"|"zstd"|"brotli"|"gzip"|"zlib"|"deflate" => (repetition,"repeated windows proxy"),
            _ => (0.0,"unclassified; still eligible")
        };
        Priority{name:name.into(),score,basis}
    }).collect();
    result.sort_by(|a,b|b.score.total_cmp(&a.score).then(a.name.cmp(&b.name)));
    result
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test] fn empty_and_single() {
        for data in [&b""[..],&b"x"[..]] {
            let f=analyze(data);
            assert_eq!(f.entropy0,0.0);assert_eq!(f.entropy1,0.0);
            assert_eq!(f.context_gain,0.0);assert_eq!(f.windows8,0);
        }
    }
    #[test] fn alternating() {
        let data=b"ab".repeat(1000);
        let f=analyze(&data);
        assert!((f.entropy0-1.0).abs()<1e-10);
        assert!(f.entropy1<1e-10);
        assert_eq!(f.adjacent_equal,0.0);
        assert!(f.context_gain>0.99);
        assert!(f.repeated8>0.99);
        assert!((f.max_lag_excess-0.5).abs()<1e-10);
    }
    #[test] fn repeated_byte() {
        let f=analyze(&[0;100]);
        assert_eq!(f.longest_run,100);assert_eq!(f.adjacent_equal,1.0);
        assert_eq!(f.collision_baseline,1.0);
        assert!(f.repeated4>0.98);
    }
    #[test] fn every_candidate_retained() {
        let f=analyze(b"hello hello");
        assert_eq!(rank(&f,&["unknown","rle","zoo-ppmd8"]).len(),3);
    }
}
