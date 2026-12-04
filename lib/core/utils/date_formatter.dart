import 'package:intl/intl.dart';

class DateFormatter {
  static final DateFormat _dmyFormat = DateFormat('dd-MM-yyyy');
  static final DateFormat _ddmyFormat = DateFormat('EEE, dd-MM-yyyy');
  static final DateFormat _time12hFormat = DateFormat('hh:mm a');
  static final DateFormat _fullDateFormat = DateFormat('EEEE, d MMM y');

  static String dmy(DateTime date) {
    return _dmyFormat.format(date);
  }

  static String ddmy(DateTime date) {
    return _ddmyFormat.format(date);
  }

  static String time12h(DateTime date) {
    return _time12hFormat.format(date);
  }

  static String fullDate(DateTime date) {
    return _fullDateFormat.format(date);
  }

  static String get dateNow {
    return _dmyFormat.format(DateTime.now());
  }
}
