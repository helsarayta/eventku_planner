import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventku_planner/main.dart';

void main() {
  testWidgets('BottomNavigationBar bisa pindah tab', (tester) async {
    await tester.pumpWidget(const EventKuApp());

    expect(find.text('Halo, selamat datang!'), findsOneWidget);

    await tester.tap(find.text('Agenda'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada agenda.'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Form tambah agenda akan tampil di sini.'), findsOneWidget);
  });
}
