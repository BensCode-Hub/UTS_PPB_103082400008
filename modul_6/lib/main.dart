import 'package:flutter/material.dart';

import 'pages/bottom_nav_page.dart';
import 'pages/button_page.dart';
import 'pages/form_page.dart';
import 'pages/google_fonts_page.dart';
import 'pages/stateful_page.dart';
import 'pages/tab_bar_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modul 6',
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
  '6.1 Packages (Google Fonts)': GoogleFontsPage(),
  '6.2.1 Stateful & Stateless': StatefulPage(),
  '6.2.2 Form': FormPage(),
  '6.2.3 Tab Bar': TabBarDemo(),
  '6.2.3 Bottom Navigation Bar': BottomNavDemo(),
  '6.2.4 Buttons': ButtonPage(),
};

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modul 6 - Interaksi Pengguna')),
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
