import 'package:flutter/material.dart';

import '../data/event_repository.dart';
import '../theme/app_theme.dart';

// Membungkus FutureBuilder untuk data event:
// - loading pertama kali  -> indikator putar
// - error                 -> pesan + tombol "Coba lagi"
// - data siap             -> builder dipanggil
// Saat memuat ulang, data lama tetap tampil (tidak berkedip).
class EventDataBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, DataEvent data, bool memuat)
  builder;
  final Widget? loading;

  const EventDataBuilder({super.key, required this.builder, this.loading});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Future<DataEvent>>(
      valueListenable: EventRepository.muatan,
      builder: (context, future, _) {
        return FutureBuilder<DataEvent>(
          future: future,
          initialData: EventRepository.terakhir,
          builder: (context, snapshot) {
            final memuat = snapshot.connectionState == ConnectionState.waiting;
            final data = snapshot.data;

            if (data != null) return builder(context, data, memuat);

            if (snapshot.hasError) {
              return PesanError(
                pesan: 'Gagal memuat event.',
                onCobaLagi: EventRepository.muatUlang,
              );
            }
            return loading ??
                const Padding(
                  padding: EdgeInsets.all(40),
                  child: Center(child: CircularProgressIndicator()),
                );
          },
        );
      },
    );
  }
}

class PesanError extends StatelessWidget {
  final String pesan;
  final VoidCallback onCobaLagi;

  const PesanError({super.key, required this.pesan, required this.onCobaLagi});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            size: 48,
            color: AppColors.teksRedup,
          ),
          const SizedBox(height: 12),
          Text(pesan, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: onCobaLagi,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Coba lagi'),
          ),
        ],
      ),
    );
  }
}

// Pita kecil yang muncul kalau server gagal dan aplikasi memakai data lokal.
class BannerOffline extends StatelessWidget {
  final String pesan;
  final bool memuat;

  const BannerOffline({super.key, required this.pesan, this.memuat = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
      decoration: BoxDecoration(
        color: AppColors.kartu2,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            size: 18,
            color: AppColors.teksRedup,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$pesan Menampilkan data offline.',
              style: const TextStyle(fontSize: 12, color: AppColors.teksRedup),
            ),
          ),
          memuat
              ? const Padding(
                  padding: EdgeInsets.all(12),
                  child: SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : TextButton(
                  onPressed: EventRepository.muatUlang,
                  child: const Text('Coba lagi'),
                ),
        ],
      ),
    );
  }
}
