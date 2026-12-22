/// Strength hint for the UI meter. 0..=4, purely local heuristic.
pub fn passphrase_strength(p: &[u8]) -> u8 {
    let len = p.len();
    let classes = [
        p.iter().any(|b| b.is_ascii_lowercase()),
        p.iter().any(|b| b.is_ascii_uppercase()),
        p.iter().any(|b| b.is_ascii_digit()),
        p.iter().any(|b| !b.is_ascii_alphanumeric()),
    ]
    .iter()
    .filter(|b| **b)
    .count() as u8;
    match (len, classes) {
        (l, _) if l >= 16 && classes >= 3 => 4,
        (l, _) if l >= 12 && classes >= 2 => 3,
        (l, c) if l >= 8 && c >= 2 => 2,
        (l, _) if l >= 6 => 1,
        _ => 0,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn weak_and_strong() {
        assert_eq!(passphrase_strength(b"abc"), 0);
        assert_eq!(passphrase_strength(b"password"), 1);
        assert!(passphrase_strength(b"C0rrect-Horse-Battery") >= 3);
    }
}
