import 'package:flutter/material.dart';

import '../data/agenda_store.dart';
import '../models/event.dart';

// Dipanggil setelah halaman Detail ditutup.
// [hasil] adalah nilai yang dikirim lewat Navigator.pop(context, hasil).
void tanganiHasilDetail(BuildContext context, Event event, bool? hasil) {
  if (hasil != true || !context.mounted) return;

  AgendaStore.tambahDariEvent(event);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text('"${event.title}" disimpan ke agenda'),
      ),
    );
}
