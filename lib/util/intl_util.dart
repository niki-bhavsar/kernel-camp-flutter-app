import 'package:intl/intl.dart';

class IntlUtil {
  /// date format = 04/24/1992
  static DateTime? parseBirthDate(String? date) {
    if (date == null || date.isEmpty) return null;
    try {
      //07/09/1992
      DateFormat format = DateFormat("MM/dd/yyyy");
      if (date.contains("-")) {
        //1988-08-15
        format = DateFormat("yyyy-MM-dd");
      }
      return format.parse(date);
    } catch (ex) {
      return null;
    }
  }

  static String? convertDateToSting(DateTime? pickedDate) {
    if (pickedDate == null) return null;
    DateFormat format = DateFormat("yyyy-MM-dd");
    return format.format(pickedDate);
  }

  static String? calendarToSting(DateTime? pickedDate) {
    if (pickedDate == null) return null;
    DateFormat format = DateFormat("MMM dd, yyyy");
    return format.format(pickedDate);
  }

  // September 26, 2024, 10:24 AM
  static String? convertDateToStingLastAccessTime(DateTime? pickedDate) {
    if (pickedDate == null) return null;
    DateFormat format = DateFormat("MMMM dd, yyyy, hh:mm a");
    return format.format(pickedDate);
  }

  // "Monday, May 13, 2024",
  static String? convertToString(DateTime? date) {
    if (date == null) return null;
    DateFormat format = DateFormat("EEEE, MMM dd, yyyy");
    return format.format(date);
  }

  /// date format =  April
  static String? getMonth(DateTime? datetime) {
    if (datetime == null) return null;
    DateFormat format = DateFormat("MMM");
    return format.format(datetime);
  }

  static String? getWeekDay(DateTime? datetime) {
    if (datetime == null) return null;
    DateFormat format = DateFormat("EEEE");
    return format.format(datetime);
  }

  /// date format = 24 April
  static String? formatBirthDate(DateTime? datetime) {
    if (datetime == null) return null;
    DateFormat format = DateFormat("dd MMMM");
    return format.format(datetime);
  }

  static String? formatBirthDateWithYear(DateTime? datetime) {
    if (datetime == null) return null;
    DateFormat format = DateFormat("dd MMMM yyyy");
    return format.format(datetime);
  }

  /// date format = 24 April
  static String? timetrackerFormat(DateTime? datetime) {
    if (datetime == null) return null;
    DateFormat format = DateFormat("MMMM dd yyyy");
    return format.format(datetime);
  }

  static int? getAge(DateTime? birthDate) {
    if (birthDate == null) return 0;
    DateTime now = DateTime.now();
    int age = (now.year - birthDate.year);
    return age;
  }

  /// Work Anniversary format = 2023-10-2023
  static DateTime? parseWorkAnniversary(String? date) {
    if (date == null || date.isEmpty) return null;
    DateFormat format = DateFormat("yyyy-MM-dd");
    try {
      return format.parse(date);
    } catch (ex) {
      return null;
    }
  }

  /// Work Anniversary format = 2024-07-19 00:00:00
  static DateTime? parseDateTime(String? date) {
    if (date == null || date.isEmpty) return null;
    DateFormat format = DateFormat("yyyy-MM-dd HH:mm:ss");
    try {
      return format.parse(date);
    } catch (ex) {
      return null;
    }
  }

  /// Work Anniversary format = 2024-07-19 00:00:00
  static DateTime? parseToLocalDateTime(String? date) {
    if (date == null || date.isEmpty) return null;
    DateFormat format = DateFormat("yyyy-MM-dd HH:mm:ss");
    try {
      return format.parse(date, true).toLocal();
    } catch (ex) {
      return null;
    }
  }

  /// date format =  2020
  static String? getYear(String? date) {
    if (date == null || date.isEmpty) return null;
    DateFormat format = DateFormat("yyyy-MM-dd");
    DateTime datetime = format.parse(date);
    DateFormat newFormat = DateFormat("yyyy");
    return newFormat.format(datetime);
  }

  static int daysBetween(DateTime from, DateTime to) {
    from = DateTime(from.year, from.month, from.day);
    to = DateTime(to.year, to.month, to.day);
    return (to.difference(from).inHours / 24).round();
  }

  /// Work Anniversary format = 2023-10-2023
  static String? formatWorkAnniversary(DateTime? datetime) {
    if (datetime == null) return null;
    DateFormat format = DateFormat("dd MMMM yyyy");
    return format.format(datetime);
  }

  static String? formatTimeReport(DateTime? datetime) {
    if (datetime == null) return null;
    DateFormat format = DateFormat("yyyy-MM-dd");
    return format.format(datetime);
  }
}

extension DateHelpers on DateTime {
  bool get isToday {
    final now = DateTime.now();
    return now.day == day && now.month == month && now.year == year;
  }

  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return yesterday.day == day && yesterday.month == month && yesterday.year == year;
  }

  bool get isSameDayOfYear {
    final now = DateTime.now();
    return now.day == day && now.month == month;
  }

  DateTime get startOfYear {
    return DateTime(year);
  }

  DateTime get endOfYear {
    return DateTime(year, 12, 31);
  }

  String get relativeTime {
    DateTime now = DateTime.now();
    Duration difference = now.difference(this);
    if (difference.inSeconds < 0) {
      return 'Now';
    } else if (difference.inSeconds < 60) {
      return '${difference.inSeconds} seconds ago';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      int hours = difference.inHours;
      return '$hours hour${hours > 1 ? 's' : ''} ago';
    } else if (difference.inDays < 30) {
      int days = difference.inDays;
      return '$days day${days > 1 ? 's' : ''} ago';
    } else if (difference.inDays < 365) {
      int months = (difference.inDays / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    } else {
      int years = (difference.inDays / 365).floor();
      return '$years year${years > 1 ? 's' : ''} ago';
    }
  }

  DateTime addDays(int days) {
    return add(Duration(days: days));
  }
}
