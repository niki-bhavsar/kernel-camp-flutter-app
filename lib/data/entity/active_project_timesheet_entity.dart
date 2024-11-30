import 'dart:convert';

import 'model/active_project_timesheet.dart';

ActiveProjectTimesheetEntity activeProjectTimesheetEntityFromJson(String str) =>
    ActiveProjectTimesheetEntity.fromJson(json.decode(str));

class ActiveProjectTimesheetEntity {
  final String? message;
  final int? status;
  final String? method;
  final ActiveProjectTimeSheet activeProjectTimeSheet;

  ActiveProjectTimesheetEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.activeProjectTimeSheet,
  });

  factory ActiveProjectTimesheetEntity.fromRawJson(String str) =>
      ActiveProjectTimesheetEntity.fromJson(json.decode(str));

  factory ActiveProjectTimesheetEntity.fromJson(Map<String, dynamic> json) =>
      ActiveProjectTimesheetEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        activeProjectTimeSheet: ActiveProjectTimeSheet.fromJson(json["values"]),
      );
}
