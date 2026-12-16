// PNP-001 T359 — constructive key reconstruction vs enumeration (owner directive 2026-12-04).
// Reference instance: known-plaintext key recovery on a small, locally-keyed SPN block cipher.
// Synthetic data only; local keys only (AGENTS.md). No RustedDuck needed.
//
// Measures the honest cost decomposition of the search->decision self-reduction proven in
// lean/T359_ReconstructionOperator.lean:
//   T_reconstruct = (#key bits) * T_oracle + (#key bits) * T_verify
// The wrapper is LINEAR in the key length (exactly KEYBITS oracle calls); every bit of the
// exponential cost sits in the existence oracle = the decision problem. So reconstruction is NOT
// asymptotically cheaper than enumeration. We also measure the consistent-vs-unique threshold.

use std::time::Instant;

const KEYBITS: u32 = 20; // local key space 2^20; brute force is feasible and honest
const ROUNDS: usize = 4;

// A 4-bit S-box (AES-like: a nonlinear permutation of nibbles). The sole nonlinearity.
const SBOX: [u16; 16] = [0x6, 0xB, 0x5, 0x4, 0x2, 0xE, 0x7, 0xA, 0x9, 0xD, 0xF, 0xC, 0x3, 0x1, 0x0, 0x8];

#[inline]
fn sub16(x: u16) -> u16 {
    let mut y = 0u16;
    for n in 0..4 {
        let nib = (x >> (4 * n)) & 0xF;
        y |= SBOX[nib as usize] << (4 * n);
    }
    y
}

// A fixed bit permutation on 16 bits (linear diffusion layer, like ShiftRows/MixColumns).
#[inline]
fn permute16(x: u16) -> u16 {
    let mut y = 0u16;
    for i in 0..16u32 {
        let src = (x >> i) & 1;
        let dst = (5 * i + 3) % 16; // a fixed, invertible-enough spread for diffusion
        y |= (src << dst) as u16;
    }
    y
}

// Round subkey schedule from the master key: cheap, deterministic, key-dependent each round.
#[inline]
fn subkey(key: u32, r: usize) -> u16 {
    let k = key.rotate_left(7 * r as u32 + 1) ^ (0x9E37u32.wrapping_mul(r as u32 + 1));
    (k & 0xFFFF) as u16
}

// Forward SPN encryption: AddRoundKey -> SubBytes -> Permute, ROUNDS times, final key add.
fn encrypt(key: u32, pt: u16) -> u16 {
    let mut s = pt;
    for r in 0..ROUNDS {
        s ^= subkey(key, r);
        s = sub16(s);
        s = permute16(s);
    }
    s ^ subkey(key, ROUNDS)
}

// §1 verifier: consistency with all pairs. One evaluation per pair — cheap (the "easy direction").
#[inline]
fn consistent(key: u32, pairs: &[(u16, u16)]) -> bool {
    pairs.iter().all(|&(p, c)| encrypt(key, p) == c)
}

// Existence oracle: does some key whose low `fixed` bits equal `prefix` satisfy all pairs?
// Brute forces the KEYBITS-fixed free bits. Returns (exists, keys_examined).
fn exists_completion(prefix: u32, fixed: u32, pairs: &[(u16, u16)]) -> (bool, u64) {
    let free = KEYBITS - fixed;
    let base = prefix & ((1u32 << fixed) - 1); // committed low bits
    let mut examined = 0u64;
    for hi in 0..(1u32 << free) {
        let key = base | (hi << fixed);
        examined += 1;
        if consistent(key, pairs) {
            return (true, examined);
        }
    }
    (false, examined)
}

