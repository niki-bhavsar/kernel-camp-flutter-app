import 'dart:convert';

import 'package:kernel_camp/data/entity/model/leave_info.dart';

LeaveReportEntity leaveReportEntityFromJson(String str) =>
    LeaveReportEntity.fromJson(json.decode(str));

class LeaveReportEntity {
  final String? message;
  final int? status;
  final List<LeaveInfo> values;

  LeaveReportEntity({
    required this.message,
    required this.status,
    required this.values,
  });

  factory LeaveReportEntity.fromRawJson(String str) => LeaveReportEntity.fromJson(json.decode(str));

  factory LeaveReportEntity.fromJson(Map<String, dynamic> json) => LeaveReportEntity(
      message: json["message"],
      status: json["status"],
      values: json["values"] == null
          ? []
          : List<LeaveInfo>.from(json["values"].map((x) => LeaveInfo.fromJson(x))));
}
