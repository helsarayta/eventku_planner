import 'package:flutter/material.dart';

// Halaman Detail Event.
// Rencana minggu 3: menerima data Event, tombol favorit, simpan ke agenda.
class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Event')),
      body: const Center(
        child: Text('Detail event akan tampil di sini.'),
      ),
    );
  }
}
