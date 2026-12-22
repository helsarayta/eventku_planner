import 'package:flutter/material.dart';

import '../data/event_data.dart';
import '../models/event.dart';
import '../routes.dart';
import '../theme/app_theme.dart';
import '../utils/hasil_detail.dart';
import '../widgets/event_card.dart';

// Halaman Daftar Event: semua event dalam ListView + filter kategori.
class EventListScreen extends StatefulWidget {
  const EventListScreen({super.key});

  @override
  State<EventListScreen> createState() => _EventListScreenState();
}

class _EventListScreenState extends State<EventListScreen> {
  String _kategoriDipilih = semuaKategori;

  // Urutan chip: "Semua" dulu, lalu kategori lainnya
  List<String> get _daftarChip => [
    semuaKategori,
    for (final k in kategoriList)
      if (k.nama != semuaKategori) k.nama,
  ];

  List<Event> get _eventTampil {
    if (_kategoriDipilih == semuaKategori) return eventTerurut;
    return eventTerurut.where((e) => e.category == _kategoriDipilih).toList();
  }

  // Pindah ke Detail lewat named route, objek event dikirim sebagai arguments.
  Future<void> _bukaDetail(Event event) async {
    final hasil = await Navigator.pushNamed<bool>(
      context,
      AppRoutes.detail,
      arguments: event,
    );
    if (!mounted) return;
    tanganiHasilDetail(context, event, hasil);
  }

  @override
  Widget build(BuildContext context) {
    final daftarEvent = _eventTampil;

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Event')),
      body: Column(
        children: [
          // Chip filter kategori (bisa digeser ke samping)
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              itemCount: _daftarChip.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final nama = _daftarChip[index];
                final dipilih = nama == _kategoriDipilih;
                return ChoiceChip(
                  label: Text(nama),
                  selected: dipilih,
                  labelStyle: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    color: dipilih ? Colors.white : AppColors.teksRedup,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => setState(() => _kategoriDipilih = nama),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: Row(
              children: [
                Text(
                  '${daftarEvent.length} event ditemukan',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.teksRedup,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: daftarEvent.isEmpty
                ? const Center(
                    child: Text(
                      'Belum ada event di kategori ini.',
                      style: TextStyle(color: AppColors.teksRedup),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                    itemCount: daftarEvent.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: EventCard(
                          event: daftarEvent[index],
                          onTap: () => _bukaDetail(daftarEvent[index]),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
