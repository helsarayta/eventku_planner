import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventku_planner/data/agenda_store.dart';
import 'package:eventku_planner/main.dart';

// Uji tampilan di beberapa ukuran layar supaya tidak ada overflow.
// Kalau ada widget yang overflow, Flutter melempar error dan tes gagal.
void main() {
  const ukuranLayar = {
    'HP kecil (portrait)': Size(320, 640),
    'HP besar (portrait)': Size(412, 915),
    'HP landscape': Size(915, 412),
  };

  const tab = ['Beranda', 'Event', 'Agenda', 'Profil'];

  setUp(AgendaStore.reset);

  for (final entry in ukuranLayar.entries) {
    testWidgets('Tidak overflow di ${entry.key}', (tester) async {
      tester.view.physicalSize = entry.value;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const EventKuApp());
      await tester.pumpAndSettle();

      for (final namaTab in tab) {
        await tester.tap(find.text(namaTab).last);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'Tab $namaTab');
      }

      // Coba juga tampilan saat kategori dipilih di Beranda
      await tester.tap(find.text('Beranda').last);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Kuliner'));
      await tester.tap(find.text('Kuliner'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Filter kategori');

      // Halaman Detail (event dengan judul paling panjang)
      await tester.tap(find.text('Event').last);
      await tester.pumpAndSettle();
      final judulPanjang = find.text('Semarang Music Fest: Malam Tahun Baru');
      await tester.scrollUntilVisible(
        judulPanjang,
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(judulPanjang);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Halaman Detail');
      await tester.tap(find.text('Simpan ke Agenda'));
      await tester.pumpAndSettle();
      // Tunggu SnackBar hilang supaya tidak menutupi tombol tambah
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      // Halaman Agenda berisi data + form Tambah Agenda
      await tester.tap(find.text('Agenda').last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Agenda berisi data');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Form Tambah Agenda');
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Halaman Tentang
      await tester.tap(find.text('Profil').last);
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Tentang Aplikasi'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text('Tentang Aplikasi'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'Halaman Tentang');
    });
  }
}
