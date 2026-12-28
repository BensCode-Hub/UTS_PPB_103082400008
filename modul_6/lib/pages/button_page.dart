import 'package:flutter/material.dart';

class ButtonPage extends StatelessWidget {
  const ButtonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buttons')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                debugPrint('Tombol Submit ditekan');
              },
              child: const Text('Submit'),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                debugPrint('Tombol Menu ditekan');
              },
              child: const Text('Menu'),
            ),
            const SizedBox(height: 16),
            const DropdownExample(),
          ],
        ),
      ),
    );
  }
}

class DropdownExample extends StatefulWidget {
  const DropdownExample({super.key});

  @override
  State<DropdownExample> createState() => _DropdownExampleState();
}

class _DropdownExampleState extends State<DropdownExample> {
  String selectedValue = 'A';

  final List<DropdownMenuItem<String>> dropdownItems = [
    const DropdownMenuItem(value: 'A', child: Text('Pilihan A')),
    const DropdownMenuItem(value: 'B', child: Text('Pilihan B')),
    const DropdownMenuItem(value: 'C', child: Text('Pilihan C')),
  ];

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: selectedValue,
      onChanged: (String? newValue) {
        setState(() {
          selectedValue = newValue!;
        });
      },
      items: dropdownItems,
    );
  }
}
