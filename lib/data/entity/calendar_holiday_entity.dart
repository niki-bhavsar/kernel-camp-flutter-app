import 'dart:convert';
import 'model/calendar_event.dart';

CalendarEventEntity calendarEventEntityFromJson(String str) =>
    CalendarEventEntity.fromJson(json.decode(str));

class CalendarEventEntity {
  final String? message;
  final int? status;
  final String? method;
  final CalendarEvent eventList;

  CalendarEventEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.eventList,
  });

  factory CalendarEventEntity.fromRawJson(String str) =>
      CalendarEventEntity.fromJson(json.decode(str));

  factory CalendarEventEntity.fromJson(Map<String, dynamic> json) =>
      CalendarEventEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        eventList: CalendarEvent.fromJson(json["values"]),
      );
}
