import 'dart:convert';
import 'model/active_project_timesheet.dart';

ActiveProjectTimesheetListEntity activeProjectTimesheetListEntityFromJson(String str) =>
    ActiveProjectTimesheetListEntity.fromJson(json.decode(str));

class ActiveProjectTimesheetListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<ActiveProjectTimeSheet> activeProjectTimeSheetList;

  ActiveProjectTimesheetListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.activeProjectTimeSheetList,
  });

  factory ActiveProjectTimesheetListEntity.fromRawJson(String str) =>
      ActiveProjectTimesheetListEntity.fromJson(json.decode(str));

  factory ActiveProjectTimesheetListEntity.fromJson(Map<String, dynamic> json) =>
      ActiveProjectTimesheetListEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        activeProjectTimeSheetList: json["values"] == null
            ? []
            : List<ActiveProjectTimeSheet>.from(
                json["values"].map((x) => ActiveProjectTimeSheet.fromJson(x))),
      );
}
