import 'dart:convert';

ActiveProjectReport activeProjectReportFromJson(String str) =>
    ActiveProjectReport.fromJson(json.decode(str));

class ActiveProjectReport {
  final String? billableHours;
  final String? empDepartment;
  final String? empId;
  final String? empName;
  final String? empRole;
  final String? nonBillableHours;
  final String? ptoHours;

  ActiveProjectReport(
      {this.billableHours,
      this.empDepartment,
      this.empId,
      this.empName,
      this.empRole,
      this.nonBillableHours,
      this.ptoHours});

  factory ActiveProjectReport.fromJson(Map<String, dynamic> json) => ActiveProjectReport(
      billableHours: json["billable_hours"].toString(),
      empDepartment: json["emp_department"],
      empId: json["emp_id"],
      empName: json["emp_name"],
      empRole: json["emp_role"],
      nonBillableHours: json["non_billable_hours"].toString(),
      ptoHours: json["pto_hours"].toString());
}
