import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:modul_5/main.dart';

// butuh internet
const pakaiGambarNetwork = [
  '5.3 Nested Rows & Columns (2)',
  '5.6 SliverAppBar + SliverList',
];

void main() {
  testWidgets('menu membuka halaman', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('5.1 GridView.count'));
    await tester.pumpAndSettle();
    expect(find.text('Contoh GridView.count'), findsOneWidget);
  });

  for (final contoh in daftarContoh.entries) {
    testWidgets(contoh.key, (tester) async {
      await tester.pumpWidget(MaterialApp(home: contoh.value));
      final error = tester.takeException();
      if (!pakaiGambarNetwork.contains(contoh.key)) {
        expect(error, isNull);
      }
    });
  }
}
