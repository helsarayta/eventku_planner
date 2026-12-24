import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/event.dart';
import '../services/event_service.dart';
import 'event_data.dart';

enum SumberData { server, lokal }

// Hasil pengambilan data event beserta asalnya.
class DataEvent {
  final List<Event> events; // urut dari tanggal terdekat
  final SumberData sumber;
  final String? pesanError; // diisi kalau server gagal dan memakai data lokal

  const DataEvent(this.events, this.sumber, {this.pesanError});

  bool get pakaiCadangan => pesanError != null;

  List<Event> get unggulan => events.where((e) => e.isFeatured).toList();
}

// Satu sumber data event untuk semua halaman.
// - Kalau API_URL diisi: ambil dari server, kalau gagal pakai data lokal.
// - Kalau API_URL kosong: langsung pakai data lokal (mode offline).
class EventRepository {
  static EventService? _service = apiUrlDariBuild.isEmpty
      ? null
      : EventService(apiUrlDariBuild);

  // Hasil terakhir yang sudah siap, dipakai sebagai initialData FutureBuilder
  static DataEvent? terakhir = _service == null ? _dataLokal() : null;

  // Future yang sedang/sudah berjalan. Halaman mendengarkan notifier ini,
  // jadi saat "Coba lagi" ditekan di satu halaman, halaman lain ikut diperbarui.
  static final ValueNotifier<Future<DataEvent>> muatan = ValueNotifier(
    _ambil(),
  );

  static bool get pakaiServer => _service != null;

  static Future<DataEvent> _ambil() async {
    final service = _service;
    if (service == null) return terakhir = _dataLokal();

    // Dicoba 2 kali: percobaan pertama bisa timeout kalau HP/emulator
    // sedang berat saat aplikasi baru dibuka.
    Object? errorTerakhir;
    for (var percobaan = 1; percobaan <= 2; percobaan++) {
      try {
        final events = await service.ambilSemuaEvent();
        events.sort((a, b) => a.date.compareTo(b.date));
        return terakhir = DataEvent(events, SumberData.server);
      } on EventServiceException catch (e) {
        // Server menjawab tapi dengan error (misal 429/500): tidak diulang
        errorTerakhir = e;
        break;
      } catch (e) {
        errorTerakhir = e;
        debugPrint('Percobaan $percobaan gagal mengambil event: $e');
      }
    }
    return terakhir = _dataLokal(
      pesanError: errorTerakhir is EventServiceException
          ? errorTerakhir.pesan
          : 'Server tidak bisa dihubungi.',
    );
  }

  static DataEvent _dataLokal({String? pesanError}) =>
      DataEvent(eventTerurut, SumberData.lokal, pesanError: pesanError);

  // Ambil ulang dari server (tombol "Coba lagi" / tarik untuk refresh)
  static Future<DataEvent> muatUlang() {
    final f = _ambil();
    muatan.value = f;
    return f;
  }

  // Khusus tes: ganti service (misal dengan MockClient) lalu muat ulang.
  @visibleForTesting
  static void pakaiServiceUntukTes(EventService? service) {
    // Pastikan notifier sudah dibuat dengan service lama dulu, supaya
    // inisialisasinya tidak ikut memanggil service baru (panggilan ganda).
    muatan.value;
    _service = service;
    terakhir = service == null ? _dataLokal() : null;
    muatUlang();
  }
}
