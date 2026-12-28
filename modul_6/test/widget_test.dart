import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:modul_6/main.dart';
import 'package:modul_6/pages/bottom_nav_page.dart';
import 'package:modul_6/pages/button_page.dart';
import 'package:modul_6/pages/form_page.dart';
import 'package:modul_6/pages/stateful_page.dart';
import 'package:modul_6/pages/tab_bar_page.dart';

void main() {
  testWidgets('menu menampilkan semua contoh', (tester) async {
    await tester.pumpWidget(const MyApp());
    for (final judul in daftarContoh.keys) {
      expect(find.text(judul), findsOneWidget);
    }
  });

  testWidgets('checkbox berubah', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: StatefulPage()));
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(find.text('Stateful: dicentang'), findsOneWidget);
  });

  testWidgets('form bisa diisi', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FormPage()));
    await tester.enterText(find.byType(TextFormField), 'budi');
    expect(find.text('budi'), findsOneWidget);
  });

  testWidgets('tab pindah', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TabBarDemo()));
    await tester.tap(find.text('Sepeda'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.directions_bike), findsNWidgets(2));
  });

  testWidgets('bottom navigation pindah', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: BottomNavDemo()));
    await tester.tap(find.text('Profil'));
    await tester.pump();
    expect(find.text('Halaman Profil'), findsOneWidget);
  });

  testWidgets('dropdown berubah', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ButtonPage()));
    await tester.tap(find.text('Pilihan A'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pilihan C').last);
    await tester.pumpAndSettle();
    expect(find.text('Pilihan C'), findsOneWidget);
  });
}
