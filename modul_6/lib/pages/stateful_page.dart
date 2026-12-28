import 'package:flutter/material.dart';

class StatefulPage extends StatelessWidget {
  const StatefulPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stateful & Stateless')),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [LabelTetap(), SizedBox(height: 20), CheckboxBerubah()],
        ),
      ),
    );
  }
}

// tampilan tetap
class LabelTetap extends StatelessWidget {
  const LabelTetap({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text('Stateless: teks ini tetap');
  }
}

// tampilan bisa berubah
class CheckboxBerubah extends StatefulWidget {
  const CheckboxBerubah({super.key});

  @override
  State<CheckboxBerubah> createState() => _CheckboxBerubahState();
}

class _CheckboxBerubahState extends State<CheckboxBerubah> {
  bool _dicentang = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: _dicentang,
          onChanged: (value) {
            setState(() {
              _dicentang = value!;
            });
          },
        ),
        Text(_dicentang ? 'Stateful: dicentang' : 'Stateful: belum dicentang'),
      ],
    );
  }
}
