// SafeCrypt: age-based encryption for everyone.
// Copyright (C) 2026 SafeCrypt contributors
// SPDX-License-Identifier: GPL-3.0-or-later

// Requires the Rust library to be built and findable, e.g.:
//
//   flutter build linux --debug
//   FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR=build/linux/x64/debug/bundle/lib \
//     flutter test test/rust_roundtrip_test.dart

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:safecrypt/src/rust/api.dart';
import 'package:safecrypt/src/rust/frb_generated.dart';

void main() {
  setUpAll(() async {
    await RustLib.init();
  });

  test('encrypt then decrypt roundtrips through the Dart -> Rust path', () async {
    final dir = await Directory.systemTemp.createTemp('safecrypt_test_');
    try {
      final input = File('${dir.path}/plain.txt');
      final encrypted = File('${dir.path}/plain.txt.age');
      final decrypted = File('${dir.path}/plain.out');
      const text = 'hello SafeCrypt';
      await input.writeAsString(text);

      await encrypt(
        input: input.path,
        output: encrypted.path,
        passphrase: 'correct horse battery staple',
      );
      expect(await encrypted.exists(), isTrue);
      expect(await encrypted.readAsString(), isNot(contains(text)));

      await decrypt(
        input: encrypted.path,
        output: decrypted.path,
        passphrase: 'correct horse battery staple',
      );
      expect(await decrypted.readAsString(), text);
    } finally {
      await dir.delete(recursive: true);
    }
  });

  test('wrong passphrase surfaces a SafeCryptError', () async {
    final dir = await Directory.systemTemp.createTemp('safecrypt_test_');
    try {
      final input = File('${dir.path}/plain.txt');
      final encrypted = File('${dir.path}/plain.txt.age');
      final decrypted = File('${dir.path}/plain.out');
      await input.writeAsString('secret');

      await encrypt(
        input: input.path,
        output: encrypted.path,
        passphrase: 'right passphrase',
      );

      await expectLater(
        decrypt(
          input: encrypted.path,
          output: decrypted.path,
          passphrase: 'wrong passphrase',
        ),
        throwsA(isA<SafeCryptError>()),
      );
    } finally {
      await dir.delete(recursive: true);
    }
  });
}
