import 'package:flutter/material.dart';

import '../data/agenda_store.dart';
import '../models/agenda.dart';
import '../routes.dart';
import '../theme/app_theme.dart';
import '../widgets/event_data_builder.dart';

// Halaman Profil: identitas pembuat aplikasi dan info aplikasi.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          _buildKartuProfil(),
          const SizedBox(height: 16),
          _buildStatistik(),
          const SizedBox(height: 24),
          const Text(
            'Data Mahasiswa',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          const _InfoTile(
            icon: Icons.badge_rounded,
            label: 'NIM',
            nilai: '223250047',
          ),
          const _InfoTile(
            icon: Icons.school_rounded,
            label: 'Kelas',
            nilai: 'Prodi TI Reguler Sore',
          ),
          const _InfoTile(
            icon: Icons.account_balance_rounded,
            label: 'Kampus',
            nilai: 'Universitas AKI Semarang',
          ),
          const SizedBox(height: 14),
          const Text(
            'Aplikasi',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          _InfoTile(
            icon: Icons.info_rounded,
            label: 'Tentang Aplikasi',
            nilai: 'EventKu Planner',
            onTap: () => Navigator.pushNamed(context, AppRoutes.tentang),
          ),
          const _InfoTile(
            icon: Icons.verified_rounded,
            label: 'Versi',
            nilai: '1.0.0',
          ),
        ],
      ),
    );
  }

  Widget _buildKartuProfil() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.aksen, Color(0xFF7A4DFF)],
        ),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: Color(0x33FFFFFF),
            child: Text(
              'HZ',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Heydie Zuliansyah',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 4),
                Text(
                  'Mahasiswa Teknik Informatika',
                  style: TextStyle(fontSize: 13, color: Color(0xFFE3E8FF)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistik() {
    return Row(
      children: [
        Expanded(
          child: EventDataBuilder(
            loading: _buildKotakAngka('-', 'Event'),
            builder: (context, data, _) =>
                _buildKotakAngka('${data.events.length}', 'Event'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ValueListenableBuilder<Set<String>>(
            valueListenable: AgendaStore.favorit,
            builder: (context, favorit, _) =>
                _buildKotakAngka('${favorit.length}', 'Favorit'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ValueListenableBuilder<List<Agenda>>(
            valueListenable: AgendaStore.agenda,
            builder: (context, agenda, _) =>
                _buildKotakAngka('${agenda.length}', 'Agenda'),
          ),
        ),
      ],
    );
  }

  Widget _buildKotakAngka(String angka, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.kartu,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            angka,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppColors.teksRedup),
          ),
        ],
      ),
    );
  }
}

// Baris info dengan ikon (custom widget kecil khusus halaman Profil)
class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String nilai;
  final VoidCallback? onTap;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.nilai,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          onTap: onTap,
          trailing: onTap == null
              ? null
              : const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.teksRedup,
                ),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.kartu2,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.aksen2, size: 20),
          ),
          title: Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppColors.teksRedup),
          ),
          subtitle: Text(
            nilai,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
