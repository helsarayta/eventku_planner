import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

// Halaman Tentang Aplikasi (dibuka lewat named route '/tentang')
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const List<List<Object>> _fitur = [
    [Icons.search_rounded, 'Cari event dan saring per kategori'],
    [Icons.info_outline_rounded, 'Lihat detail, lokasi, dan rundown acara'],
    [Icons.favorite_border_rounded, 'Tandai event favorit'],
    [Icons.bookmark_add_outlined, 'Simpan event ke agenda pribadi'],
    [Icons.edit_note_rounded, 'Tambah agenda sendiri lewat form'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Center(
            child: Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                gradient: const LinearGradient(
                  colors: [AppColors.aksen, AppColors.pink],
                ),
              ),
              child: const Icon(Icons.celebration_rounded, size: 44),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'EventKu Planner',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          const Text(
            'Versi 1.0.0',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.teksRedup),
          ),
          const SizedBox(height: 20),
          const Text(
            'EventKu Planner membantu kamu menemukan event menarik di '
            'Semarang, mulai dari musik, kuliner, olahraga, seminar, seni, '
            'sampai budaya, sekaligus mencatat agenda pribadi supaya tidak '
            'ada acara yang terlewat.',
            style: TextStyle(height: 1.6, color: Color(0xFFC9CDD9)),
          ),
          const SizedBox(height: 24),
          const Text(
            'Fitur',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          for (final f in _fitur)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(f[0] as IconData, color: AppColors.aksen2),
              title: Text(f[1] as String),
            ),
          const SizedBox(height: 16),
          const Text(
            'Dibuat oleh Heydie Zuliansyah (223250047) untuk Tugas Akhir '
            'Pemrograman Perangkat Bergerak I.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: AppColors.teksRedup),
          ),
        ],
      ),
    );
  }
}
