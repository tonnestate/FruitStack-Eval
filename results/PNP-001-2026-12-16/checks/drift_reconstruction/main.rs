// Tables are indexed by coordinates in a certified affine kernel basis.
// shortcut: explicit tables cost O(2^k), replace with certified symbolic tables for large k.
fn reconstruct(k: usize, base: bool, deriv: &[Vec<bool>]) -> Result<Vec<bool>, &'static str> {
    let size = 1usize.checked_shl(k as u32).ok_or("dimension too large")?;
    if deriv.len() != k || deriv.iter().any(|d| d.len() != size) { return Err("invalid table shape"); }
    let mut value = vec![false; size]; value[0] = base;
    for x in 1..size {
        let i = x.trailing_zeros() as usize;
        let prev = x ^ (1 << i);
        value[x] = value[prev] ^ deriv[i][prev];
    }
    for x in 0..size { for (i, d) in deriv.iter().enumerate() {
        if value[x] ^ value[x ^ (1 << i)] != d[x] { return Err("inconsistent derivative tables"); }
    } }
    Ok(value)
}

fn main() {
    let k = 10; let size = 1 << k;
    let original: Vec<_> = (0usize..size).map(|x| (x & 3 == 3) ^ (x & 12 == 12)).collect();
    let derivatives: Vec<Vec<_>> = (0..k).map(|i| (0..size).map(|x| original[x] ^ original[x ^ (1 << i)]).collect()).collect();
    let now = std::time::Instant::now();
    assert_eq!(reconstruct(k, original[0], &derivatives).unwrap(), original);
    println!("k={k} states={size} table_bits={} reconstruction_and_check_us={}", k*size, now.elapsed().as_micros());
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn all_three_variable_functions_and_corruptions() {
        for f in 0u32..256 {
            let table: Vec<_> = (0..8).map(|x| (f >> x) & 1 != 0).collect();
            let mut d: Vec<Vec<bool>> = (0..3).map(|i| (0..8).map(|x| table[x] ^ table[x ^ (1 << i)]).collect()).collect();
            assert_eq!(reconstruct(3, table[0], &d).unwrap(), table);
            let complement: Vec<_> = table.iter().map(|&v| !v).collect();
            assert_eq!(reconstruct(3, !table[0], &d).unwrap(), complement);
            d[0][0] ^= true;
            assert!(reconstruct(3, table[0], &d).is_err());
        }
        assert_eq!(reconstruct(0, true, &[]).unwrap(), vec![true]);
        assert!(reconstruct(1, false, &[]).is_err());
    }
}
