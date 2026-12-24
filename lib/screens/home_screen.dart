import 'package:flutter/material.dart';

import '../data/event_data.dart';
import '../data/event_repository.dart';
import '../models/event.dart';
import '../theme/app_theme.dart';
import '../utils/hasil_detail.dart';
import '../widgets/category_tile.dart';
import '../widgets/event_card.dart';
import '../widgets/event_data_builder.dart';
import '../widgets/featured_event_card.dart';
import '../widgets/section_title.dart';
import 'event_detail_screen.dart';

// Halaman Beranda: sapaan, pencarian, event unggulan, grid kategori,
// dan event yang segera hadir.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _kataKunci = '';
  String _kategoriDipilih = semuaKategori;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool get _sedangMenyaring =>
      _kataKunci.isNotEmpty || _kategoriDipilih != semuaKategori;

  List<Event> _saring(List<Event> semua) {
    return semua.where((event) {
      final cocokKategori =
          _kategoriDipilih == semuaKategori ||
          event.category == _kategoriDipilih;
      final cocokCari = event.title.toLowerCase().contains(
        _kataKunci.toLowerCase(),
      );
      return cocokKategori && cocokCari;
    }).toList();
  }

  // Pindah ke Detail dengan Navigator.push + MaterialPageRoute,
  // objek event dikirim lewat konstruktor EventDetailScreen.
  Future<void> _bukaDetail(Event event) async {
    final hasil = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => EventDetailScreen(event: event)),
    );
    if (!mounted) return;
    tanganiHasilDetail(context, event, hasil);
  }

  void _resetSaringan() {
    setState(() {
      _kataKunci = '';
      _kategoriDipilih = semuaKategori;
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Layar lebar (tablet / landscape) memakai 8 kolom kategori
    final lebarLayar = MediaQuery.of(context).size.width;
    final jumlahKolom = lebarLayar >= 600 ? 8 : 4;

    return Scaffold(
      body: SafeArea(
        child: EventDataBuilder(
          // Loading pertama (hanya saat memakai server): header tetap tampil
          loading: Column(
            children: [
              _buildHeader(),
              _buildPencarian(),
              const Expanded(child: Center(child: CircularProgressIndicator())),
            ],
          ),
          builder: (context, data, memuat) => RefreshIndicator(
            // Tarik ke bawah untuk mengambil ulang data dari server
            onRefresh: EventRepository.muatUlang,
            child: _buildIsi(data, memuat, jumlahKolom),
          ),
        ),
      ),
    );
  }

  Widget _buildIsi(DataEvent data, bool memuat, int jumlahKolom) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          if (data.pakaiCadangan)
            BannerOffline(pesan: data.pesanError!, memuat: memuat),
          _buildPencarian(),
          if (_sedangMenyaring) ...[
            const SizedBox(height: 20),
            _buildGridKategori(jumlahKolom),
            const SizedBox(height: 12),
            _buildHasilSaring(data.events),
          ] else ...[
            const SizedBox(height: 16),
            const SectionTitle(title: 'Event Unggulan'),
            const SizedBox(height: 8),
            _buildEventUnggulan(data.unggulan),
            const SizedBox(height: 20),
            const SectionTitle(title: 'Kategori'),
            const SizedBox(height: 12),
            _buildGridKategori(jumlahKolom),
            const SizedBox(height: 16),
            const SectionTitle(title: 'Segera Hadir'),
            const SizedBox(height: 8),
            for (final event in data.events.take(3))
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: EventCard(event: event, onTap: () => _bukaDetail(event)),
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Halo, Heydie!',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 4),
                Text(
                  'Mau ikut event apa minggu ini?',
                  style: TextStyle(fontSize: 13, color: AppColors.teksRedup),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [AppColors.aksen, AppColors.pink],
              ),
            ),
            child: const CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.kartu2,
              child: Text(
                'HZ',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPencarian() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: _searchController,
        onChanged: (nilai) => setState(() => _kataKunci = nilai),
        decoration: InputDecoration(
          hintText: 'Cari event...',
          hintStyle: const TextStyle(color: AppColors.teksRedup),
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: _kataKunci.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _kataKunci = '');
                  },
                ),
          filled: true,
          fillColor: AppColors.kartu,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildEventUnggulan(List<Event> daftar) {
    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: daftar.length,
        separatorBuilder: (context, index) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 280,
            child: FeaturedEventCard(
              event: daftar[index],
              onTap: () => _bukaDetail(daftar[index]),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridKategori(int jumlahKolom) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: kategoriList.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: jumlahKolom,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 88,
      ),
      itemBuilder: (context, index) {
        final kategori = kategoriList[index];
        return CategoryTile(
          kategori: kategori,
          selected: _sedangMenyaring && kategori.nama == _kategoriDipilih,
          onTap: () => setState(() => _kategoriDipilih = kategori.nama),
        );
      },
    );
  }

  Widget _buildHasilSaring(List<Event> semua) {
    final hasil = _saring(semua);
    final judul = _kategoriDipilih == semuaKategori
        ? 'Hasil pencarian'
        : 'Event $_kategoriDipilih';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: '$judul (${hasil.length})',
          actionText: 'Reset',
          onAction: _resetSaringan,
        ),
        const SizedBox(height: 8),
        if (hasil.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Center(
              child: Text(
                'Event tidak ditemukan.',
                style: TextStyle(color: AppColors.teksRedup),
              ),
            ),
          )
        else
          for (final event in hasil)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: EventCard(event: event, onTap: () => _bukaDetail(event)),
            ),
      ],
    );
  }
}
