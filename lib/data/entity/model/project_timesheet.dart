import 'dart:convert';
import 'active_project_report.dart';

ProjectTimeSheet projectTimeSheetFromJson(String str) =>
    ProjectTimeSheet.fromJson(json.decode(str));

class ProjectTimeSheet {
  final String project;
  final List<ActiveProjectReport> reports;

  ProjectTimeSheet({
        required this.project,
    required this.reports
    });

  factory ProjectTimeSheet.fromJson(Map<String, dynamic> json) => ProjectTimeSheet(
    project: json["project"],
      reports: json["reports"] == null
          ? []
          : List<ActiveProjectReport>.from(json["reports"].map((x) => ActiveProjectReport.fromJson(x)))

      );

}
