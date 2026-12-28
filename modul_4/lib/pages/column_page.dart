import 'package:flutter/material.dart';

import '../contoh.dart';

final String _teksPanjang = List.filled(
  50,
  "Flutter's hot reload helps you quickly and easily experiment...\n\n",
).join();

final List<Contoh> columnContoh = [
  const Contoh(
    'Penggunaan Column',
    Column(
      children: <Widget>[
        FlutterLogo(),
        Text('Halo Flutter!'),
        Icon(Icons.star, color: Colors.yellow),
      ],
    ),
  ),
  // sengaja overflow
  Contoh(
    'Overflow pada Column',
    Column(
      children: [
        const FlutterLogo(size: 100),
        Text(_teksPanjang),
        const Icon(Icons.sentiment_very_satisfied, size: 50),
      ],
    ),
    tengah: false,
  ),
  Contoh(
    'Expanded pada Column',
    Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const FlutterLogo(size: 100),
                Text(_teksPanjang),
                const Icon(Icons.sentiment_very_satisfied, size: 50),
              ],
            ),
          ),
        ),
      ],
    ),
    tengah: false,
  ),
  const Contoh(
    'Posisi dan Ukuran Column',
    Column(
      crossAxisAlignment: CrossAxisAlignment.start, // rata kiri
      mainAxisSize: MainAxisSize.min, // tinggi sesuai isi
      children: <Widget>[
        Text('We move under cover and we move as one'),
        Text('Through the night, we have one shot to live another day'),
        Text('We cannot let a stray gunshot give us away'),
        Text('We will fight up close, seize the moment and stay in it'),
        Text('It’s either that or meet the business end of a bayonet'),
        Text('The code word is ‘Rochambeau,’ dig me?'),
        Text('Rochambeau!', style: TextStyle(fontSize: 30)),
      ],
    ),
  ),
];
