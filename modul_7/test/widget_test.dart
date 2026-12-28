import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:modul_7/models/album.dart';
import 'package:modul_7/pages/album_page.dart';
import 'package:modul_7/pages/kirim_data_page.dart';
import 'package:modul_7/pages/navigasi_page.dart';

void main() {
  test('Album fromJson dan toJson', () {
    final album = Album.fromJson(jsonData);
    expect(album.title, 'Bedroom Pop');
    expect(album.toJson(), jsonData);
  });

  testWidgets('pindah halaman lalu kembali', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FirstScreen()));
    await tester.tap(find.text('Ke Halaman 2'));
    await tester.pumpAndSettle();
    expect(find.text('Halaman 2'), findsOneWidget);

    await tester.tap(find.text('Kembali'));
    await tester.pumpAndSettle();
    expect(find.text('Halaman 1'), findsOneWidget);
  });

  testWidgets('mengirim data', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: KirimDataScreen()));
    await tester.tap(find.text('Kirim Data ke Halaman 2'));
    await tester.pumpAndSettle();
    expect(find.text('Data yang diterima: Detail User'), findsOneWidget);
  });
}
