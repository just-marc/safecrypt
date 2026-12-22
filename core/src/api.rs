use crate::{decrypt_file as core_decrypt, encrypt_file as core_encrypt, strength::passphrase_strength};

#[derive(Debug)]
pub enum SafeCryptError {
    BadPassphrase,
    Io(String),
    Age(String),
}

impl std::fmt::Display for SafeCryptError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        match self {
            SafeCryptError::BadPassphrase => write!(f, "wrong passphrase or not a SafeCrypt file"),
            SafeCryptError::Io(e) => write!(f, "I/O error: {e}"),
            SafeCryptError::Age(e) => write!(f, "age error: {e}"),
        }
    }
}

impl std::error::Error for SafeCryptError {}

impl From<crate::CoreError> for SafeCryptError {
    fn from(e: crate::CoreError) -> Self {
        match e {
            crate::CoreError::BadPassphrase => SafeCryptError::BadPassphrase,
            crate::CoreError::Io(s) => SafeCryptError::Io(s),
            other => SafeCryptError::Age(other.to_string()),
        }
    }
}

pub fn encrypt(input: String, output: String, passphrase: String) -> Result<(), SafeCryptError> {
    core_encrypt(&input, &output, passphrase.as_bytes()).map_err(Into::into)
}

pub fn decrypt(input: String, output: String, passphrase: String) -> Result<(), SafeCryptError> {
    core_decrypt(&input, &output, passphrase.as_bytes()).map_err(Into::into)
}

pub fn strength(passphrase: String) -> u8 {
    passphrase_strength(passphrase.as_bytes())
}