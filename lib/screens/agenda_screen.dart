import 'package:flutter/material.dart';

// Halaman Agenda Saya.
// Rencana minggu 3: ListView agenda + tambah agenda (pop dengan result).
class AgendaScreen extends StatelessWidget {
  const AgendaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agenda Saya')),
      body: const Center(
        child: Text('Belum ada agenda.'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/tambah-agenda'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
