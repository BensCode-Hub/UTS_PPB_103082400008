import 'package:flutter/material.dart';

class Contoh {
  final String judul;
  final Widget child;
  final bool tengah;

  const Contoh(this.judul, this.child, {this.tengah = true});
}

// halaman satu contoh
class ContohPage extends StatelessWidget {
  final Contoh contoh;

  const ContohPage({super.key, required this.contoh});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(contoh.judul)),
      body: contoh.tengah ? Center(child: contoh.child) : contoh.child,
    );
  }
}
