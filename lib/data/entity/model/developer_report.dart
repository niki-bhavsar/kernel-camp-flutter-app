import 'dart:convert';
import 'package:kernel_camp/util/intl_util.dart';

DeveloperReport developerReportFromJson(String str) =>
    DeveloperReport.fromJson(json.decode(str));

class DeveloperReport {
  final String? empId;
  final String? empName;
  final DateTime endDate;
  final DateTime startDate;
  final String? empRole;
  final String? missingHours;
  final String? submittedHours;
  final int? totalHours;
  final String? extraHours;

  DeveloperReport({
    this.empId,
      this.empName,
      required this.endDate,
      required this.startDate,
      this.empRole,
        this.missingHours,
      this.submittedHours,
      this.totalHours,
      this.extraHours});

  factory DeveloperReport.fromJson(Map<String, dynamic> json) => DeveloperReport(
        empId: json["emp_id"],
        empName: json["emp_name"],
        endDate: IntlUtil.parseWorkAnniversary(json["end_date"]) as DateTime,
        startDate: IntlUtil.parseWorkAnniversary(json["start_date"]) as DateTime,
        empRole: json["emp_role"],
        missingHours: json["missing_hours"]?.toString(),
        submittedHours: json["submitted_hours"],
        totalHours: json["total_hours"],
        extraHours: json["extra_hours"]?.toString(),
      );
}
