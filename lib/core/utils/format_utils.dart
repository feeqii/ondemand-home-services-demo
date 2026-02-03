import 'package:intl/intl.dart';

String formatCurrency(num value) {
  final formatter = NumberFormat.simpleCurrency();
  return formatter.format(value);
}

String formatDate(DateTime date) {
  return DateFormat('EEE, MMM d').format(date);
}

String formatDateTime(DateTime date) {
  return DateFormat('EEE, MMM d • h:mm a').format(date);
}
