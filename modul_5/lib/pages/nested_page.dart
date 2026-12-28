import 'package:flutter/material.dart';

class NestedLayoutPage extends StatelessWidget {
  const NestedLayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nested Rows & Columns (1)')),
      body: const Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // kiri: teks
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // judul + ikon
                Row(
                  children: [
                    Text(
                      'Flutter Layout',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.star, color: Colors.orange),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  'Contoh sederhana layout Flutter\n'
                  'dengan Nested Row & Column.',
                ),
              ],
            ),
            SizedBox(width: 20),
            // kanan: logo
            FlutterLogo(size: 80),
          ],
        ),
      ),
    );
  }
}

class KartuProfilPage extends StatelessWidget {
  const KartuProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nested Rows & Columns (2)')),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // foto profil
              CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(
                  'https://avatars.githubusercontent.com/u/14101776?s=200&v=4',
                ),
              ),
              SizedBox(width: 16),
              // detail profil
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // nama + verifikasi
                  Row(
                    children: [
                      Text(
                        'John Doe',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 6),
                      Icon(Icons.check_circle, color: Colors.blue, size: 18),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text('Flutter Developer\nMembuat aplikasi mobile dan web'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
