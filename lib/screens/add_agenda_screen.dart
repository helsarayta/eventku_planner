import 'package:flutter/material.dart';

// Halaman Tambah Agenda.
// Rencana minggu 3: form judul, tanggal, lokasi, catatan.
class AddAgendaScreen extends StatelessWidget {
  const AddAgendaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Agenda')),
      body: const Center(
        child: Text('Form tambah agenda akan tampil di sini.'),
      ),
    );
  }
}
