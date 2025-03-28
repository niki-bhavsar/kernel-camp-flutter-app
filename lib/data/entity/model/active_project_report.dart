import 'dart:convert';

import 'package:kernel_camp/data/entity/billable_hours_by_developer.dart';
import 'package:kernel_camp/extension/collections_extension.dart';

ActiveProjectReport activeProjectReportFromJson(String str) =>
    ActiveProjectReport.fromJson(json.decode(str));

class ActiveProjectReport {
  final String empDepartment;
  final String empId;
  final String empName;
  final String empRole;
  final double nonBillableHours;
  final double ptoHours;
  final double billableHours;
  final List<BillableTask> billableTasks;
  final List<BillableTask> nonBillableTasks;

  ActiveProjectReport({
    required this.billableHours,
    required this.empDepartment,
    required this.empId,
    required this.empName,
    required this.empRole,
    required this.nonBillableHours,
    required this.ptoHours,
    required this.billableTasks,
    required this.nonBillableTasks,
  });

  double totalHours() {
    return billableHours + nonBillableHours + ptoHours;
  }

  // String fullName() => "$firstName $lastName".trim();

  factory ActiveProjectReport.fromJson(Map<String, dynamic> json) => ActiveProjectReport(
        empDepartment: json["emp_department"],
        empId: json["emp_id"],
        empName: json["emp_name"],
        empRole: json["emp_role"],
        billableHours: json.parseDouble("billable_hours"),
        nonBillableHours: json.parseDouble("non_billable_hours"),
        ptoHours: json.parseDouble("pto_hours"),
        billableTasks: json["billable_tasks"] == null
            ? []
            : List<BillableTask>.from(json["billable_tasks"].map((x) => BillableTask.fromJson(x))),
        nonBillableTasks: json["non_billable_tasks"] == null
            ? []
            : List<BillableTask>.from(
                json["non_billable_tasks"]?.map((x) => BillableTask.fromJson(x))),
      );
}
