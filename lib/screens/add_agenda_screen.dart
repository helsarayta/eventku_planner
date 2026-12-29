import 'package:flutter/material.dart';

import '../models/agenda.dart';
import '../models/event.dart';
import '../theme/app_theme.dart';

// Halaman Tambah Agenda (form).
// Kalau disimpan, objek Agenda baru dikirim balik lewat
// Navigator.pop(context, agendaBaru).
class AddAgendaScreen extends StatefulWidget {
  const AddAgendaScreen({super.key});

  @override
  State<AddAgendaScreen> createState() => _AddAgendaScreenState();
}

class _AddAgendaScreenState extends State<AddAgendaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _lokasiController = TextEditingController();
  final _catatanController = TextEditingController();

  // Default: besok
  DateTime _tanggal = DateUtils.dateOnly(
    DateTime.now().add(const Duration(days: 1)),
  );

  @override
  void dispose() {
    _judulController.dispose();
    _lokasiController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final hariIni = DateUtils.dateOnly(DateTime.now());
    final dipilih = await showDatePicker(
      context: context,
      initialDate: _tanggal,
      firstDate: hariIni,
      lastDate: DateTime(hariIni.year + 2),
      helpText: 'Pilih tanggal agenda',
    );
    if (dipilih != null) setState(() => _tanggal = dipilih);
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;

    final agendaBaru = Agenda(
      judul: _judulController.text.trim(),
      tanggal: _tanggal,
      lokasi: _lokasiController.text.trim(),
      catatan: _catatanController.text.trim(),
    );
    Navigator.pop(context, agendaBaru);
  }

  bool get _adaIsian =>
      _judulController.text.trim().isNotEmpty ||
      _lokasiController.text.trim().isNotEmpty ||
      _catatanController.text.trim().isNotEmpty;

  // Dipanggil saat tombol back ditekan. Kalau form sudah diisi,
  // tampilkan AlertDialog supaya isian tidak hilang tanpa sengaja.
  Future<void> _konfirmasiKeluar() async {
    final keluar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.kartu,
        title: const Text('Buang isian?'),
        content: const Text('Agenda yang sedang diisi belum disimpan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Lanjut mengisi'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.pink),
            child: const Text('Buang'),
          ),
        ],
      ),
    );
    if (keluar == true && mounted) Navigator.pop(context);
  }

  InputDecoration _gayaInput(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.teksRedup),
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: AppColors.kartu,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _label(String teks) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 16),
      child: Text(
        teks,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // Kalau form masih kosong, back langsung menutup halaman.
      // Kalau sudah ada isian, tahan dulu dan minta konfirmasi.
      canPop: !_adaIsian,
      onPopInvokedWithResult: (sudahPop, _) {
        if (!sudahPop) _konfirmasiKeluar();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Tambah Agenda')),
        body: Form(
          key: _formKey,
          // Bangun ulang saat isian berubah supaya canPop ikut diperbarui
          onChanged: () => setState(() {}),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            children: [
              _label('Judul Agenda *'),
              TextFormField(
                controller: _judulController,
                textInputAction: TextInputAction.next,
                decoration: _gayaInput(
                  'Contoh: Nonton Jazz di Taman',
                  Icons.title,
                ),
                validator: (nilai) {
                  if (nilai == null || nilai.trim().isEmpty) {
                    return 'Judul agenda wajib diisi';
                  }
                  return null;
                },
              ),
              _label('Tanggal'),
              Material(
                color: AppColors.kartu,
                borderRadius: BorderRadius.circular(14),
                child: ListTile(
                  onTap: _pilihTanggal,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  leading: const Icon(Icons.calendar_month_rounded),
                  title: Text(formatTanggalPanjang(_tanggal)),
                  trailing: const Icon(
                    Icons.edit_calendar_rounded,
                    color: AppColors.aksen2,
                  ),
                ),
              ),
              _label('Lokasi'),
              TextFormField(
                controller: _lokasiController,
                textInputAction: TextInputAction.next,
                decoration: _gayaInput(
                  'Contoh: Taman Indonesia Kaya',
                  Icons.location_on_rounded,
                ),
              ),
              _label('Catatan'),
              TextFormField(
                controller: _catatanController,
                maxLines: 3,
                decoration: _gayaInput('Tulis catatan...', Icons.notes_rounded),
              ),
              const SizedBox(height: 28),
              ElevatedButton.icon(
                onPressed: _simpan,
                icon: const Icon(Icons.save_rounded),
                label: const Text(
                  'Simpan Agenda',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.aksen,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
