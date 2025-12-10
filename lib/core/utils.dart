import 'package:intl/intl.dart';

String formatDateTimeFromTimestamp(int ts) {
  final dt = DateTime.fromMillisecondsSinceEpoch(ts * 1000);
  return DateFormat('EEE, d MMM yyyy HH:mm').format(dt);
}
