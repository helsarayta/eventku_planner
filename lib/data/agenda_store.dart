import 'package:flutter/foundation.dart';

import '../models/agenda.dart';
import '../models/event.dart';

// Penyimpanan sederhana (di memori) untuk agenda dan event favorit.
// Memakai ValueNotifier bawaan Flutter supaya halaman yang menampilkan
// data ini otomatis diperbarui (tanpa package state management tambahan).
class AgendaStore {
  AgendaStore._();

  static final ValueNotifier<List<Agenda>> agenda = ValueNotifier<List<Agenda>>(
    [],
  );

  static final ValueNotifier<Set<String>> favorit = ValueNotifier<Set<String>>(
    {},
  );

  // ---------- Agenda ----------

  static void tambah(Agenda baru) {
    final daftar = [...agenda.value, baru]
      ..sort((a, b) => a.tanggal.compareTo(b.tanggal));
    agenda.value = daftar;
  }

  static void tambahDariEvent(Event event) {
    if (sudahDiAgenda(event)) return;
    tambah(Agenda.dariEvent(event));
  }

  static void hapus(Agenda item) {
    agenda.value = agenda.value.where((a) => a != item).toList();
  }

  static bool sudahDiAgenda(Event event) {
    return agenda.value.any((a) => a.event?.id == event.id);
  }

  // ---------- Favorit ----------

  static bool isFavorit(Event event) => favorit.value.contains(event.id);

  static void ubahFavorit(Event event) {
    final baru = {...favorit.value};
    if (!baru.remove(event.id)) baru.add(event.id);
    favorit.value = baru;
  }

  // Dipakai di tes supaya setiap tes mulai dari data kosong
  static void reset() {
    agenda.value = [];
    favorit.value = {};
  }
}
