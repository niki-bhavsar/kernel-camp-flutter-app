import 'dart:convert';

import 'package:kernel_camp/data/entity/model/holiday.dart';

HolidayListEntity holidayListEntityFromJson(String str) =>
    HolidayListEntity.fromJson(json.decode(str));

class HolidayListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<Holiday> holidayList;

  HolidayListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.holidayList,
  });

  factory HolidayListEntity.fromRawJson(String str) =>
      HolidayListEntity.fromJson(json.decode(str));

  factory HolidayListEntity.fromJson(Map<String, dynamic> json) =>
      HolidayListEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        holidayList: json["values"] == null
            ? []
            : List<Holiday>.from(
                json["values"].map((x) => Holiday.fromJson(x))),
      );
}
