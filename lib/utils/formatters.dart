import 'package:intl/intl.dart';

// Dibuat saat dipakai (setelah initializeDateFormatting di main).
String formatRupiah(int value) {
  final f = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );
  return f.format(value);
}

String formatDateTime(DateTime dt) {
  final f = DateFormat('dd MMM yyyy, HH:mm', 'id_ID');
  return f.format(dt);
}

DateTime dateOnly(DateTime dt) => DateTime(dt.year, dt.month, dt.day);
