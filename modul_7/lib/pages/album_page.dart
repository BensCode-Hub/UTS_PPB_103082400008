import 'package:flutter/material.dart';

import '../models/album.dart';

// simulasi data API
const Map<String, dynamic> jsonData = {
  'user_id': 1,
  'id': 13,
  'title': 'Bedroom Pop',
};

class AlbumPage extends StatelessWidget {
  const AlbumPage({super.key});

  @override
  Widget build(BuildContext context) {
    final album = Album.fromJson(jsonData);
    final backToJson = album.toJson();

    return Scaffold(
      appBar: AppBar(title: const Text('Model Album')),
      body: ListView(
        children: [
          ListTile(title: const Text('Data JSON'), subtitle: Text('$jsonData')),
          ListTile(
            title: const Text('Objek Album'),
            subtitle: Text(
              'userId: ${album.userId}\nid: ${album.id}\ntitle: ${album.title}',
            ),
          ),
          ListTile(
            title: const Text('Kembali ke JSON'),
            subtitle: Text('$backToJson'),
          ),
        ],
      ),
    );
  }
}
