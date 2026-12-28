void main() {
  cekIf(80);
  cekIfElse(7);
  print('Nilai 85: ${cekNilai(85)}');
  print('Nilai 72: ${cekNilai(72)}');
  print('Nilai 40: ${cekNilai(40)}');
  print('Hari ke-1: ${namaHari(1)}');
  print('Hari ke-9: ${namaHari(9)}');
}

// if
void cekIf(int nilai) {
  if (nilai >= 75) {
    print('Nilai $nilai: lulus');
  }
}

// if else
void cekIfElse(int angka) {
  if (angka % 2 == 0) {
    print('$angka genap');
  } else {
    print('$angka ganjil');
  }
}

// if else if
String cekNilai(int nilai) {
  if (nilai >= 80) {
    return 'A';
  } else if (nilai >= 70) {
    return 'B';
  } else {
    return 'C';
  }
}

// switch case
String namaHari(int hari) {
  switch (hari) {
    case 1:
      return 'Senin';
    case 2:
      return 'Selasa';
    case 3:
      return 'Rabu';
    default:
      return 'Tidak dikenal';
  }
}
