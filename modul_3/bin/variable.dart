void main() {
  // tipe otomatis
  var name = 'John';
  var age = 25;

  // tipe eksplisit
  String city = 'Jakarta';
  int year = 2025;

  // boleh null
  String? description;

  // nilai tetap
  const double pi = 3.14;
  final currentDate = DateTime.now();

  // tipe data lain
  bool isActive = true;
  dynamic data = 'teks';

  print('$name, $age tahun, $city, $year');
  print('description: $description');
  print('pi: $pi');
  print('tanggal: $currentDate');
  print('isActive: $isActive');
  print('dynamic: $data (${data.runtimeType})');
  data = 10;
  print('dynamic: $data (${data.runtimeType})');
}
