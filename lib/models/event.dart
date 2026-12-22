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
