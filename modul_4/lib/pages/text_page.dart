import 'package:flutter/material.dart';

import '../contoh.dart';

const List<Contoh> widgetContoh = [
  Contoh('Hello World', Text('Hello, World!', style: TextStyle(fontSize: 24))),
];

const List<Contoh> textContoh = [
  Contoh('Teks Sederhana', Text('Halo Flutter!')),
  Contoh(
    'TextStyle',
    Text(
      'Hello, World!',
      style: TextStyle(
        fontSize: 24, // ukuran font
        fontWeight: FontWeight.bold, // tebal
        color: Colors.blue, // warna
        fontStyle: FontStyle.italic, // miring
        letterSpacing: 2, // jarak huruf
      ),
    ),
  ),
  Contoh(
    'Align dan Overflow',
    Text(
      'Ini adalah contoh teks yang cukup panjang sehingga melebihi lebar layar',
      textAlign: TextAlign.center, // rata tengah
      overflow: TextOverflow.ellipsis, // potong jadi ...
      maxLines: 1, // satu baris
      style: TextStyle(fontSize: 16),
    ),
  ),
];
