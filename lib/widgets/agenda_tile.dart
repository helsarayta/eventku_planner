import 'package:flutter/material.dart';

import '../models/agenda.dart';
import '../models/event.dart';
import '../theme/app_theme.dart';

// Satu baris agenda: kotak tanggal di kiri, judul & lokasi di kanan
class AgendaTile extends StatelessWidget {
  final Agenda agenda;
  final VoidCallback? onTap;

  const AgendaTile({super.key, required this.agenda, this.onTap});

  @override
  Widget build(BuildContext context) {
    final dariEvent = agenda.event != null;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        leading: Container(
          width: 52,
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: dariEvent ? AppColors.aksen : AppColors.kartu2,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${agenda.tanggal.day}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              Text(
                singkatanBulan(agenda.tanggal),
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        title: Text(
          agenda.judul,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          [
            if (agenda.lokasi.isNotEmpty) agenda.lokasi,
            if (agenda.catatan.isNotEmpty) agenda.catatan,
          ].join(' · ').ifEmpty('Tanpa keterangan'),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 12, color: AppColors.teksRedup),
        ),
        trailing: Icon(
          dariEvent ? Icons.event_rounded : Icons.edit_note_rounded,
          color: AppColors.teksRedup,
        ),
      ),
    );
  }
}

extension on String {
  String ifEmpty(String pengganti) => isEmpty ? pengganti : this;
}
