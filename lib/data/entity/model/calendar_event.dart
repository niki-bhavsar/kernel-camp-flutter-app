import 'dart:convert';

import '../../../util/intl_util.dart';

CalendarEventData calendarHolidayFromJson(String str) =>
    CalendarEventData.fromJson(json.decode(str));

class CalendarEventData {
  final DateTime eventDate;
  final String? eventType;
  final String? title;
  final String? backgroundColor;
  final String? textColor;
  final String? appColor;

  CalendarEventData(
      {required this.eventDate,
      this.eventType,
      this.title,
      this.backgroundColor,
      this.textColor,
      this.appColor});

  factory CalendarEventData.fromJson(Map<String, dynamic> json) => CalendarEventData(
        eventDate: IntlUtil.parseDate(json["start_date"]) as DateTime,
        eventType: json["event_type"],
        title: json["title"],
        backgroundColor: json["backgroundColor"],
        textColor: json["textColor"],
        appColor: json["appColor"],
      );
}
