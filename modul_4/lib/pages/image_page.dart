import 'package:flutter/material.dart';

import '../contoh.dart';

final List<Contoh> imageContoh = [
  Contoh(
    'Gambar dari Assets',
    Image.asset(
      'assets/images/flutter_logo.png',
      width: 100,
      height: 100,
      fit: BoxFit.cover,
    ),
  ),
  Contoh(
    'Gambar dari Internet',
    Image.network(
      'https://avatars.githubusercontent.com/u/14101776?s=200&v=4',
      width: 150,
      height: 150,
      fit: BoxFit.contain,
      // saat loading
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return const Center(child: CircularProgressIndicator());
      },
      // saat gagal
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.error, size: 50, color: Colors.red);
      },
    ),
  ),
  Contoh(
    'Mengatur Bentuk Gambar',
    ClipRRect(
      borderRadius: BorderRadius.circular(12), // sudut membulat
      child: Image.asset(
        'assets/images/langit.png',
        width: 120,
        height: 120,
        fit: BoxFit.cover,
      ),
    ),
  ),
];
