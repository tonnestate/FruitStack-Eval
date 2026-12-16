// Independent finite checks against the original integer Exact-One relation.
fn main() {
    let pairs: Vec<_> = (0..4).flat_map(|a| (a + 1..4).map(move |b| (a, b))).collect();
    let mut checked = 0;
    for &(a, b) in &pairs {
        for &(c, d) in &pairs {
            for mask in 0..16 {
                let bit = |i| (mask >> i) & 1;
                let (s, t) = (bit(a) + bit(b), bit(c) + bit(d));
                let projection = s == t && s <= 1;
                let original = (0..=1).any(|u| u + bit(a) + bit(b) == 1 && u + bit(c) + bit(d) == 1);
                assert_eq!(projection, original);
                if projection {
                    let u = 1 - s;
                    assert!(u + bit(a) + bit(b) == 1 && u + bit(c) + bit(d) == 1);
                }
                checked += 1;
            }
        }
    }
    for a in 0i32..3 {
        for b in 0i32..3 {
            let third = (1 - a - b).rem_euclid(3);
            let colour = (a + 2 * b).rem_euclid(3);
            let q = (b - 2 * colour * (colour - 1)).rem_euclid(3);
            let exact = [a, b, third].iter().all(|&x| x <= 1) && a + b + third == 1;
            assert_eq!(q == 0, exact);
        }
    }
    let mut transforms = 0;
    for h0 in 0i32..3 { for h1 in 0i32..3 { for h2 in 0i32..3 { for c in 0i32..3 {
        let b = (2 * c * (c - 1)).rem_euclid(3);
        let a = (c - 2 * b).rem_euclid(3);
        let third = (1 - a - b).rem_euclid(3);
        let original = (h0 * a + h1 * b + h2 * third).rem_euclid(3);
        let polynomial = (h2 + (2 * h0 + h1) * c + (-h0 + 2 * h1 - h2) * c * c).rem_euclid(3);
        assert_eq!(original, polynomial);
        transforms += 1;
    }}}}
    println!("LOW: {checked} boundary/pair combinations; T357: 9 F3 states; transformed rows: {transforms}; all matched original relations");
}
