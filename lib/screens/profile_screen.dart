import 'package:flutter/material.dart';

// Halaman Profil / Tentang.
// Rencana minggu 2: foto profil, identitas, info aplikasi.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
              SizedBox(height: 16),
              Text(
                'Heydie Zuliansyah',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text('NIM 223250047'),
              Text('Prodi TI Reguler Sore'),
            ],
          ),
        ),
      ),
    );
  }
}
