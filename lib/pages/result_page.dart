import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final String fasilitas;
  final String layanan;
  final String komentar;

  const ResultPage({
    super.key,
    required this.fasilitas,
    required this.layanan,
    required this.komentar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hasil Kuesioner')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Fasilitas: $fasilitas', style: const TextStyle(fontSize: 18)),
            Text('Layanan: $layanan', style: const TextStyle(fontSize: 18)),
            Text('Komentar: $komentar', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}
