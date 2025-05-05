import 'dart:convert';

import 'package:kernel_camp/extension/collections_extension.dart';

BillableHoursByDeveloperEntity billableHoursByDeveloperEntityFromJson(String str) =>
    BillableHoursByDeveloperEntity.fromJson(json.decode(str));

class BillableHoursByDeveloperEntity {
  final String message;
  final int status;
  final String method;
  final List<BillableHoursByDeveloper> values;

  BillableHoursByDeveloperEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.values,
  });

  factory BillableHoursByDeveloperEntity.fromJson(Map<String, dynamic> json) =>
      BillableHoursByDeveloperEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        values: List<BillableHoursByDeveloper>.from(
            json["values"].map((x) => BillableHoursByDeveloper.fromJson(x))),
      );
}

class BillableHoursByDeveloper {
  final String empId;
  final String empName;
  final String empRole;
  final double billableHours;
  final double nonBillableHours;
  final double ptoHours;
  final List<BillableTask> billableTasks;
  final List<BillableTask> nonBillableTasks;

  BillableHoursByDeveloper({
    required this.empId,
    required this.empName,
    required this.empRole,
    required this.billableHours,
    required this.nonBillableHours,
    required this.ptoHours,
    required this.billableTasks,
    required this.nonBillableTasks,
  });

  double get loggedHours => billableHours + nonBillableHours + ptoHours;

  factory BillableHoursByDeveloper.fromJson(Map<String, dynamic> json) => BillableHoursByDeveloper(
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

class BillableTask {
  final String taskNo;
  final String taskName;

  BillableTask({
    required this.taskNo,
    required this.taskName,
  });

  factory BillableTask.fromJson(Map<String, dynamic> json) => BillableTask(
        taskNo: json["task_no"],
        taskName: json["task_name"],
      );

  @override
  String toString() {
    return 'BillableTask{taskNo: $taskNo, taskName: $taskName }';
  }

  @override
  bool operator ==(Object other) {
    if (other is! BillableTask) return false;
    if (taskNo != other.taskNo) return false;
    if (taskName != other.taskName) return false;
    return true;
  }

  @override
  int get hashCode {
    var result = 17;
    result = 37 * result + taskNo.hashCode;
    result = 37 * result + taskName.hashCode;
    return result;
  }
}
