import 'package:flutter/material.dart';

import '../contoh.dart';

const String _teksPanjang =
    "Flutter's hot reload helps you quickly and easily experiment, build UIs, "
    'add features, and fix bug faster. Experience sub-second reload times, '
    'without losing state, on emulators, simulators, and hardware for iOS and '
    'Android.';

const List<Contoh> rowContoh = [
  Contoh(
    'Penggunaan Row',
    Row(
      children: <Widget>[
        FlutterLogo(),
        Text('Halo Flutter!'),
        Icon(Icons.star, color: Colors.yellow),
      ],
    ),
  ),
  // sengaja overflow
  Contoh(
    'Overflow pada Row',
    Row(
      children: <Widget>[
        FlutterLogo(),
        Text(_teksPanjang),
        Icon(Icons.sentiment_very_satisfied),
      ],
    ),
  ),
  Contoh(
    'Expanded pada Row',
    Row(
      children: <Widget>[
        FlutterLogo(),
        Expanded(child: Text(_teksPanjang)),
        Icon(Icons.sentiment_very_satisfied),
      ],
    ),
  ),
  Contoh(
    'Posisi dan Ukuran Row',
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly, // jarak rata
      crossAxisAlignment: CrossAxisAlignment.start, // sejajar atas
      children: [
        Icon(Icons.home, size: 50),
        Icon(Icons.search, size: 50),
        Icon(Icons.settings, size: 50),
      ],
    ),
  ),
];
