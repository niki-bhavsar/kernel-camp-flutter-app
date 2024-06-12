import 'dart:convert';

import 'package:kernel_camp/data/entity/model/calendar_event.dart';

CalendarEventListEntity eventListEntityFromJson(String str) =>
    CalendarEventListEntity.fromJson(json.decode(str));

class CalendarEventListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<CalendarEvent> eventList;

  CalendarEventListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.eventList,
  });

  factory CalendarEventListEntity.fromRawJson(String str) =>
      CalendarEventListEntity.fromJson(json.decode(str));

  factory CalendarEventListEntity.fromJson(Map<String, dynamic> json) =>
      CalendarEventListEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        eventList: json["values"] == null
            ? []
            : List<CalendarEvent>.from(json["values"].map((x) => CalendarEvent.fromJson(x))),
      );
}
