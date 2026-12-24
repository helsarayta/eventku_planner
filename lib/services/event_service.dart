import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/event.dart';

// Alamat backend diatur saat run/build, contoh:
//   flutter run --dart-define=API_URL=http://10.0.2.2:8080
// Kalau tidak diisi, aplikasi memakai data lokal saja.
const String apiUrlDariBuild = String.fromEnvironment('API_URL');

// Mengambil data event dari REST API Spring Boot.
class EventService {
  final String baseUrl;
  final http.Client _client;
  final Duration timeout;

  EventService(
    this.baseUrl, {
    http.Client? client,
    this.timeout = const Duration(seconds: 8),
  }) : _client = client ?? http.Client();

  // GET /api/events -> daftar semua event (sudah urut tanggal dari server)
  Future<List<Event>> ambilSemuaEvent() async {
    final res = await _client
        .get(Uri.parse('$baseUrl/api/events'))
        .timeout(timeout);

    if (res.statusCode == 429) {
      throw EventServiceException(
        'Terlalu banyak permintaan, coba lagi sebentar lagi.',
      );
    }
    if (res.statusCode != 200) {
      throw EventServiceException(
        'Server menjawab dengan kode ${res.statusCode}.',
      );
    }

    // utf8.decode supaya karakter seperti tanda kutip tetap benar
    final data = jsonDecode(utf8.decode(res.bodyBytes)) as List<dynamic>;
    return data.map((e) => Event.fromJson(e as Map<String, dynamic>)).toList();
  }
}

class EventServiceException implements Exception {
  final String pesan;
  EventServiceException(this.pesan);

  @override
  String toString() => pesan;
}
