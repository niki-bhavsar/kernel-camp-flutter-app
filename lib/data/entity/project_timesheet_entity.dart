import 'dart:convert';

import 'package:kernel_camp/data/entity/model/project_timesheet.dart';

ProjectTimesheetEntity projectTimesheetEntityFromJson(String str) =>
    ProjectTimesheetEntity.fromJson(json.decode(str));

class ProjectTimesheetEntity {
  final String? message;
  final int? status;
  final String? method;
  final ProjectTimeSheet projectTimeSheet;

  ProjectTimesheetEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.projectTimeSheet,
  });

  factory ProjectTimesheetEntity.fromRawJson(String str) =>
      ProjectTimesheetEntity.fromJson(json.decode(str));

  factory ProjectTimesheetEntity.fromJson(Map<String, dynamic> json) => ProjectTimesheetEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        projectTimeSheet: ProjectTimeSheet.fromJson(json["values"]),
      );
}
