import 'package:flutter/material.dart';

import 'contoh.dart';
import 'pages/button_page.dart';
import 'pages/column_page.dart';
import 'pages/container_page.dart';
import 'pages/icon_page.dart';
import 'pages/image_page.dart';
import 'pages/row_page.dart';
import 'pages/stack_page.dart';
import 'pages/text_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modul 4',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MenuPage(),
    );
  }
}

// daftar topik
final Map<String, List<Contoh>> daftarTopik = {
  '4.1 Pengenalan Widget': widgetContoh,
  '4.2 Text & TextStyle': textContoh,
  '4.3 Image': imageContoh,
  '4.4 Icon': iconContoh,
  '4.5 Container': containerContoh,
  '4.6 Row': rowContoh,
  '4.7 Column': columnContoh,
  '4.8 Button': buttonContoh,
  '4.9 Stack': stackContoh,
};

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modul 4 - Antarmuka Pengguna')),
      body: ListView(
        children: [
          for (final topik in daftarTopik.entries)
            ExpansionTile(
              title: Text(topik.key),
              children: [
                for (final contoh in topik.value)
                  ListTile(
                    title: Text(contoh.judul),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ContohPage(contoh: contoh),
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
