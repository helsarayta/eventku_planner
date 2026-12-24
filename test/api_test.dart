import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:eventku_planner/data/agenda_store.dart';
import 'package:eventku_planner/data/event_repository.dart';
import 'package:eventku_planner/main.dart';
import 'package:eventku_planner/models/event.dart';
import 'package:eventku_planner/services/event_service.dart';

// Contoh response GET /api/events dari backend Spring Boot (2 event saja)
final List<Map<String, dynamic>> contohJson = [
  {
    'id': 'jazz-di-taman',
    'title': 'Jazz di Taman',
    'category': 'Musik',
    'date': '2027-01-02',
    'time': '19.00 - 22.00 WIB',
    'location': 'Taman Indonesia Kaya, Semarang',
    'price': 0,
    'organizer': 'Semarang Jazz Society',
    'imageAsset': 'assets/images/jazz.jpg',
    'isFeatured': false,
    'description': 'Malam santai ditemani alunan musik jazz.',
    'rundown': [
      {'jam': '19.00', 'kegiatan': 'Penampilan pembuka'},
      {'jam': '22.00', 'kegiatan': 'Acara selesai'},
    ],
  },
  {
    'id': 'event-dari-server',
    'title': 'Event Khusus dari Server',
    'category': 'Seminar',
    'date': '2026-12-28',
    'time': '09.00 - 11.00 WIB',
    'location': 'Aula Kampus',
    'price': 30000,
    'organizer': 'Panitia "Uji"',
    'imageAsset': 'assets/images/seminar.jpg',
    'isFeatured': true,
    'description': 'Event ini hanya ada di server.',
    'rundown': [],
  },
];

MockClient serverOk() => MockClient(
  (req) async => http.Response.bytes(
    utf8.encode(jsonEncode(contohJson)),
    200,
    headers: {'content-type': 'application/json'},
  ),
);

MockClient serverError(int kode) =>
    MockClient((req) async => http.Response('{"status":$kode}', kode));

MockClient serverMati() =>
    MockClient((req) async => throw http.ClientException('Connection refused'));

void main() {
  group('Event.fromJson', () {
    test('mengubah JSON backend menjadi Event', () {
      final e = Event.fromJson(contohJson[0]);
      expect(e.id, 'jazz-di-taman');
      expect(e.date, DateTime(2027, 1, 2));
      expect(e.isGratis, isTrue);
      expect(e.rundown, [
        ['19.00', 'Penampilan pembuka'],
        ['22.00', 'Acara selesai'],
      ]);
    });
  });

  group('EventService', () {
    test('status 200 -> daftar event', () async {
      final s = EventService('http://api.test', client: serverOk());
      final hasil = await s.ambilSemuaEvent();
      expect(hasil.map((e) => e.id), ['jazz-di-taman', 'event-dari-server']);
      expect(hasil[1].organizer, 'Panitia "Uji"');
    });

    test('memanggil endpoint /api/events', () async {
      Uri? dipanggil;
      final client = MockClient((req) async {
        dipanggil = req.url;
        return http.Response('[]', 200);
      });
      await EventService('http://api.test', client: client).ambilSemuaEvent();
      expect(dipanggil.toString(), 'http://api.test/api/events');
    });

    test('status 429 -> pesan rate limit', () async {
      final s = EventService('http://api.test', client: serverError(429));
      expect(
        s.ambilSemuaEvent(),
        throwsA(
          isA<EventServiceException>().having(
            (e) => e.pesan,
            'pesan',
            contains('Terlalu banyak'),
          ),
        ),
      );
    });

    test('status 500 -> EventServiceException', () async {
      final s = EventService('http://api.test', client: serverError(500));
      expect(s.ambilSemuaEvent(), throwsA(isA<EventServiceException>()));
    });
  });

  group('EventRepository', () {
    tearDown(() => EventRepository.pakaiServiceUntukTes(null));

    test('error dari server (500) tidak dicoba ulang', () async {
      var panggilan = 0;
      final client = MockClient((req) async {
        panggilan++;
        return http.Response('{}', 500);
      });
      EventRepository.pakaiServiceUntukTes(
        EventService('http://api.test', client: client),
      );
      final data = await EventRepository.muatan.value;
      expect(data.sumber, SumberData.lokal);
      expect(data.pesanError, contains('500'));
      expect(panggilan, 1); // langsung pakai data lokal, tanpa ulang
    });
  });

  group('Aplikasi dengan backend', () {
    setUp(AgendaStore.reset);
    // Kembalikan ke mode lokal supaya tes lain tidak terpengaruh
    tearDown(() => EventRepository.pakaiServiceUntukTes(null));

    Future<void> bukaTabEvent(WidgetTester tester) async {
      await tester.tap(find.text('Event').last);
      await tester.pumpAndSettle();
    }

    testWidgets('server OK -> data dari server tampil tanpa banner', (
      tester,
    ) async {
      EventRepository.pakaiServiceUntukTes(
        EventService('http://api.test', client: serverOk()),
      );
      await tester.pumpWidget(const EventKuApp());
      await tester.pumpAndSettle();

      expect(find.textContaining('data offline'), findsNothing);
      await bukaTabEvent(tester);
      expect(find.text('2 event ditemukan'), findsOneWidget);
      // Event yang hanya ada di server ikut tampil, urut tanggal (28 Des duluan)
      expect(find.text('Event Khusus dari Server'), findsOneWidget);
    });

    testWidgets('server mati -> data lokal + banner, lalu Coba lagi berhasil', (
      tester,
    ) async {
      EventRepository.pakaiServiceUntukTes(
        EventService('http://api.test', client: serverMati()),
      );
      await tester.pumpWidget(const EventKuApp());
      await tester.pumpAndSettle();

      // Beranda tetap terisi dari data lokal, dengan banner offline
      expect(find.textContaining('data offline'), findsOneWidget);
      await bukaTabEvent(tester);
      expect(find.text('8 event ditemukan'), findsOneWidget);

      // Server hidup lagi, pengguna menekan "Coba lagi"
      EventRepository.pakaiServiceUntukTes(
        EventService('http://api.test', client: serverOk()),
      );
      await tester.pumpAndSettle();
      expect(find.text('2 event ditemukan'), findsOneWidget);
      expect(find.textContaining('data offline'), findsNothing);
    });

    testWidgets('tombol Coba lagi memanggil server ulang', (tester) async {
      var jumlahPanggilan = 0;
      var hidup = false;
      final client = MockClient((req) async {
        jumlahPanggilan++;
        if (!hidup) throw http.ClientException('Connection refused');
        return http.Response.bytes(utf8.encode(jsonEncode(contohJson)), 200);
      });
      EventRepository.pakaiServiceUntukTes(
        EventService('http://api.test', client: client),
      );
      await tester.pumpWidget(const EventKuApp());
      await tester.pumpAndSettle();
      // Gagal -> dicoba ulang otomatis 1 kali -> baru pakai data lokal
      expect(jumlahPanggilan, 2);

      hidup = true;
      await tester.tap(find.widgetWithText(TextButton, 'Coba lagi').first);
      await tester.pumpAndSettle();

      expect(jumlahPanggilan, 3);
      expect(find.textContaining('data offline'), findsNothing);
    });
  });
}
