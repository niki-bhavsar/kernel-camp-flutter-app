import 'dart:convert';

import 'package:kernel_camp/util/intl_util.dart';

TimeCard timeCardFromJson(String str) => TimeCard.fromJson(json.decode(str));

class TimeCard {
  final String? billableHours;
  final String? billComment;
  final String? clientId;
  final String? clientName;
  final String? employeeId;
  final String? empName;
  final String? empId;
  final String? prjName;
  final String? prjStatus;
  final String? projectId;
  final DateTime? taskDate;
  final String? taskDescription;
  final double taskHours;
  final String? taskIssue;
  final String? taskStatus;
  final String? taskTitle;
  final String? taskId;
  final String? taskNo;
  final String? trackerTaskId;
  final String? tskUserId;

  TimeCard({
    this.billableHours,
    this.billComment,
    this.clientId,
    this.clientName,
    this.employeeId,
    this.empName,
    this.empId,
    this.prjName,
    this.prjStatus,
    this.projectId,
    this.taskDate,
    this.taskDescription,
    this.taskHours = 0.0,
    this.taskIssue,
    this.taskStatus,
    this.taskTitle,
    this.taskId,
    this.taskNo,
    this.trackerTaskId,
    this.tskUserId,
  });

  factory TimeCard.fromJson(Map<String, dynamic> json) => TimeCard(
        billableHours: json["billableHours"],
        billComment: json["billcomment"],
        clientId: json["clientId"],
        clientName: json["clientname"],
        employeeId: json["employee_id"],
        empName: json["empname"],
        empId: json["emp_id"],
        prjName: json["prjname"],
        prjStatus: json["prjstatus"],
        projectId: json["project_id"],
        taskDate: IntlUtil.parseWorkAnniversary(json["taskDate"]),
        taskDescription: json["taskDescription"],
        taskHours: json["taskHours"] == null ? 0.0 : double.parse(json["taskHours"]),
        taskIssue: json["taskIssue"],
        taskStatus: json["taskStatus"],
        taskTitle: json["taskTitle"],
        taskId: json["task_id"],
        taskNo: json["task_no"],
        trackerTaskId: json["trackertask_id"],
        tskUserId: json["tsk_user_id"],
      );

  @override
  String toString() {
    return 'TimeCard{billableHours: $billableHours, billComment: $billComment, clientId: $clientId, clientName: $clientName, employeeId: $employeeId, empName: $empName, empId: $empId, prjName: $prjName, prjStatus: $prjStatus, projectId: $projectId, taskDate: $taskDate, taskDescription: $taskDescription, taskHours: $taskHours, taskIssue: $taskIssue, taskStatus: $taskStatus, taskTitle: $taskTitle, taskId: $taskId, taskNo: $taskNo, trackerTaskId: $trackerTaskId, tskUserId: $tskUserId}';
  }
}
