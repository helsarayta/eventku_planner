import 'package:flutter/material.dart';

import '../models/event.dart';

// ===================== KATEGORI =====================

class Kategori {
  final String nama;
  final IconData icon;

  const Kategori(this.nama, this.icon);
}

const String semuaKategori = 'Semua';

const List<Kategori> kategoriList = [
  Kategori('Musik', Icons.music_note_rounded),
  Kategori('Kuliner', Icons.restaurant_rounded),
  Kategori('Olahraga', Icons.directions_run_rounded),
  Kategori('Seminar', Icons.mic_rounded),
  Kategori('Seni', Icons.palette_rounded),
  Kategori('Workshop', Icons.camera_alt_rounded),
  Kategori('Budaya', Icons.theater_comedy_rounded),
  Kategori(semuaKategori, Icons.grid_view_rounded),
];

// ===================== DATA EVENT (STATIS) =====================

final List<Event> eventList = [
  Event(
    id: 'musik-tahun-baru',
    title: 'Semarang Music Fest: Malam Tahun Baru',
    category: 'Musik',
    date: DateTime(2026, 12, 31),
    time: '18.00 - 00.30 WIB',
    location: 'Lapangan Simpang Lima, Semarang',
    price: 150000,
    organizer: 'Soundwave Production',
    imageAsset: 'assets/images/musik.jpg',
    isFeatured: true,
    description:
        'Rayakan malam pergantian tahun bersama band-band indie lokal hingga '
        'musisi papan atas nasional dalam satu panggung megah dengan tata '
        'lampu dan suara kelas konser. Tersedia area food court, merchandise '
        'booth, dan photo spot menarik.',
    rundown: [
      ['18.00', 'Open gate & registrasi tiket'],
      ['19.00', 'Penampilan band indie lokal'],
      ['21.30', 'Penampilan bintang tamu utama'],
      ['23.55', 'Countdown & pesta kembang api'],
    ],
  ),
  Event(
    id: 'kuliner-nusantara',
    title: 'Festival Kuliner Nusantara',
    category: 'Kuliner',
    date: DateTime(2026, 12, 19),
    time: '16.00 - 23.00 WIB',
    location: 'Kawasan Kota Lama, Semarang',
    price: 0,
    organizer: 'Komunitas Jajan Semarang',
    imageAsset: 'assets/images/kuliner.jpg',
    isFeatured: true,
    description:
        'Lebih dari 100 tenant kuliner dari berbagai daerah di Indonesia '
        'berkumpul di Kota Lama. Cicipi sate, lumpia, nasi kucing, hingga '
        'jajanan kekinian sambil menikmati suasana malam bangunan tua yang '
        'cantik dan live music akustik.',
    rundown: [
      ['16.00', 'Pembukaan bazar kuliner'],
      ['18.30', 'Demo masak bersama chef lokal'],
      ['19.30', 'Live music akustik'],
      ['23.00', 'Acara selesai'],
    ],
  ),
  Event(
    id: 'night-run',
    title: 'Semarang Night Run 10K',
    category: 'Olahraga',
    date: DateTime(2027, 1, 9),
    time: '18.30 - 22.00 WIB',
    location: 'Start: Balai Kota Semarang',
    price: 175000,
    organizer: 'Lari Bareng Semarang',
    imageAsset: 'assets/images/lari.jpg',
    isFeatured: true,
    description:
        'Lari malam sejauh 5K dan 10K melewati ikon-ikon Kota Semarang seperti '
        'Tugu Muda, Lawang Sewu, dan Simpang Lima. Setiap peserta mendapatkan '
        'jersey, BIB bernomor, medali finisher, dan refreshment di garis '
        'finish.',
    rundown: [
      ['18.30', 'Pengambilan race pack & pemanasan'],
      ['19.30', 'Flag off kategori 10K'],
      ['19.45', 'Flag off kategori 5K'],
      ['21.30', 'Pengumuman pemenang'],
    ],
  ),
  Event(
    id: 'tech-talk-ai',
    title: 'Tech Talk: AI untuk Mahasiswa',
    category: 'Seminar',
    date: DateTime(2026, 12, 23),
    time: '09.00 - 12.00 WIB',
    location: 'Gedung Auditorium Kampus',
    price: 25000,
    organizer: 'Himpunan Mahasiswa Informatika',
    imageAsset: 'assets/images/seminar.jpg',
    description:
        'Seminar teknologi yang membahas bagaimana mahasiswa bisa memanfaatkan '
        'Artificial Intelligence untuk belajar, membuat project, dan '
        'mempersiapkan karier. Peserta mendapatkan e-sertifikat, snack, dan '
        'kesempatan tanya jawab langsung dengan pembicara.',
    rundown: [
      ['08.30', 'Registrasi peserta'],
      ['09.00', 'Pembukaan & sambutan'],
      ['09.30', 'Materi utama & demo'],
      ['11.15', 'Sesi tanya jawab'],
    ],
  ),
  Event(
    id: 'pameran-warna-kota',
    title: 'Pameran Seni Rupa "Warna Kota"',
    category: 'Seni',
    date: DateTime(2026, 12, 26),
    time: '10.00 - 20.00 WIB',
    location: 'Galeri Seni Kota Lama',
    price: 20000,
    organizer: 'Kolektif Perupa Muda',
    imageAsset: 'assets/images/seni.jpg',
    description:
        'Pameran karya lukis, ilustrasi, dan instalasi dari 30 seniman muda '
        'yang mengangkat tema kehidupan kota. Pengunjung bisa berdiskusi '
        'langsung dengan seniman dan membeli karya favorit mereka.',
    rundown: [
      ['10.00', 'Galeri dibuka untuk umum'],
      ['13.00', 'Tur galeri bersama kurator'],
      ['16.00', 'Artist talk'],
      ['20.00', 'Galeri ditutup'],
    ],
  ),
  Event(
    id: 'workshop-foto',
    title: 'Workshop Fotografi Jalanan',
    category: 'Workshop',
    date: DateTime(2026, 12, 20),
    time: '06.30 - 11.00 WIB',
    location: 'Kawasan Kota Lama, Semarang',
    price: 50000,
    organizer: 'Klub Foto Semarang',
    imageAsset: 'assets/images/fotografi.jpg',
    description:
        'Belajar teknik street photography langsung di lapangan: komposisi, '
        'membaca cahaya pagi, hingga cara memotret orang dengan sopan. Cocok '
        'untuk pemula, boleh membawa kamera apa saja termasuk kamera HP.',
    rundown: [
      ['06.30', 'Kumpul & briefing materi'],
      ['07.00', 'Hunting foto bersama mentor'],
      ['09.30', 'Review hasil foto'],
      ['10.30', 'Foto bersama & penutupan'],
    ],
  ),
  Event(
    id: 'jazz-di-taman',
    title: 'Jazz di Taman',
    category: 'Musik',
    date: DateTime(2027, 1, 2),
    time: '19.00 - 22.00 WIB',
    location: 'Taman Indonesia Kaya, Semarang',
    price: 0,
    organizer: 'Semarang Jazz Society',
    imageAsset: 'assets/images/jazz.jpg',
    description:
        'Malam santai ditemani alunan musik jazz di ruang terbuka hijau. '
        'Bawa tikar dan teman-temanmu, nikmati penampilan musisi jazz lokal '
        'di bawah langit malam Semarang. Gratis dan terbuka untuk umum!',
    rundown: [
      ['19.00', 'Penampilan pembuka'],
      ['20.00', 'Jam session musisi lokal'],
      ['21.15', 'Penampilan utama'],
      ['22.00', 'Acara selesai'],
    ],
  ),
  Event(
    id: 'wayang-kulit',
    title: 'Pagelaran Wayang Kulit',
    category: 'Budaya',
    date: DateTime(2027, 1, 16),
    time: '20.00 - 03.00 WIB',
    location: 'Pasar Semawis, Pecinan Semarang',
    price: 0,
    organizer: 'Paguyuban Seni Budaya Jawa',
    imageAsset: 'assets/images/wayang.jpg',
    description:
        'Pertunjukan wayang kulit semalam suntuk dengan iringan gamelan dan '
        'sinden. Lakon yang dibawakan diambil dari kisah Mahabharata. Acara '
        'ini menjadi kesempatan untuk mengenal dan melestarikan budaya Jawa.',
    rundown: [
      ['20.00', 'Pembukaan & gamelan pembuka'],
      ['21.00', 'Pagelaran wayang dimulai'],
      ['00.00', 'Goro-goro (sesi humor)'],
      ['03.00', 'Acara selesai'],
    ],
  ),
];

// Event unggulan untuk Beranda
List<Event> get eventUnggulan => eventList.where((e) => e.isFeatured).toList();

// Semua event diurutkan dari tanggal paling dekat
List<Event> get eventTerurut =>
    [...eventList]..sort((a, b) => a.date.compareTo(b.date));
