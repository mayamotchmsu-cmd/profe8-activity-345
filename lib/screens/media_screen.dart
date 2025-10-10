import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';

class MediaScreen extends StatelessWidget {
  const MediaScreen({super.key});

  static final _sampleBase64 =
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR4nGNgYAAAAAMAASsJTYQAAAAASUVORK5CYII=';

  Uint8List _imageBytes() => base64Decode(_sampleBase64);

  @override
  Widget build(BuildContext context) {
    final imgBytes = _imageBytes();

    return Scaffold(
      appBar: AppBar(title: const Text('Media Demo')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('1) Image from network (Image.network):'),
            const SizedBox(height: 8),
            Image.network(
              'https://picsum.photos/200',
              height: 120,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16),
            const Text('2) Circular bordered image (BoxDecoration):'),
            const SizedBox(height: 8),
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.blueAccent, width: 4),
                image: DecorationImage(
                  image: MemoryImage(imgBytes),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              '3) Grid of images from assets (simulated with MemoryImage):',
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 220,
              child: GridView.count(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: List.generate(
                  6,
                  (i) => Image.memory(imgBytes, fit: BoxFit.cover),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/video');
              },
              child: const Text('Open video player'),
            ),
          ],
        ),
      ),
    );
  }
}
