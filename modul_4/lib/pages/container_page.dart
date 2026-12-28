import 'package:flutter/material.dart';

import '../contoh.dart';

final List<Contoh> containerContoh = [
  Contoh(
    'Container',
    Container(
      margin: const EdgeInsets.all(10.0), // jarak luar
      padding: const EdgeInsets.all(8.0), // jarak dalam
      width: 100,
      height: 100,
      color: Colors.amber,
    ),
  ),
  Contoh(
    'Container dengan Decoration',
    Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.5),
            spreadRadius: 3,
            blurRadius: 5,
            offset: const Offset(2, 4),
          ),
        ],
      ),
    ),
  ),
];
