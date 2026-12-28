import 'package:flutter/material.dart';

import '../contoh.dart';

final List<Contoh> stackContoh = [
  Contoh(
    'Stack Sederhana',
    Stack(
      children: [
        Container(width: 100, height: 100, color: Colors.red),
        Container(width: 90, height: 90, color: Colors.green),
        Container(width: 80, height: 80, color: Colors.blue),
      ],
    ),
  ),
  Contoh(
    'Overlay Text dan Gradient',
    SizedBox(
      width: 250,
      height: 250,
      child: Stack(
        children: [
          // background
          Container(width: 250, height: 250, color: Colors.white),
          // gradient + teks
          Container(
            padding: const EdgeInsets.all(5.0),
            alignment: Alignment.bottomCenter,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withAlpha(0),
                  Colors.black12,
                  Colors.black45,
                ],
              ),
            ),
            child: const Text(
              'Foreground Text',
              style: TextStyle(color: Colors.white, fontSize: 20.0),
            ),
          ),
        ],
      ),
    ),
  ),
  Contoh(
    'Stack dengan Positioned',
    Stack(
      children: [
        Container(width: 200, height: 200, color: Colors.orange),
        Positioned(
          top: 20,
          left: 20,
          child: Container(width: 50, height: 50, color: Colors.blue),
        ),
        Positioned(
          bottom: 10,
          right: 10,
          child: Container(width: 50, height: 50, color: Colors.green),
        ),
      ],
    ),
  ),
];
