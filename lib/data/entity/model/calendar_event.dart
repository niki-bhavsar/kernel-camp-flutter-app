import 'dart:convert';
import '../../../util/intl_util.dart';

CalendarEvent calendarHolidayFromJson(String str) =>
    CalendarEvent.fromJson(json.decode(str));

class CalendarEvent {
  final DateTime eventDate;
  final String? eventType;
  final String? title;

  CalendarEvent({
    required this.eventDate,
    this.eventType,
    this.title,
  });

  factory CalendarEvent.fromJson(Map<String, dynamic> json) => CalendarEvent(
        eventDate:
            IntlUtil.parseWorkAnniversary(json["start_date"]) as DateTime,
        eventType: json["event_type"],
        title: json["title"],
      );
}
