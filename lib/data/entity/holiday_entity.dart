import 'dart:convert';

import 'package:kernel_camp/data/entity/model/holiday.dart';

HolidayEntity holidayEntityFromJson(String str) =>
    HolidayEntity.fromJson(json.decode(str));

class HolidayEntity {
  final String? message;
  final int? status;
  final String? method;
  final Holiday holiday;

  HolidayEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.holiday,
  });

  factory HolidayEntity.fromRawJson(String str) =>
      HolidayEntity.fromJson(json.decode(str));

  factory HolidayEntity.fromJson(Map<String, dynamic> json) =>
      HolidayEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        holiday: Holiday.fromJson(json["values"]),
      );
}
