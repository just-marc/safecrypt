# SafeCrypt

Simple, private file encryption built on [age](https://age-encryption.org).

SafeCrypt is a cross-platform encryption and decryption tool for people who
aren't technical. It runs on Linux, macOS, Windows, Android, iOS and iPadOS,
with the same interface everywhere.

## Why SafeCrypt

- **age encryption** — all encryption and decryption goes through the age
  format, a modern, auditable standard.
- **Uniform UI** — one Flutter interface on every OS and device.
- **Memory safe** — written in Rust (core) and Dart (UI).
- **Open source** — GPL-3.0-or-later; every derivative is free too.
- **Works offline** — needs no internet connection.
- **No data collection** — SafeCrypt does not collect any personal information.
- **Security first** — encryption happens in Rust; the UI never sees your files
  except to pass them through.

## Current status

Passphrase encryption and decryption work end to end on Linux desktop: the
Flutter app calls the Rust core through `flutter_rust_bridge`. The Android,
iOS, macOS and Windows builds have not been verified yet. The Keys screen
(age identities) is planned; see [`docs/plan.md`](docs/plan.md).

## Repository layout

```
core/                 Rust core: age encryption/decryption, strength meter,
                      and the FFI API exposed to the app
core/src/api.rs       Functions exported to Flutter: encrypt, decrypt, strength
app/                  Flutter application (uniform UI for all platforms)
app/lib/main.dart     App entry point and Encrypt/Decrypt screen
app/rust_builder/     Cargokit integration that builds core/ for each platform
app/test/             Widget test and Dart -> Rust roundtrip tests
docs/plan.md          Implementation plan and status
project-goal-and-requirements.md
LICENSE               GNU General Public License v3.0
```

## Requirements

- Rust (stable) and Cargo
- Flutter (stable) with the platform toolchain you are targeting
- Linux desktop: Clang, CMake, Ninja, GTK 3 development libraries
- For regenerating FFI bindings: `flutter_rust_bridge_codegen` 2.13.0

## Build and run

```sh
cd app
flutter pub get
flutter build linux --debug
flutter run -d linux
```

`flutter build` calls Cargokit, which builds the Rust core at `core/` and
bundles `libsafecrypt_core.so` with the app.

## Tests

```sh
# Rust core
cd core && cargo test

# Flutter widget test + analyze
cd app && flutter analyze && flutter test

# Dart -> Rust roundtrip tests (need the built native library)
cd app
flutter build linux --debug
FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR=build/linux/x64/debug/bundle/lib \
  flutter test
```

The `FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR` variable tells
`flutter_rust_bridge` where to find `libsafecrypt_core.so` when running tests
outside a bundled app.

## Regenerating FFI bindings

After changing the API in `core/src/api.rs`:

```sh
flutter_rust_bridge_codegen generate \
  --rust-input crate::api \
  --dart-output app/lib/src/rust \
  --rust-root core
```

Run from the repository root. The codegen binary is usually at
`~/.cargo/bin/flutter_rust_bridge_codegen`.

## How SafeCrypt uses age

- Passphrase encryption uses age's scrypt recipient
  (`age::Encryptor::with_user_passphrase`).
- Output is age's standard binary format; files can be decrypted with the
  official `age` tool using the same passphrase.
- A wrong passphrase or a non-SafeCrypt file produces a single clear error
  instead of a stack trace.

## Security notes

- Passphrases are passed to the Rust core and used to derive keys with age's
  scrypt recipient; they are not logged or stored.
- The app makes no network requests and collects no telemetry or personal
  information.
- Passphrase strength is shown as a 0–4 bar; weak passphrases are allowed but
  discouraged.
- Private keys (when the Keys screen lands) are intended to be stored in the OS
  keychain/keystore.

## License

SafeCrypt is free software: you can redistribute it and/or modify it under the
terms of the GNU General Public License as published by the Free Software
Foundation, either version 3 of the License, or (at your option) any later
version.

This program is distributed in the hope that it will be useful, but WITHOUT ANY
WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A
PARTICULAR PURPOSE. See the [`LICENSE`](LICENSE) file for the full text.
