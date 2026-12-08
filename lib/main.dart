import 'package:flutter/material.dart';

import 'screens/add_agenda_screen.dart';
import 'screens/event_detail_screen.dart';
import 'screens/main_navigation.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const EventKuApp());
}

class EventKuApp extends StatelessWidget {
  const EventKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EventKu Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3D7BFF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      // Halaman awal dan named route (dilengkapi di minggu 3)
      initialRoute: '/',
      routes: {
        '/': (context) => const MainNavigation(),
        '/detail': (context) => const EventDetailScreen(),
        '/tambah-agenda': (context) => const AddAgendaScreen(),
        '/tentang': (context) => const ProfileScreen(),
      },
    );
  }
}
