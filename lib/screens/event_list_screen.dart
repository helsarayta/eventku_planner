import 'package:flutter/material.dart';

// Halaman Daftar Event.
// Rencana minggu 2: ListView.builder + filter kategori.
class EventListScreen extends StatelessWidget {
  const EventListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Event')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Daftar event akan tampil di sini.'),
            const SizedBox(height: 16),
            // Sementara: tombol untuk mencoba named route ke halaman detail
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/detail'),
              child: const Text('Coba buka Detail'),
            ),
          ],
        ),
      ),
    );
  }
}
