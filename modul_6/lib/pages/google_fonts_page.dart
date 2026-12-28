import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GoogleFontsPage extends StatelessWidget {
  const GoogleFontsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contoh Google Fonts')),
      body: Center(
        child: Text('Hello Flutter!', style: GoogleFonts.lobster(fontSize: 32)),
      ),
    );
  }
}
