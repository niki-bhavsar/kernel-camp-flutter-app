import 'dart:convert';
import 'package:kernel_camp/data/entity/model/developer_report.dart';

DeveloperReportListEntity developerReportListEntityFromJson(String str) =>
    DeveloperReportListEntity.fromJson(json.decode(str));

class DeveloperReportListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<DeveloperReport> developerReportList;

  DeveloperReportListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.developerReportList,
  });

  factory DeveloperReportListEntity.fromRawJson(String str) =>
      DeveloperReportListEntity.fromJson(json.decode(str));

  factory DeveloperReportListEntity.fromJson(Map<String, dynamic> json) =>
      DeveloperReportListEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        developerReportList: json["values"] == null
            ? []
            : List<DeveloperReport>.from(
                json["values"].map((x) => DeveloperReport.fromJson(x))),
      );
}
