use std::collections::VecDeque;

type Triple = [usize; 3];

struct Decoder<'a> {
    n: usize, h: &'a [Triple], occ: Vec<Vec<usize>>,
    basis2: Option<Vec<Vec<u64>>>, basis3: Option<Vec<Vec<u8>>>,
}
impl<'a> Decoder<'a> {
    fn new(n: usize, h: &'a [Triple]) -> Self {
        let mut occ = vec![Vec::new(); n];
        for (k, t) in h.iter().enumerate() { for &i in t { occ[i].push(k); } }
        let mut d = Self { n, h, occ, basis2: None, basis3: None };
        // The reference overwrites repeated coefficients but substitutes each occurrence.
        if h.iter().all(|t| t[0] != t[1] && t[0] != t[2] && t[1] != t[2]) {
            let empty = vec![None; n];
            let (a, consistent) = d.eliminate2(d.raw2(&empty));
            if consistent { d.basis2 = Some(a); }
            let (a, consistent) = d.eliminate3(d.raw3(&empty));
            if consistent { d.basis3 = Some(a); }
        }
        d
    }
    fn propagate(&self, mut v: Vec<Option<i32>>) -> Result<Vec<Option<i32>>, ()> {
        let mut queue: VecDeque<usize> = (0..self.h.len()).collect();
        loop {
            while let Some(k) = queue.pop_front() {
                let t = self.h[k];
                let ones = t.iter().filter(|&&i| v[i] == Some(1)).count();
                let free: Vec<_> = t.iter().copied().filter(|&i| v[i].is_none()).collect();
                if ones > 1 || (ones == 0 && free.is_empty()) { return Err(()); }
                let forced = if ones == 1 { Some(0) } else if free.len() == 1 { Some(1) } else { None };
                if let Some(b) = forced { for i in free { if v[i].is_none() {
                    v[i] = Some(b); queue.extend(&self.occ[i]);
                } } }
            }
            let mut changed = false;
            for p in [2u8, 3] {
                let equations = if p == 2 { self.rref2(&v) } else { self.rref3(&v) };
                for (sup, rhs) in equations {
                    if sup.len() > 4 { continue; }
                    let mut first: Option<u32> = None;
                    let mut same = (1u32 << sup.len()) - 1;
                    for mask in 0..1u32 << sup.len() {
                        let sum: u32 = sup.iter().enumerate().map(|(k, &(_, c))| c as u32 * ((mask >> k) & 1)).sum();
                        if sum % p as u32 == rhs as u32 {
                            if let Some(f) = first { same &= !(f ^ mask); } else { first = Some(mask); }
                        }
                    }
                    let Some(first) = first else { return Err(()); };
                    for (k, &(i, _)) in sup.iter().enumerate() {
                        if same & (1 << k) != 0 && v[i].is_none() {
                            v[i] = Some(((first >> k) & 1) as i32);
                            changed = true;
                            queue.extend(&self.occ[i]);
                        }
                    }
                }
            }
            if !changed { return Ok(v); }
        }
    }
    fn raw2(&self, v: &[Option<i32>]) -> Vec<Vec<u64>> {
        let n = self.n;
        let words = (n + 1 + 63) / 64;
        let mut a = Vec::with_capacity(self.h.len());
        for t in self.h {
            let mut row = vec![0u64; words];
            let mut rhs = 1;
            for &i in t { if let Some(b) = v[i] { rhs ^= b as u8; } else { row[i / 64] |= 1 << (i % 64); } }
            if rhs != 0 { row[n / 64] |= 1 << (n % 64); }
            a.push(row);
        }
        a
    }
    fn eliminate2(&self, mut a: Vec<Vec<u64>>) -> (Vec<Vec<u64>>, bool) {
        let n = self.n;
        let words = (n + 1 + 63) / 64;
        let mut r = 0;
        for c in 0..n {
            let Some(pv) = (r..a.len()).find(|&i| a[i][c / 64] & (1 << (c % 64)) != 0) else { continue };
            a.swap(r, pv);
            let pivot = a[r].clone();
            for (i, row) in a.iter_mut().enumerate() { if i != r && row[c / 64] & (1 << (c % 64)) != 0 {
                for w in c / 64..words { row[w] ^= pivot[w]; }
            } }
            r += 1;
        }
        let consistent = a[r..].iter().all(|row| row[n / 64] & (1 << (n % 64)) == 0);
        a.truncate(r);
        (a, consistent)
    }
    fn rref2(&self, v: &[Option<i32>]) -> Vec<(Vec<(usize, u8)>, u8)> {
        let n = self.n;
        let a = if let Some(basis) = &self.basis2 {
            let mut rows = basis.clone();
            for row in &mut rows { for (i, value) in v.iter().enumerate() {
                if let Some(b) = value {
                    let mask = 1u64 << (i % 64);
                    if row[i / 64] & mask != 0 {
                        row[i / 64] ^= mask;
                        if *b == 1 { row[n / 64] ^= 1 << (n % 64); }
                    }
                }
            } }
            let (rows, consistent) = self.eliminate2(rows);
            // Inconsistent systems need the reference's original row order and truncation.
            if consistent { rows } else { self.eliminate2(self.raw2(v)).0 }
        } else { self.eliminate2(self.raw2(v)).0 };
        a.into_iter().map(|row| {
            let sup = (0..n).filter(|&i| row[i / 64] & (1 << (i % 64)) != 0).map(|i| (i, 1)).collect();
            (sup, ((row[n / 64] >> (n % 64)) & 1) as u8)
        }).collect()
    }
    fn raw3(&self, v: &[Option<i32>]) -> Vec<Vec<u8>> {
        let n = self.n;
        let mut a = Vec::with_capacity(self.h.len());
        for t in self.h {
            let mut row = vec![0u8; n + 1];
            let mut rhs = 1i32;
            for &i in t { if let Some(b) = v[i] { rhs -= b; } else { row[i] = 1; } }
            row[n] = rhs.rem_euclid(3) as u8;
            a.push(row);
        }
        a
    }
    fn eliminate3(&self, mut a: Vec<Vec<u8>>) -> (Vec<Vec<u8>>, bool) {
        let n = self.n;
        let mut r = 0;
        for c in 0..n {
            let Some(pv) = (r..a.len()).find(|&i| a[i][c] != 0) else { continue };
            a.swap(r, pv);
            if a[r][c] == 2 { for x in &mut a[r][c..] { *x = (*x * 2) % 3; } }
            let pivot = a[r].clone();
            for (i, row) in a.iter_mut().enumerate() { if i != r && row[c] != 0 {
                let f = row[c];
                for j in c..=n { row[j] = (row[j] + 6 - f * pivot[j]) % 3; }
            } }
            r += 1;
        }
        let consistent = a[r..].iter().all(|row| row[n] == 0);
        a.truncate(r);
        (a, consistent)
    }
    fn rref3(&self, v: &[Option<i32>]) -> Vec<(Vec<(usize, u8)>, u8)> {
        let n = self.n;
        let a = if let Some(basis) = &self.basis3 {
            let mut rows = basis.clone();
            for row in &mut rows { for (i, value) in v.iter().enumerate() {
                if let Some(b) = value {
                    row[n] = (row[n] + 3 - row[i] * *b as u8) % 3;
                    row[i] = 0;
                }
            } }
            let (rows, consistent) = self.eliminate3(rows);
            if consistent { rows } else { self.eliminate3(self.raw3(v)).0 }
        } else { self.eliminate3(self.raw3(v)).0 };
        a.into_iter().map(|row| ((0..n).filter(|&i| row[i] != 0).map(|i| (i, row[i])).collect(), row[n])).collect()
    }
}
fn sac(n: usize, h: &[Triple], mut v: Vec<Option<i32>>) -> Result<Vec<Option<i32>>, ()> {
    let d = Decoder::new(n, h);
    loop {
        v = d.propagate(v)?;
        let mut changed = false;
        for i in 0..n { if v[i].is_none() {
            let mut ok = [false; 2];
            for b in 0..2 { let mut w = v.clone(); w[i] = Some(b as i32); ok[b] = d.propagate(w).is_ok(); }
            match ok { [false, false] => return Err(()), [true, false] => { v[i] = Some(0); changed = true; },
                [false, true] => { v[i] = Some(1); changed = true; }, _ => {} }
        } }
        if !changed { return Ok(v); }
    }
}
fn main() {
    let f = std::env::args().nth(1).expect("usage: sacfast FILE");
    let s = std::fs::read_to_string(&f).expect("read input");
    let h: Vec<Triple> = s.lines().filter(|l| !l.trim().is_empty()).map(|l| {
        let v: Vec<usize> = l.split_whitespace().map(|x| x.parse().unwrap()).collect();
        let mut t = [v[0], v[1], v[2]]; t.sort_unstable(); t
    }).collect();
    let n = h.iter().flatten().max().unwrap() + 1;
    match sac(n, &h, vec![None; n]) {
        Err(()) => println!("{f}: REFUTED at root by SAC+F2/F3 (n={n})"),
        Ok(v) => println!("{f}: root SAC fixed {}/{n}; not refuted", v.iter().filter(|x| x.is_some()).count()),
    }
}
