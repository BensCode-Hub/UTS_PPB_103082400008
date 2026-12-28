import 'package:test/test.dart';

import '../bin/function.dart';
import '../bin/statement_control.dart';

void main() {
  test('factorial', () => expect(factorial(6), 720));
  test('add', () => expect(add(3, 5), 8));
  test('cekNilai', () {
    expect(cekNilai(85), 'A');
    expect(cekNilai(72), 'B');
    expect(cekNilai(40), 'C');
  });
  test('namaHari', () {
    expect(namaHari(1), 'Senin');
    expect(namaHari(9), 'Tidak dikenal');
  });
}
