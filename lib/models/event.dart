// Model data untuk satu event
class Event {
  final String id;
  final String title;
  final String category;
  final DateTime date;
  final String time;
  final String location;
  final int price; // 0 = gratis
  final String organizer;
  final String imageAsset;
  final bool isFeatured;
  final String description;
  final List<List<String>> rundown; // isi: [jam, kegiatan]

  const Event({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.time,
    required this.location,
    required this.price,
    required this.organizer,
    required this.imageAsset,
    required this.description,
    required this.rundown,
    this.isFeatured = false,
  });

  bool get isGratis => price == 0;

  // Membuat Event dari JSON backend (GET /api/events).
  // Contoh tanggal dari server: "2026-12-31".
  factory Event.fromJson(Map<String, dynamic> json) {
    final rundownJson = (json['rundown'] as List<dynamic>? ?? const []);
    return Event(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      date: DateTime.parse(json['date'] as String),
      time: json['time'] as String,
      location: json['location'] as String,
      price: (json['price'] as num).toInt(),
      organizer: json['organizer'] as String,
      imageAsset: json['imageAsset'] as String,
      isFeatured: json['isFeatured'] as bool? ?? false,
      description: json['description'] as String,
      rundown: [
        for (final r in rundownJson)
          [
            (r as Map<String, dynamic>)['jam'] as String,
            r['kegiatan'] as String,
          ],
      ],
    );
  }
}

const List<String> namaHari = [
  'Senin',
  'Selasa',
  'Rabu',
  'Kamis',
  'Jumat',
  'Sabtu',
  'Minggu',
];

const List<String> namaBulan = [
  'Januari',
  'Februari',
  'Maret',
  'April',
  'Mei',
  'Juni',
  'Juli',
  'Agustus',
  'September',
  'Oktober',
  'November',
  'Desember',
];

// Contoh: "Sabtu, 19 Desember 2026"
String formatTanggalPanjang(DateTime t) {
  return '${namaHari[t.weekday - 1]}, ${t.day} ${namaBulan[t.month - 1]} ${t.year}';
}

// Contoh: "19 Des 2026"
String formatTanggalPendek(DateTime t) {
  return '${t.day} ${namaBulan[t.month - 1].substring(0, 3)} ${t.year}';
}

// Contoh: "DES"
String singkatanBulan(DateTime t) {
  return namaBulan[t.month - 1].substring(0, 3).toUpperCase();
}

// Mengubah angka menjadi format harga, contoh: 150000 -> "Rp 150.000"
String formatHarga(int harga) {
  if (harga == 0) return 'Gratis';
  final angka = harga.toString();
  final hasil = StringBuffer();
  for (var i = 0; i < angka.length; i++) {
    if (i > 0 && (angka.length - i) % 3 == 0) hasil.write('.');
    hasil.write(angka[i]);
  }
  return 'Rp $hasil';
}
