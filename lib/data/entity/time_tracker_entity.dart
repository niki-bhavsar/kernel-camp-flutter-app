import 'dart:convert';

TimeTrackerEntity timeTrackerEntityFromJson(String str) =>
    TimeTrackerEntity.fromJson(json.decode(str));

class TimeTrackerEntity {
  final String? message;
  final int? status;

  TimeTrackerEntity({
    this.message,
    this.status,
  });

  factory TimeTrackerEntity.fromJson(Map<String, dynamic> json) =>
      TimeTrackerEntity(
        message: json["message"],
        status: json["status"],
      );
}
