import 'package:flutter/material.dart';

class TabBarDemo extends StatelessWidget {
  const TabBarDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // jumlah tab
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tabs Demo'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.directions_car), text: 'Mobil'),
              Tab(icon: Icon(Icons.directions_transit), text: 'Transportasi'),
              Tab(icon: Icon(Icons.directions_bike), text: 'Sepeda'),
            ],
          ),
        ),
        // isi tiap tab
        body: const TabBarView(
          children: [
            Center(child: Icon(Icons.directions_car, size: 100)),
            Center(child: Icon(Icons.directions_transit, size: 100)),
            Center(child: Icon(Icons.directions_bike, size: 100)),
          ],
        ),
      ),
    );
  }
}
