import 'package:intl/intl.dart';

class TimeUtils {
  TimeUtils._();

  static String formatTimestamp(String? isoTimestamp) {
    if (isoTimestamp == null || isoTimestamp.isEmpty) return "";

    return DateFormat('yyyy-MM-dd HH:mm:ss').format(
      DateTime.parse(isoTimestamp).toLocal(),
    );
  }
}
