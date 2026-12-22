# SafeCrypt implementation plan

Status as of 2026-12-22: Rust core (`core/`) does passphrase encrypt/decrypt via age
with FFI bindings; the Flutter app builds and runs on Linux desktop and encrypts /
decrypts through Rust (verified by tests). Other platforms not yet verified.

Decision: keep the Rust crate at `core/` (not `app/rust/`) and point
`flutter_rust_bridge_codegen integrate` at it.

## Phase 1 — Make the app build and run on a device — DESKTOP DONE
1. [x] Run `flutter_rust_bridge_codegen integrate` in `app/`, pointing at `core/`:
   `--rust-crate-dir ../core --rust-crate-name safecrypt_core --no-integration-test`.
   Created `app/rust_builder/` (Cargokit); Linux/Android point at `../../../core`.
   Added `crate-type = ["cdylib", "staticlib", "rlib"]` to `core/Cargo.toml`.
2. [x] `safecrypt_core` added to `app/pubspec.yaml` (path: rust_builder).
3. [x] Linux build: fixed the link failure. Cargokit derives the artifact name
   from the crate **package** name (`lib$packageName.so`) while cargo names the
   lib after `[lib]`; renaming the package `safecrypt-core` -> `safecrypt_core`
   in `core/Cargo.toml` made `libsafecrypt_core.so` match, so Cargokit copies it
   into the bundle. `flutter build linux --debug` succeeds, `flutter run -d linux`
   launches.
4. [ ] Android emulator, iOS/macOS on a Mac, Windows (not possible on this box).
5. [x] Dart -> Rust roundtrip test: `app/test/rust_roundtrip_test.dart`
   (encrypt/decrypt a temp file, wrong passphrase -> `SafeCryptError`).
   Run after `flutter build linux --debug`:
   `FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR=build/linux/x64/debug/bundle/lib flutter test`.

## Phase 2 — Finish passphrase UX (the default path)
6. Replace the two path text fields with a file picker (`file_selector` /
   `file_picker`, cross-platform).
7. Auto-suggest output name (`<name>.age`) and refuse to overwrite without asking.
8. Error handling: map `SafeCryptError` variants to short non-technical copy;
   confirm-before-decrypt when the file isn't a SafeCrypt file.
9. Passphrase entry: show/hide toggle, strength bar (already in API), clear
   warning if strength < 2 but allow proceeding.
10. Progress for large files (optional byte counters from `core`).

## Phase 3 — Keys screen (advanced path)
11. In `core`: add x25519 identity support (age `x25519::Identity` /
    `Recipient`), file-based key storage under the OS app-data dir, and
    `encrypt_to_key` / `decrypt_with_key`.
12. Expose via `api.rs` (generate key, import key, list keys).
13. In `app`: Keys tab — create key (show public key + copy), import, pick
    recipient when encrypting, pick identity when decrypting.
14. Secure the private key at rest: OS keychain/keystore where available
    (`flutter_secure_storage`); never log passphrases or key material.

## Phase 4 — Hardening and release
15. Audit `core` error paths: no passphrase in error strings, zeroize secrets
    (`zeroize` crate on passphrase buffers).
16. Fuzz / property tests for decrypt on malformed input.
17. README (build instructions, GPL-3.0-or-later, security notes).
18. CI: `cargo test`, `cargo clippy`, `flutter test`, `flutter analyze` on Linux.
19. Build artifacts: Linux AppImage, Android APK/AAB, iOS, macOS, Windows.
20. License audit of dependencies (all GPLv3-compatible).
