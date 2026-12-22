mod frb_generated; /* AUTO INJECTED BY flutter_rust_bridge. This line may not be accurate, and you can change it according to your needs. */
// SafeCrypt: age-based encryption for everyone.
// Copyright (C) 2026 SafeCrypt contributors
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with this program. If not, see <https://www.gnu.org/licenses/>.

pub mod api;
pub mod error;
pub mod strength;

use age::armor::{ArmoredReader, ArmoredWriter, Format};
use age::secrecy::{ExposeSecret, Secret, SecretString};
use age::{Decryptor, Encryptor};
use error::CoreError;
use std::io::{Read, Write};

pub type Result<T> = std::result::Result<T, CoreError>;

fn secret_string(p: &[u8]) -> SecretString {
    SecretString::new(String::from_utf8_lossy(p).into_owned())
}

fn io(e: std::io::Error) -> CoreError {
    CoreError::Io(e.to_string())
}

/// Encrypt a file with a passphrase (the default UX path).
/// Output is ASCII-armored so it travels anywhere as text.
pub fn encrypt_file(input: &str, output: &str, pass: &[u8]) -> Result<()> {
    let encryptor = Encryptor::with_user_passphrase(secret_string(pass));
    let file = std::fs::File::create(output).map_err(|e| CoreError::Io(e.to_string()))?;
    let mut armor = ArmoredWriter::wrap_output(file, Format::AsciiArmor).map_err(io)?;
    let mut writer = encryptor.wrap_output(&mut armor)?;
    let mut reader = std::fs::File::open(input).map_err(|e| CoreError::Io(e.to_string()))?;
    std::io::copy(&mut reader, &mut writer).map_err(io)?;
    writer.finish().map_err(io)?;
    armor.finish().map_err(io)?;
    Ok(())
}

/// Decrypt a file with a passphrase. Wrong passphrase => CoreError::BadPassphrase.
pub fn decrypt_file(input: &str, output: &str, pass: &[u8]) -> Result<()> {
    let file = std::fs::File::open(input).map_err(|e| CoreError::Io(e.to_string()))?;
    let decryptor = match Decryptor::new(ArmoredReader::new(file))? {
        Decryptor::Passphrase(d) => d,
        _ => return Err(CoreError::BadPassphrase),
    };
    let mut reader = decryptor.decrypt(&secret_string(pass), None)?;
    let mut writer = std::fs::File::create(output).map_err(|e| CoreError::Io(e.to_string()))?;
    std::io::copy(&mut reader, &mut writer).map_err(io)?;
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn roundtrip() {
        let dir = std::env::temp_dir();
        let src = dir.join("safecrypt-test-src.txt");
        let enc = dir.join("safecrypt-test-src.txt.age");
        let dec = dir.join("safecrypt-test-src-dec.txt");
        std::fs::write(&src, b"hello safecrypt").unwrap();
        encrypt_file(src.to_str().unwrap(), enc.to_str().unwrap(), b"correct horse").unwrap();
        decrypt_file(enc.to_str().unwrap(), dec.to_str().unwrap(), b"correct horse").unwrap();
        assert_eq!(std::fs::read(&dec).unwrap(), b"hello safecrypt");
        // wrong passphrase fails
        assert!(decrypt_file(enc.to_str().unwrap(), dec.to_str().unwrap(), b"wrong").is_err());
        let _ = std::fs::remove_file(src);
        let _ = std::fs::remove_file(enc);
        let _ = std::fs::remove_file(dec);
    }
}
