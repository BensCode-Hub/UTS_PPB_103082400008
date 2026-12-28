import 'package:flutter_test/flutter_test.dart';

import 'package:modul_2/main.dart';

void main() {
  testWidgets('menampilkan Hello World', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Flutter Hello World Page'), findsOneWidget);
    expect(find.text('Hello World'), findsOneWidget);
  });
}
