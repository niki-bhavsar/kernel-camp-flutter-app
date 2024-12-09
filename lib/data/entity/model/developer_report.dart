import 'dart:convert';

import 'package:kernel_camp/extension/collections_extension.dart';
import 'package:kernel_camp/util/intl_util.dart';

DeveloperReport developerReportFromJson(String str) => DeveloperReport.fromJson(json.decode(str));

class DeveloperReport {
  final String empId;
  final String empName;
  final String empRole;
  final double missingHours;
  final double submittedHours;
  final double totalHours;
  final double extraHours;
  final DateTime endDate;
  final DateTime startDate;

  DeveloperReport({
    required this.empId,
    required this.empName,
    required this.endDate,
    required this.startDate,
    required this.empRole,
    required this.missingHours,
    required this.submittedHours,
    required this.totalHours,
    required this.extraHours,
  });

  factory DeveloperReport.fromJson(Map<String, dynamic> json) => DeveloperReport(
        empId: json["emp_id"],
        empName: json["emp_name"],
        endDate: IntlUtil.parseWorkAnniversary(json["end_date"]) as DateTime,
        startDate: IntlUtil.parseWorkAnniversary(json["start_date"]) as DateTime,
        empRole: json["emp_role"],
        missingHours: json.parseDouble("missing_hours"),
        submittedHours: json.parseDouble("submitted_hours"),
        totalHours: json.parseDouble("total_hours"),
        extraHours: json.parseDouble("extra_hours"),
      );
}
