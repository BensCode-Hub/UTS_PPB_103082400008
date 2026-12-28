import 'package:flutter/material.dart';

import 'pages/album_page.dart';
import 'pages/kirim_data_page.dart';
import 'pages/navigasi_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modul 7',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MenuPage(),
    );
  }
}

// daftar contoh
const Map<String, Widget> daftarContoh = {
  '7.1 Model Album': AlbumPage(),
  '7.2.1 Navigasi Pindah Halaman': FirstScreen(),
  '7.2.2 Navigasi Mengirim Data': KirimDataScreen(),
};

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modul 7 - Data Model & Navigasi')),
      body: ListView(
        children: [
          for (final contoh in daftarContoh.entries)
            ListTile(
              title: Text(contoh.key),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => contoh.value),
              ),
            ),
        ],
      ),
    );
  }
}
