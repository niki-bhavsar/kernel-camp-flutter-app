import 'dart:convert';

import 'package:kernel_camp/extension/collections_extension.dart';

MissingHoursByDeveloperEntity missingHoursByDeveloperEntityFromJson(String str) =>
    MissingHoursByDeveloperEntity.fromJson(json.decode(str));

class MissingHoursByDeveloperEntity {
  final String message;
  final int status;
  final String method;
  final List<MissingHoursByDeveloper> values;

  MissingHoursByDeveloperEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.values,
  });

  factory MissingHoursByDeveloperEntity.fromJson(Map<String, dynamic> json) =>
      MissingHoursByDeveloperEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        values: List<MissingHoursByDeveloper>.from(
            json["values"].map((x) => MissingHoursByDeveloper.fromJson(x))),
      );
}

class MissingHoursByDeveloper {
  final String empId;
  final String empName;
  final String empRole;
  final double submittedHours;
  final DateTime startDate;
  final DateTime endDate;
  final double totalHours;
  final double extraHours;
  final double missingHours;

  MissingHoursByDeveloper({
    required this.empId,
    required this.empName,
    required this.empRole,
    required this.submittedHours,
    required this.startDate,
    required this.endDate,
    required this.totalHours,
    required this.extraHours,
    required this.missingHours,
  });

  factory MissingHoursByDeveloper.fromJson(Map<String, dynamic> json) => MissingHoursByDeveloper(
        empId: json["emp_id"],
        empName: json["emp_name"],
        empRole: json["emp_role"],
        startDate: DateTime.parse(json["start_date"]),
        endDate: DateTime.parse(json["end_date"]),
        missingHours: json.parseDouble("missing_hours"),
        submittedHours: json.parseDouble("submitted_hours"),
        totalHours: json.parseDouble("total_hours"),
        extraHours: json.parseDouble("extra_hours"),
      );
}
