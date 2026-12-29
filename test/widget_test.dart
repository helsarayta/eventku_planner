import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventku_planner/data/agenda_store.dart';
import 'package:eventku_planner/main.dart';
import 'package:eventku_planner/models/agenda.dart';

void main() {
  setUp(AgendaStore.reset);

  Future<void> bukaTab(WidgetTester tester, String nama) async {
    await tester.tap(find.text(nama).last);
    await tester.pumpAndSettle();
  }

  testWidgets('BottomNavigationBar bisa pindah tab', (tester) async {
    await tester.pumpWidget(const EventKuApp());
    expect(find.text('Halo, Heydie!'), findsOneWidget);

    await bukaTab(tester, 'Agenda');
    expect(find.text('Belum ada agenda.'), findsOneWidget);

    await bukaTab(tester, 'Profil');
    expect(find.text('Heydie Zuliansyah'), findsOneWidget);
  });

  testWidgets('Filter kategori di Daftar Event', (tester) async {
    await tester.pumpWidget(const EventKuApp());
    await bukaTab(tester, 'Event');
    expect(find.text('8 event ditemukan'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Musik'));
    await tester.pumpAndSettle();
    expect(find.text('2 event ditemukan'), findsOneWidget);
  });

  testWidgets('Daftar -> Detail (kirim data) -> simpan -> pop dengan result', (
    tester,
  ) async {
    await tester.pumpWidget(const EventKuApp());
    await bukaTab(tester, 'Event');

    // Event pertama (tanggal paling dekat) = Festival Kuliner Nusantara
    await tester.tap(find.text('Festival Kuliner Nusantara'));
    await tester.pumpAndSettle();

    // Halaman Detail menampilkan data event yang dikirim
    expect(find.text('Rundown Acara'), findsOneWidget);
    expect(find.text('Komunitas Jajan Semarang'), findsOneWidget);

    // Simpan -> Navigator.pop(context, true)
    await tester.tap(find.text('Simpan ke Agenda'));
    await tester.pumpAndSettle();

    expect(find.text('Daftar Event'), findsOneWidget);
    expect(
      find.text('"Festival Kuliner Nusantara" disimpan ke agenda'),
      findsOneWidget,
    );
    expect(AgendaStore.agenda.value.length, 1);

    // Event muncul di tab Agenda
    await bukaTab(tester, 'Agenda');
    expect(find.text('Festival Kuliner Nusantara'), findsOneWidget);

    // Buka lagi detailnya: tombol sudah berubah
    await tester.tap(find.text('Festival Kuliner Nusantara'));
    await tester.pumpAndSettle();
    expect(find.text('Sudah di Agenda'), findsOneWidget);
  });

  testWidgets('Tombol favorit di Detail', (tester) async {
    await tester.pumpWidget(const EventKuApp());
    await bukaTab(tester, 'Event');
    await tester.tap(find.text('Festival Kuliner Nusantara'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);
    await tester.tap(find.byTooltip('Favorit'));
    await tester.pump();
    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);

    // Kembali lewat tombol back (Navigator.pop tanpa result)
    await tester.tap(find.byTooltip('Kembali'));
    await tester.pumpAndSettle();
    expect(AgendaStore.agenda.value, isEmpty);
    expect(AgendaStore.favorit.value.length, 1);
  });

  testWidgets('Form Tambah Agenda: validasi lalu pop dengan data baru', (
    tester,
  ) async {
    await tester.pumpWidget(const EventKuApp());
    await bukaTab(tester, 'Agenda');

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Agenda'), findsOneWidget);

    // Judul kosong -> muncul pesan error
    await tester.tap(find.text('Simpan Agenda'));
    await tester.pumpAndSettle();
    expect(find.text('Judul agenda wajib diisi'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).first,
      'Belajar kelompok',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'Perpustakaan');
    await tester.tap(find.text('Simpan Agenda'));
    await tester.pumpAndSettle();

    // Kembali ke Agenda dan data baru tampil
    expect(find.text('Agenda Saya'), findsOneWidget);
    expect(find.text('Belajar kelompok'), findsOneWidget);
    expect(find.text('Agenda "Belajar kelompok" ditambahkan'), findsOneWidget);
  });

  testWidgets('Hapus agenda: geser lalu konfirmasi lewat AlertDialog', (
    tester,
  ) async {
    AgendaStore.tambah(Agenda(judul: 'Rapat panitia', tanggal: DateTime(2027)));
    await tester.pumpWidget(const EventKuApp());
    await bukaTab(tester, 'Agenda');

    // Geser lalu pilih Batal -> agenda tetap ada
    await tester.drag(find.text('Rapat panitia'), const Offset(-500, 0));
    await tester.pumpAndSettle();
    expect(find.text('Hapus agenda?'), findsOneWidget);
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(find.text('Rapat panitia'), findsOneWidget);
    expect(AgendaStore.agenda.value.length, 1);

    // Geser lagi lalu pilih Hapus -> agenda hilang
    await tester.drag(find.text('Rapat panitia'), const Offset(-500, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hapus'));
    await tester.pumpAndSettle();
    expect(AgendaStore.agenda.value, isEmpty);
    expect(find.text('Belum ada agenda.'), findsOneWidget);
  });

  testWidgets('Keluar dari form yang sudah diisi minta konfirmasi', (
    tester,
  ) async {
    await tester.pumpWidget(const EventKuApp());
    await bukaTab(tester, 'Agenda');

    // Form kosong: back langsung kembali tanpa dialog
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Agenda Saya'), findsOneWidget);

    // Form terisi: back memunculkan dialog
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Draft');
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Buang isian?'), findsOneWidget);

    await tester.tap(find.text('Lanjut mengisi'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Agenda'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Buang'));
    await tester.pumpAndSettle();
    expect(find.text('Agenda Saya'), findsOneWidget);
    expect(AgendaStore.agenda.value, isEmpty);
  });

  testWidgets('Profil -> Tentang lewat named route', (tester) async {
    await tester.pumpWidget(const EventKuApp());
    await bukaTab(tester, 'Profil');

    await tester.scrollUntilVisible(
      find.text('Tentang Aplikasi'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Tentang Aplikasi'));
    await tester.pumpAndSettle();
    expect(find.text('Fitur'), findsOneWidget);
  });
}
