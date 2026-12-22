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

import 'package:material_ui/material_ui.dart';

import 'src/rust/api.dart' as rust;
import 'src/rust/frb_generated.dart';

Future<void> main() async {
  await RustLib.init();
  runApp(const SafeCryptApp());
}

/// Three states only, per the design principle: Encrypt, Decrypt, Keys.
class SafeCryptApp extends StatelessWidget {
  const SafeCryptApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SafeCrypt',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _passController = TextEditingController();
  final _inputController = TextEditingController();
  final _outputController = TextEditingController();
  bool _busy = false;
  String _status = '';
  int _strength = 0;

  Future<void> _run(bool encrypt) async {
    setState(() {
      _busy = true;
      _status = '';
    });
    try {
      if (encrypt) {
        await rust.encrypt(
          input: _inputController.text,
          output: _outputController.text,
          passphrase: _passController.text,
        );
      } else {
        await rust.decrypt(
          input: _inputController.text,
          output: _outputController.text,
          passphrase: _passController.text,
        );
      }
      setState(() => _status = encrypt ? 'Encrypted.' : 'Decrypted.');
    } on rust.SafeCryptError catch (e) {
      final msg = switch (e) {
        rust.SafeCryptError_BadPassphrase() =>
          'Wrong passphrase or not a SafeCrypt file.',
        rust.SafeCryptError_Io(:final field0) => 'File error: $field0',
        rust.SafeCryptError_Age(:final field0) => 'Encryption error: $field0',
      };
      setState(() => _status = msg);
    } catch (e) {
      setState(() => _status = 'Unexpected error: $e');
    } finally {
      setState(() => _busy = false);
    }
  }

  Future<void> _onPassChanged(String value) async {
    final s = await rust.strength(passphrase: value);
    if (mounted) setState(() => _strength = s);
  }

  @override
  void dispose() {
    _passController.dispose();
    _inputController.dispose();
    _outputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SafeCrypt')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _inputController,
                  decoration: const InputDecoration(
                    labelText: 'File to encrypt/decrypt',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _outputController,
                  decoration: const InputDecoration(
                    labelText: 'Output file',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _passController,
                  obscureText: true,
                  onChanged: _onPassChanged,
                  decoration: const InputDecoration(
                    labelText: 'Passphrase',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: _strength / 4,
                  backgroundColor: Colors.grey.shade300,
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: _busy ? null : () => _run(true),
                  icon: const Icon(Icons.lock),
                  label: const Text('Encrypt'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _busy ? null : () => _run(false),
                  icon: const Icon(Icons.lock_open),
                  label: const Text('Decrypt'),
                ),
                if (_busy) ...[
                  const SizedBox(height: 24),
                  const LinearProgressIndicator(),
                ],
                if (_status.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(_status, textAlign: TextAlign.center),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
