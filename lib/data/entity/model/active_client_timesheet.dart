import 'dart:convert';
import 'package:kernel_camp/data/entity/model/active_client.dart';
import 'active_project_report.dart';

ActiveClientTimesheet activeClientTimesheetFromJson(String str) =>
    ActiveClientTimesheet.fromJson(json.decode(str));

class ActiveClientTimesheet {
  final ActiveClient client;
  final List<ActiveProjectReport> reports;

  ActiveClientTimesheet({required this.client, required this.reports});

  factory ActiveClientTimesheet.fromJson(Map<String, dynamic> json) => ActiveClientTimesheet(
      client: ActiveClient.fromJson(json["client"]),
      reports: json["reports"] == null
          ? []
          : List<ActiveProjectReport>.from(
              json["reports"].map((x) => ActiveProjectReport.fromJson(x))));
}
