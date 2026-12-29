import 'package:flutter/material.dart';

import '../data/agenda_store.dart';
import '../models/agenda.dart';
import '../routes.dart';
import '../theme/app_theme.dart';
import '../utils/hasil_detail.dart';
import '../widgets/agenda_tile.dart';

// Halaman Agenda Saya: daftar agenda (ListView), tambah lewat form,
// hapus dengan menggeser item (Dismissible).
class AgendaScreen extends StatelessWidget {
  const AgendaScreen({super.key});

  // Buka form, lalu tunggu data agenda baru yang dikirim lewat pop
  Future<void> _bukaFormTambah(BuildContext context) async {
    final agendaBaru = await Navigator.pushNamed<Agenda>(
      context,
      AppRoutes.tambahAgenda,
    );
    if (agendaBaru == null || !context.mounted) return;

    AgendaStore.tambah(agendaBaru);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Agenda "${agendaBaru.judul}" ditambahkan'),
        ),
      );
  }

  void _hapus(BuildContext context, Agenda item) {
    AgendaStore.hapus(item);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('"${item.judul}" dihapus'),
          action: SnackBarAction(
            label: 'Batal',
            onPressed: () => AgendaStore.tambah(item),
          ),
        ),
      );
  }

  // AlertDialog konfirmasi sebelum agenda benar-benar dihapus.
  // Mengembalikan true kalau pengguna menekan "Hapus".
  Future<bool> _konfirmasiHapus(BuildContext context, Agenda item) async {
    final jawab = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.kartu,
        title: const Text('Hapus agenda?'),
        content: Text('Agenda "${item.judul}" akan dihapus dari daftar.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.pink),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    return jawab ?? false;
  }

  Future<void> _bukaDetail(BuildContext context, Agenda item) async {
    final event = item.event;
    if (event == null) return;
    final hasil = await Navigator.pushNamed<bool>(
      context,
      AppRoutes.detail,
      arguments: event,
    );
    if (!context.mounted) return;
    tanganiHasilDetail(context, event, hasil);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agenda Saya')),
      body: ValueListenableBuilder<List<Agenda>>(
        valueListenable: AgendaStore.agenda,
        builder: (context, daftar, _) {
          if (daftar.isEmpty) return const _AgendaKosong();

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
            itemCount: daftar.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return const Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: Text(
                    'Geser ke kiri untuk menghapus agenda',
                    style: TextStyle(fontSize: 12, color: AppColors.teksRedup),
                  ),
                );
              }
              final item = daftar[index - 1];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Dismissible(
                  key: ObjectKey(item),
                  direction: DismissDirection.endToStart,
                  confirmDismiss: (_) => _konfirmasiHapus(context, item),
                  onDismissed: (_) => _hapus(context, item),
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    decoration: BoxDecoration(
                      color: AppColors.pink,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(Icons.delete_rounded),
                  ),
                  child: AgendaTile(
                    agenda: item,
                    onTap: item.event == null
                        ? null
                        : () => _bukaDetail(context, item),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _bukaFormTambah(context),
        backgroundColor: AppColors.aksen,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
    );
  }
}

class _AgendaKosong extends StatelessWidget {
  const _AgendaKosong();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.event_note_rounded, size: 64, color: AppColors.kartu2),
            SizedBox(height: 16),
            Text(
              'Belum ada agenda.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 6),
            Text(
              'Simpan event dari halaman detail atau tambah agenda sendiri.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.teksRedup),
            ),
          ],
        ),
      ),
    );
  }
}
