# EventKu Planner

Tugas Akhir Pemrograman Perangkat Bergerak I (Flutter).

**Heydie Zuliansyah** · NIM 223250047 · Prodi TI Reguler Sore

Aplikasi untuk mencari event di Semarang dan mencatat agenda pribadi.

## Halaman
- Beranda
- Daftar Event
- Detail Event
- Agenda Saya
- Tambah Agenda
- Profil / Tentang

## Menjalankan
```
flutter pub get
flutter run
```

Ambil data dari REST API (opsional, kalau server tidak bisa dihubungi aplikasi memakai data statis):
```
flutter run --dart-define=API_URL=https://eventku-api.heydie.my.id
```

## Tes
```
flutter analyze
flutter test
```

## Dokumen
Semua ada di folder `docs/`:
- `Proposal_EventKu_Planner.pdf`: proposal singkat (minggu 1)
- `Wireframe_EventKu_Planner.pdf`: wireframe 6 halaman dan alur navigasi (minggu 1)
- `Laporan_EventKu_Planner.pdf`: laporan akhir (minggu 4)
- `Slide_EventKu_Planner.pptx` / `.pdf`: slide presentasi (minggu 4)
