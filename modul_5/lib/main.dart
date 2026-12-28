import 'package:flutter/material.dart';

import 'pages/custom_scroll_page.dart';
import 'pages/expanded_page.dart';
import 'pages/grid_view_page.dart';
import 'pages/list_view_page.dart';
import 'pages/nested_page.dart';
import 'pages/single_scroll_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modul 5',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const MenuPage(),
    );
  }
}

// daftar contoh
final Map<String, Widget> daftarContoh = {
  '5.1 GridView.count': const GridCountPage(),
  '5.1 GridView.builder': MyDynamicGrid(),
  '5.1 GridView.extent': const GridExtentPage(),
  '5.2 ListView': const ListViewPage(),
  '5.2 ListView.builder': ListBuilderPage(),
  '5.2 ListView.separated': MySeparatedList(),
  '5.3 Nested Rows & Columns (1)': const NestedLayoutPage(),
  '5.3 Nested Rows & Columns (2)': const KartuProfilPage(),
  '5.4 Expanded': const ExpandedPage(),
  '5.4 Flexible': const FlexiblePage(),
  '5.4 Spacer': const SpacerPage(),
  '5.5 Scroll Vertikal': const ScrollVertikalPage(),
  '5.5 Scroll Horizontal': const ScrollHorizontalPage(),
  '5.6 SliverAppBar + SliverList': const SliverListPage(),
  '5.6 SliverGrid': const SliverGridPage(),
};

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modul 5 - Antarmuka Lanjutan')),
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
