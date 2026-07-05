import 'package:intl/intl.dart';

abstract final class AppDateFormatter {
  static String mediumDate(String apiTimestamp, String localeCode) {
    final dateTime = DateTime.tryParse(apiTimestamp.replaceFirst(" ", "T"));
    if (dateTime == null) return apiTimestamp;
    return DateFormat.yMMMd(localeCode).format(dateTime);
  }
}
