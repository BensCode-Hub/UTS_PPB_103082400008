import 'package:flutter/material.dart';

class KirimDataScreen extends StatelessWidget {
  const KirimDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman 1')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DetailScreen(title: 'Detail User'),
              ),
            );
          },
          child: const Text('Kirim Data ke Halaman 2'),
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  final String title; // data yang diterima

  const DetailScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('Data yang diterima: $title')),
    );
  }
}
