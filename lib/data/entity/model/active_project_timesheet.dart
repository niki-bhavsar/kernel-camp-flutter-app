import 'dart:convert';
import 'active_project.dart';
import 'active_project_report.dart';

ActiveProjectTimeSheet activeProjectTimeSheetFromJson(String str) =>
    ActiveProjectTimeSheet.fromJson(json.decode(str));

class ActiveProjectTimeSheet {
  final ActiveProject? project;
  final List<ActiveProjectReport> reports;

  ActiveProjectTimeSheet({
        this.project,
    required this.reports
    });

  factory ActiveProjectTimeSheet.fromJson(Map<String, dynamic> json) => ActiveProjectTimeSheet(
    project: json["project"] == null
        ? null
        : ActiveProject.fromJson(json["project"]),
      reports: json["reports"] == null
          ? []
          : List<ActiveProjectReport>.from(json["reports"].map((x) => ActiveProjectReport.fromJson(x)))

      );

}
