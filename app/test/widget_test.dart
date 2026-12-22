// SafeCrypt: age-based encryption for everyone.
// Copyright (C) 2026 SafeCrypt contributors
// SPDX-License-Identifier: GPL-3.0-or-later

import 'package:flutter_test/flutter_test.dart';
import 'package:safecrypt/main.dart';

void main() {
  testWidgets('home shows Encrypt and Decrypt', (tester) async {
    await tester.pumpWidget(const SafeCryptApp());
    expect(find.text('Encrypt'), findsOneWidget);
    expect(find.text('Decrypt'), findsOneWidget);
  });
}
