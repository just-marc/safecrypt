use thiserror::Error;

#[derive(Debug, Error)]
pub enum CoreError {
    #[error("wrong passphrase or not a SafeCrypt file")]
    BadPassphrase,
    #[error("I/O error: {0}")]
    Io(String),
    #[error("age header error: {0}")]
    Encrypt(#[from] age::EncryptError),
    #[error("age error: {0}")]
    Decrypt(#[from] age::DecryptError),
    #[error("{0}")]
    Other(String),
}
