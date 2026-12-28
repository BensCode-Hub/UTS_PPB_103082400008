import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:modul_4/contoh.dart';
import 'package:modul_4/main.dart';

void main() {
  testWidgets('menu menampilkan semua topik', (tester) async {
    await tester.pumpWidget(const MyApp());
    for (final topik in daftarTopik.keys) {
      expect(find.text(topik), findsOneWidget);
    }
  });

  for (final contoh in daftarTopik.values.expand((e) => e)) {
    testWidgets(contoh.judul, (tester) async {
      await tester.pumpWidget(MaterialApp(home: ContohPage(contoh: contoh)));

      final error = tester.takeException();
      if (contoh.judul.startsWith('Overflow')) {
        expect(error.toString(), contains('overflowed'));
      } else {
        expect(error, isNull);
      }
    });
  }
}
