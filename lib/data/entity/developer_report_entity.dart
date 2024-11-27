import 'dart:convert';
import 'model/developer_report.dart';

DeveloperReportEntity developerReportEntityFromJson(String str) =>
    DeveloperReportEntity.fromJson(json.decode(str));

class DeveloperReportEntity {
  final String? message;
  final int? status;
  final String? method;
  final DeveloperReport developerReport;

  DeveloperReportEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.developerReport,
  });

  factory DeveloperReportEntity.fromRawJson(String str) =>
      DeveloperReportEntity.fromJson(json.decode(str));

  factory DeveloperReportEntity.fromJson(Map<String, dynamic> json) => DeveloperReportEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        developerReport: DeveloperReport.fromJson(json["values"]),
      );
}
