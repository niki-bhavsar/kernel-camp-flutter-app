import 'dart:convert';
import 'package:kernel_camp/data/entity/model/active_client_timesheet.dart';

ActiveClientTimesheetListEntity activeClientTimesheetListEntityFromJson(String str) =>
    ActiveClientTimesheetListEntity.fromJson(json.decode(str));

class ActiveClientTimesheetListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<ActiveClientTimesheet> values;

  ActiveClientTimesheetListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.values,
  });

  factory ActiveClientTimesheetListEntity.fromRawJson(String str) =>
      ActiveClientTimesheetListEntity.fromJson(json.decode(str));

  factory ActiveClientTimesheetListEntity.fromJson(Map<String, dynamic> json) =>
      ActiveClientTimesheetListEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        values: json["values"] == null
            ? []
            : List<ActiveClientTimesheet>.from(
                json["values"].map((x) => ActiveClientTimesheet.fromJson(x))),
      );
}
