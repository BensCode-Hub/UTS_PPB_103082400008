import 'package:flutter/material.dart';

class ExpandedPage extends StatelessWidget {
  const ExpandedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expanded')),
      body: Center(
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 50,
                color: Colors.red,
                child: const Center(child: Text('Expanded 1')),
              ),
            ),
            Expanded(
              child: Container(
                height: 50,
                color: Colors.green,
                child: const Center(child: Text('Expanded 2')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FlexiblePage extends StatelessWidget {
  const FlexiblePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flexible')),
      body: Center(
        child: Row(
          children: [
            Flexible(
              child: Container(
                height: 50,
                color: Colors.blue,
                child: const Text('Flexible (wrap content)'),
              ),
            ),
            Container(
              width: 100,
              height: 50,
              color: Colors.orange,
              child: const Center(child: Text('Normal')),
            ),
          ],
        ),
      ),
    );
  }
}

class SpacerPage extends StatelessWidget {
  const SpacerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Spacer')),
      body: const Center(
        child: Row(
          children: [
            Icon(Icons.home, size: 40),
            Spacer(),
            Icon(Icons.search, size: 40),
            Spacer(flex: 2), // jarak lebih besar
            Icon(Icons.settings, size: 40),
          ],
        ),
      ),
    );
  }
}
