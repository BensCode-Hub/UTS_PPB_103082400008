import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../contoh.dart';

final List<Contoh> iconContoh = [
  const Contoh('Ikon Bawaan', Icon(Icons.home, size: 48, color: Colors.blue)),
  Contoh(
    'Ikon dalam Tombol',
    ElevatedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.send, color: Colors.black),
      label: const Text('Kirim'),
    ),
  ),
  const Contoh(
    'Ikon Package Eksternal',
    FaIcon(FontAwesomeIcons.github, size: 40, color: Colors.black),
  ),
  const Contoh(
    'Ikon di ListTile',
    ListTile(
      leading: Icon(Icons.account_circle, size: 40),
      title: Text('John Doe'),
      subtitle: Text('Developer'),
      trailing: Icon(Icons.arrow_forward_ios),
    ),
  ),
];
