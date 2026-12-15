import 'event.dart';

// Model data untuk agenda pribadi.
// Agenda bisa berasal dari event yang disimpan, atau dibuat sendiri lewat form.
class Agenda {
  final String judul;
  final DateTime tanggal;
  final String lokasi;
  final String catatan;
  final Event? event; // terisi kalau agenda berasal dari event

  const Agenda({
    required this.judul,
    required this.tanggal,
    this.lokasi = '',
    this.catatan = '',
    this.event,
  });

  factory Agenda.dariEvent(Event event) {
    return Agenda(
      judul: event.title,
      tanggal: event.date,
      lokasi: event.location,
      catatan: event.time,
      event: event,
    );
  }
}
