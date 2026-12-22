import 'package:flutter/material.dart';

import '../data/agenda_store.dart';
import '../models/event.dart';
import '../theme/app_theme.dart';

// Halaman Detail Event.
// Menerima objek Event dari halaman sebelumnya (lewat konstruktor / arguments).
// Saat tombol "Simpan ke Agenda" ditekan, halaman ditutup dengan
// Navigator.pop(context, true) sehingga halaman sebelumnya tahu hasilnya.
class EventDetailScreen extends StatefulWidget {
  final Event event;

  const EventDetailScreen({super.key, required this.event});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  late bool _isFavorit;
  bool _isMengikuti = false;

  @override
  void initState() {
    super.initState();
    _isFavorit = AgendaStore.isFavorit(widget.event);
  }

  void _ubahFavorit() {
    AgendaStore.ubahFavorit(widget.event);
    setState(() => _isFavorit = !_isFavorit);
  }

  @override
  Widget build(BuildContext context) {
    final event = widget.event;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGambarHeader(event),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildLabel(event.category, AppColors.aksen2),
                      if (event.isGratis) _buildLabel('GRATIS', AppColors.pink),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    event.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildInfoEvent(event),
                  const SizedBox(height: 20),
                  _buildPenyelenggara(event),
                  const SizedBox(height: 24),
                  const Text(
                    'Tentang Event',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    event.description,
                    style: const TextStyle(
                      color: Color(0xFFC9CDD9),
                      fontSize: 14,
                      height: 1.7,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Rundown Acara',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 12),
                  for (final item in event.rundown)
                    _buildRundown(item[0], item[1]),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBarBawah(event),
    );
  }

  // Gambar besar + tombol kembali & favorit (Stack)
  Widget _buildGambarHeader(Event event) {
    return Stack(
      children: [
        Image.asset(
          event.imageAsset,
          height: 300,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Container(
          height: 300,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x66000000), Color(0x00000000), AppColors.latar],
              stops: [0.0, 0.45, 1.0],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTombolBulat(
                  icon: Icons.arrow_back_rounded,
                  tooltip: 'Kembali',
                  onPressed: () => Navigator.pop(context),
                ),
                _buildTombolBulat(
                  icon: _isFavorit
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  tooltip: 'Favorit',
                  color: _isFavorit ? AppColors.pink : Colors.white,
                  onPressed: _ubahFavorit,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTombolBulat({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
    Color color = Colors.white,
  }) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0x80000000),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon, color: color),
      ),
    );
  }

  Widget _buildLabel(String teks, Color warna) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: warna),
      ),
      child: Text(
        teks,
        style: TextStyle(
          color: warna,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // Tanggal, waktu, lokasi
  Widget _buildInfoEvent(Event event) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.kartu,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          _buildBarisInfo(
            Icons.calendar_month_rounded,
            'Tanggal',
            formatTanggalPanjang(event.date),
          ),
          const Divider(height: 24, color: AppColors.kartu2),
          _buildBarisInfo(Icons.access_time_rounded, 'Waktu', event.time),
          const Divider(height: 24, color: AppColors.kartu2),
          _buildBarisInfo(Icons.location_on_rounded, 'Lokasi', event.location),
        ],
      ),
    );
  }

  Widget _buildBarisInfo(IconData icon, String label, String nilai) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.kartu2,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.aksen2, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.teksRedup,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                nilai,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Penyelenggara + tombol ikuti
  Widget _buildPenyelenggara(Event event) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: [AppColors.aksen, AppColors.pink]),
          ),
          child: Text(
            event.organizer[0],
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Penyelenggara',
                style: TextStyle(fontSize: 12, color: AppColors.teksRedup),
              ),
              Text(
                event.organizer,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        OutlinedButton(
          onPressed: () => setState(() => _isMengikuti = !_isMengikuti),
          style: OutlinedButton.styleFrom(
            foregroundColor: _isMengikuti
                ? AppColors.teksRedup
                : AppColors.aksen2,
            side: BorderSide(
              color: _isMengikuti ? AppColors.teksRedup : AppColors.aksen2,
            ),
          ),
          child: Text(_isMengikuti ? 'Mengikuti' : 'Ikuti'),
        ),
      ],
    );
  }

  Widget _buildRundown(String jam, String kegiatan) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.kartu,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.kartu2,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              jam,
              style: const TextStyle(
                color: AppColors.aksen2,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(kegiatan, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }

  // Harga + tombol simpan ke agenda
  Widget _buildBarBawah(Event event) {
    final sudahDisimpan = AgendaStore.sudahDiAgenda(event);

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
      decoration: const BoxDecoration(
        color: AppColors.kartu,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Harga Tiket',
                  style: TextStyle(fontSize: 12, color: AppColors.teksRedup),
                ),
                Text(
                  formatHarga(event.price),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
              child: ElevatedButton.icon(
                // Kirim hasil "true" ke halaman sebelumnya
                onPressed: sudahDisimpan
                    ? null
                    : () => Navigator.pop(context, true),
                icon: Icon(
                  sudahDisimpan
                      ? Icons.check_rounded
                      : Icons.bookmark_add_rounded,
                ),
                label: Text(
                  sudahDisimpan ? 'Sudah di Agenda' : 'Simpan ke Agenda',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.aksen,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppColors.kartu2,
                  disabledForegroundColor: AppColors.teksRedup,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
