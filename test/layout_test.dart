import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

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
    });
  }
}
