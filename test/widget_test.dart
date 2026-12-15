import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:eventku_planner/main.dart';

void main() {
  testWidgets('BottomNavigationBar bisa pindah tab', (tester) async {
    await tester.pumpWidget(const EventKuApp());

    expect(find.text('Halo, Heydie!'), findsOneWidget);

    await tester.tap(find.text('Agenda'));
    await tester.pumpAndSettle();
    expect(find.text('Belum ada agenda.'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Form tambah agenda akan tampil di sini.'), findsOneWidget);
  });

  testWidgets('Filter kategori di Daftar Event', (tester) async {
    await tester.pumpWidget(const EventKuApp());
    await tester.tap(find.text('Event'));
    await tester.pumpAndSettle();
    expect(find.text('8 event ditemukan'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Musik'));
    await tester.pumpAndSettle();
    expect(find.text('2 event ditemukan'), findsOneWidget);
  });
}
