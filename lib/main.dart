import 'package:flutter/material.dart';

import 'models/agenda.dart';
import 'models/event.dart';
import 'routes.dart';
import 'screens/about_screen.dart';
import 'screens/add_agenda_screen.dart';
import 'screens/event_detail_screen.dart';
import 'screens/main_navigation.dart';
import 'theme/app_theme.dart';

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
      theme: AppTheme.gelap,
      initialRoute: AppRoutes.beranda,
      // Named route tanpa data
      routes: {
        AppRoutes.beranda: (context) => const MainNavigation(),
        AppRoutes.tentang: (context) => const AboutScreen(),
      },
      // Named route yang mengirim / mengembalikan data
      onGenerateRoute: (settings) {
        switch (settings.name) {
          // Kirim objek Event lewat arguments, hasil pop berupa bool
          case AppRoutes.detail:
            final event = settings.arguments as Event;
            return MaterialPageRoute<bool>(
              settings: settings,
              builder: (context) => EventDetailScreen(event: event),
            );
          // Hasil pop berupa objek Agenda baru
          case AppRoutes.tambahAgenda:
            return MaterialPageRoute<Agenda>(
              settings: settings,
              builder: (context) => const AddAgendaScreen(),
            );
        }
        return null;
      },
    );
  }
}
