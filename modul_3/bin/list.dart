void main() {
  // panjang tetap
  var fixedList = List.filled(3, 0);
  fixedList[0] = 12;
  fixedList[1] = 13;
  fixedList[2] = 11;
  print(fixedList);

  // literal []
  var growList = [];
  growList.add(12);
  growList.add(13);
  growList.add(11);
  print(growList);

  // List.empty
  var growList2 = List.empty(growable: true);
  growList2.addAll([1, 2, 3]);
  print(growList2);

  // akses elemen
  var fruits = ['Apple', 'Banana', 'Orange'];
  print(fruits[0]);
  print(fruits.length);
}
