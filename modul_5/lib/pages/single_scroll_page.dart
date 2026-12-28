import 'package:flutter/material.dart';

class ScrollVertikalPage extends StatelessWidget {
  const ScrollVertikalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scroll Vertikal')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: List.generate(
              20,
              (index) => Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(16),
                color: Colors.blue[100],
                child: Text('Item ke-$index'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ScrollHorizontalPage extends StatelessWidget {
  const ScrollHorizontalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scroll Horizontal')),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(
            10,
            (index) => Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(16),
              width: 120,
              color: Colors.green[100],
              child: Center(child: Text('Box $index')),
            ),
          ),
        ),
      ),
    );
  }
}
