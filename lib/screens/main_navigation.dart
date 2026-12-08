import 'package:flutter/material.dart';

import 'agenda_screen.dart';
import 'event_list_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

// Halaman induk yang berisi BottomNavigationBar.
// Setiap tab menampilkan salah satu halaman utama.
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _tabAktif = 0;

  final List<Widget> _halaman = const [
    HomeScreen(),
    EventListScreen(),
    AgendaScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _tabAktif, children: _halaman),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabAktif,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _tabAktif = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event_outlined),
            activeIcon: Icon(Icons.event_rounded),
            label: 'Event',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border_rounded),
            activeIcon: Icon(Icons.bookmark_rounded),
            label: 'Agenda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
