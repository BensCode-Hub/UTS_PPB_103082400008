void main() {
  // for
  for (var i = 0; i < 10; i++) {
    print('Perulangan ke-$i');
  }

  // while
  var count = 0;
  while (count < 5) {
    print('Hitung: $count');
    count++;
  }

  // do-while
  var number = 0;
  do {
    print('Angka: $number');
    number++;
  } while (number < 3);

  // for-in
  var fruits = ['Apple', 'Banana', 'Orange'];
  for (var fruit in fruits) {
    print(fruit);
  }

  // forEach
  var numbers = [1, 2, 3];
  // ignore: avoid_function_literals_in_foreach_calls
  numbers.forEach((n) => print('Angka: $n'));
}
