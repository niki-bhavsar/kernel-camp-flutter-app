import 'dart:convert';

TimeOffTrackerEntity timeOffTrackerEntityFromJson(String str) =>
    TimeOffTrackerEntity.fromJson(json.decode(str));

class TimeOffTrackerEntity {
  final String? message;
  final int? status;
  final String? method;

  TimeOffTrackerEntity({
    this.message,
    this.status,
    this.method
  });

  factory TimeOffTrackerEntity.fromRawJson(String str) =>
      TimeOffTrackerEntity.fromJson(json.decode(str));

  factory TimeOffTrackerEntity.fromJson(Map<String, dynamic> json) => TimeOffTrackerEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
      );
}