// §3 reconstruct via prefix self-reduction: commit bits low->high, one oracle call per bit.
// Returns (recovered_key, oracle_calls, total_keys_examined).
fn reconstruct(pairs: &[(u16, u16)]) -> (u32, u32, u64) {
    let mut prefix = 0u32;
    let mut oracle_calls = 0u32;
    let mut total = 0u64;
    for bit in 0..KEYBITS {
        let fixed = bit + 1;
        // try committing this bit = 0
        let cand0 = prefix; // bit already 0
        let (ok0, ex0) = exists_completion(cand0, fixed, pairs);
        oracle_calls += 1;
        total += ex0;
        if ok0 {
            // keep bit = 0
        } else {
            // must be 1
            prefix |= 1u32 << bit;
            // (optional confirming call omitted: self-reduction needs only the ok0 query per bit)
        }
    }
    (prefix, oracle_calls, total)
}

// §4 count keys consistent with the given pairs (brute force over the whole local key space).
fn count_consistent(pairs: &[(u16, u16)]) -> u64 {
    let mut c = 0u64;
    for key in 0..(1u32 << KEYBITS) {
        if consistent(key, pairs) {
            c += 1;
        }
    }
    c
}

// Deterministic local PRNG (xorshift) seeded fixed — synthetic data, reproducible, no external keys.
struct Rng(u64);
impl Rng {
    fn next(&mut self) -> u64 {
        let mut x = self.0;
        x ^= x << 13;
        x ^= x >> 7;
        x ^= x << 17;
        self.0 = x;
        x
    }
    fn u16(&mut self) -> u16 {
        (self.next() & 0xFFFF) as u16
    }
    fn key(&mut self) -> u32 {
        (self.next() as u32) & ((1u32 << KEYBITS) - 1)
    }
}

fn main() {
    println!("# T359 — reconstruction vs enumeration on a {}-bit-key SPN (16-bit block, {} rounds)", KEYBITS, ROUNDS);
    println!("# local synthetic keys; oracle = brute force over free bits (the decision problem)");

    let mut rng = Rng(0xC0FFEE_1234_5678);

    // ---- §1 verification is cheap vs oracle is expensive ----
    let secret = rng.key();
    let pairs: Vec<(u16, u16)> = (0..3).map(|_| { let p = rng.u16(); (p, encrypt(secret, p)) }).collect();

    let t = Instant::now();
    for _ in 0..1000 { std::hint::black_box(consistent(std::hint::black_box(secret), &pairs)); }
    let verify_ns = t.elapsed().as_nanos() as f64 / 1000.0;
    println!("\n[verify]   one consistency check ~ {:.0} ns  (one forward evaluation per pair)", verify_ns);

    // ---- §3 self-reduction: linear #oracle-calls, exponential total work ----
    let t = Instant::now();
    let (rec, calls, total) = reconstruct(&pairs);
    let rec_ms = t.elapsed().as_secs_f64() * 1e3;
    let brute = 1u64 << KEYBITS;
    println!("\n[recover]  secret=0x{:05X}  recovered=0x{:05X}  consistent={}", secret, rec, consistent(rec, &pairs));
    println!("[recover]  oracle calls = {}  (= KEYBITS, LINEAR wrapper)", calls);
    println!("[recover]  total keys examined = {}  vs  pure enumeration 2^{} = {}", total, KEYBITS, brute);
    println!("[recover]  ratio self-reduction/enumeration = {:.3}x  ({:.1} ms)", total as f64 / brute as f64, rec_ms);
    println!("           => the exponential is NOT removed; it lives entirely inside the oracle.");

    // ---- §4 consistent-vs-unique threshold (information: KEYBITS / block_bits pairs) ----
    println!("\n[unique]   #pairs : #keys consistent  (block=16 bits, key={} bits)", KEYBITS);
    let secret2 = rng.key();
    let allp: Vec<(u16, u16)> = (0..4).map(|_| { let p = rng.u16(); (p, encrypt(secret2, p)) }).collect();
    for m in 1..=4usize {
        let cnt = count_consistent(&allp[..m]);
        let tag = if cnt == 1 { "UNIQUE" } else { "under-determined (many consistent keys)" };
        println!("           m={}  ({:>2} constraint bits): {:>6} keys  {}", m, 16 * m, cnt, tag);
    }
    let expected_unique = (KEYBITS as usize + 15) / 16;
    println!("           predicted uniqueness threshold ceil(key/block) = {} pair(s)", expected_unique);
}
