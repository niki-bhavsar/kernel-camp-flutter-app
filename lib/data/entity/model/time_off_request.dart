import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/leave_info.dart';
import 'package:kernel_camp/data/entity/model/workflow.dart';

import '../../../util/intl_util.dart';

TimeOffRequest timeOffRequestFromJson(String str) => TimeOffRequest.fromJson(json.decode(str));

class TimeOffRequest {
  final String? actionStatus;
  final int? cancelRequest;
  final String? details;
  final DateTime endDate;
  final String? hours;
  final int? leaveDay;
  final LeaveInfo? leaveInfo;
  final String? leaveType;
  final String? officeLocation;
  final String? requestedBy;
  final DateTime startDate;
  final String? status;
  final String? timeoffId;
  final String? userName;
  final List<WorkFlow> workflow;

  TimeOffRequest(
      {this.actionStatus,
      this.cancelRequest,
      this.details,
      required this.endDate,
      this.hours,
      this.leaveDay,
      this.leaveInfo,
      this.leaveType,
      this.officeLocation,
      this.requestedBy,
      required this.startDate,
      this.status,
      this.timeoffId,
      this.userName,
      required this.workflow});

  String leaveTypeString() {
    String leaveFullType = "";
    if (leaveType == "CL") {
      leaveFullType = "Casual Leave";
    } else if (leaveType == "SL") {
      leaveFullType = "Sick Leave";
    } else if (leaveType == "PL") {
      leaveFullType = "Paid Leave";
    } else if (leaveType == "ML") {
      leaveFullType = "Maternity";
    }
    return leaveFullType;
  }

  Color statusColor() {
    Color statusColor;
    if (status == "Approved") {
      statusColor = Colors.green[400]!; //appCustomGreenColor;
    } else if (status == "Rejected") {
      statusColor = Colors.red[400]!; //appCustomRedColor;
    } else if (status == "Cancelled") {
      statusColor = Colors.grey[400]!; //appCustomLightGray;
    } else if (status == "Pending") {
      statusColor = Colors.yellow[800]!; //appCustomYellowColor;
    } else {
      statusColor = Colors.grey[400]!; //appCustomGrayColor;
    }
    return statusColor;
  }

  factory TimeOffRequest.fromJson(Map<String, dynamic> json) => TimeOffRequest(
      actionStatus: json["action_status"],
      cancelRequest: json["cancel_request"],
      details: json["details"],
      endDate: IntlUtil.parseWorkAnniversary(json["end_date"]) as DateTime,
      hours: json["hours"],
      leaveDay: json["leave_day"],
      leaveInfo: json["leave_info"] == null ? null : LeaveInfo.fromJson(json["leave_info"]),
      leaveType: json["leave_type"],
      officeLocation: json["office_location"],
      requestedBy: json["requested_by"],
      startDate: IntlUtil.parseWorkAnniversary(json["start_date"]) as DateTime,
      status: json["status"],
      timeoffId: json["timeoff_id"],
      userName: json["user_name"],
      workflow: json["workflow"] == null
          ? []
          : List<WorkFlow>.from(json["workflow"].map((x) => WorkFlow.fromJson(x))));
}
