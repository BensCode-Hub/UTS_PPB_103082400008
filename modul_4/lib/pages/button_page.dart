import 'package:flutter/material.dart';

import '../contoh.dart';

final List<Contoh> buttonContoh = [
  Contoh(
    'ElevatedButton',
    ElevatedButton(
      onPressed: () {
        debugPrint('Tombol ditekan');
      },
      child: const Text('Klik Saya'),
    ),
  ),
  Contoh(
    'TextButton',
    TextButton(
      onPressed: () {
        debugPrint('TextButton ditekan');
      },
      child: const Text('Text Button'),
    ),
  ),
  Contoh(
    'OutlinedButton',
    OutlinedButton(
      onPressed: () {
        debugPrint('OutlinedButton ditekan');
      },
      child: const Text('Outlined Button'),
    ),
  ),
  Contoh(
    'Tombol dengan Ikon',
    ElevatedButton.icon(
      onPressed: () {
        debugPrint('Tombol dengan ikon ditekan');
      },
      icon: const Icon(Icons.send),
      label: const Text('Kirim'),
    ),
  ),
  Contoh(
    'Style Tombol',
    ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: const Text('Custom Button'),
    ),
  ),
];
