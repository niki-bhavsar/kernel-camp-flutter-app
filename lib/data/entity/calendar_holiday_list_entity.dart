import 'dart:convert';

import 'package:kernel_camp/data/entity/model/calendar_event.dart';

import '../../util/intl_util.dart';

CalendarEventListEntity eventListEntityFromJson(String str) =>
    CalendarEventListEntity.fromJson(json.decode(str));

class CalendarEventListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<CalendarEventData> eventList;

  CalendarEventListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.eventList,
  });

  factory CalendarEventListEntity.fromRawJson(String str) =>
      CalendarEventListEntity.fromJson(json.decode(str));

  factory CalendarEventListEntity.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> res = json;
    Map<String, dynamic> values = res["values"];

    List<Map<String, String>> eventValues = [{}];
    List<dynamic> anniversary = values["anniversary"];
    List<dynamic> birthdays = values["birthdays"];
    List<dynamic> holidays = values["holidays"];
    List<dynamic> leaves = values["leaves"];

    for (var ann in anniversary) {
      Map<String, String> dict = {};
      dict["title"] = ann["title"];
      dict["event_type"] = "anniversary";
      dict["start_date"] = ann["start"];
      dict["backgroundColor"] = ann["backgroundColor"];
      dict["appColor"] = ann["appColor"];
      dict["textColor"] = ann["textColor"];
      eventValues.add(dict);
    }
    for (var birth in birthdays) {
      Map<String, String> dict = {};
      dict["title"] = birth["title"];
      dict["event_type"] = "birthday";
      dict["start_date"] = birth["start"];
      dict["backgroundColor"] = birth["backgroundColor"];
      dict["appColor"] = birth["appColor"];
      dict["textColor"] = birth["textColor"];
      eventValues.add(dict);
    }
    for (var holi in holidays) {
      Map<String, String> dict = {};
      dict["title"] = holi["title"];
      dict["event_type"] = "holiday";
      dict["start_date"] = holi["start"];
      dict["backgroundColor"] = holi["backgroundColor"];
      dict["appColor"] = holi["appColor"];
      dict["textColor"] = holi["textColor"];
      eventValues.add(dict);
    }
    for (var leave in leaves) {
      DateTime startDate = IntlUtil.parseDate(leave["start"]) as DateTime;
      DateTime endDate = IntlUtil.parseDate(leave["end"]) as DateTime;
      if (startDate != endDate) {
        final difference = endDate.difference(startDate).inDays;
        for (var i = 0; i <= difference; i++) {
          Map<String, String> dict = {};
          DateTime betweenDate = startDate.add(Duration(days: i));
          String startDateString = IntlUtil.convertDateToSting(betweenDate) ?? leave["start"];
          dict["title"] = leave["title"];
          dict["event_type"] = "Leave";
          dict["start_date"] = startDateString;
          dict["backgroundColor"] = leave["backgroundColor"];
          dict["appColor"] = leave["appColor"];
          dict["textColor"] = leave["textColor"];
          eventValues.add(dict);
        }
      } else {
        Map<String, String> dict = {};
        dict["title"] = leave["title"];
        dict["event_type"] = "Leave";
        dict["start_date"] = leave["start"];
        dict["backgroundColor"] = leave["backgroundColor"];
        dict["appColor"] = leave["appColor"];
        dict["textColor"] = leave["textColor"];
        eventValues.add(dict);
      }
    }

    eventValues.removeAt(0);
    Map<String, dynamic> newResponse = {"values": eventValues};

    return CalendarEventListEntity(
      message: json["message"],
      status: json["status"],
      method: json["method"],
      eventList: newResponse["values"] == null
          ? []
          : List<CalendarEventData>.from(
              newResponse["values"].map((x) => CalendarEventData.fromJson(x))),
    );
  }
}
