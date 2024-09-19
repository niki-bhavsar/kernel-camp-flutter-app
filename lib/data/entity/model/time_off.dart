import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/workflow.dart';
import 'package:kernel_camp/util/intl_util.dart';

TimeOff timeOffFromJson(String str) => TimeOff.fromJson(json.decode(str));

class TimeOff {
  final int? cancelRequest;
  final String? details;
  final String? documentFile;
  final String? empId;
  final DateTime? endDate;
  final double? hours;
  final int? leaveDay;
  final String? leaveType;
  final String? officeLocation;
  final String? outlookEventId;
  final String? requestedBy;
  final DateTime? startDate;
  final String? status;
  final String? timeoffId;
  final String? tskIds;
  final String? tskUserId;
  final List<WorkFlow> workflow;

  TimeOff({
    this.cancelRequest,
    this.details,
    this.documentFile,
    this.empId,
    this.endDate,
    this.hours = 0.0,
    this.leaveDay,
    this.leaveType,
    this.officeLocation,
    this.outlookEventId,
    this.requestedBy,
    this.startDate,
    this.status,
    this.timeoffId,
    this.tskIds,
    this.tskUserId,
    required this.workflow,
  });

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
      statusColor = Colors.yellow[400]!; //appCustomYellowColor;
    } else {
      statusColor = Colors.grey[400]!; //appCustomGrayColor;
    }
    return statusColor;
  }

  factory TimeOff.fromJson(Map<String, dynamic> json) => TimeOff(
      cancelRequest: json["cancel_request"],
      details: json["details"],
      documentFile: json["document_file"],
      empId: json["emp_id"],
      endDate: IntlUtil.parseWorkAnniversary(json["end_date"]),
      hours: json["hours"] == null ? 0.0 : double.parse(json["hours"]),
      leaveDay: json["leave_day"],
      leaveType: json["leave_type"],
      officeLocation: json["office_location"],
      outlookEventId: json["outlook_event_id"],
      requestedBy: json["requested_by"],
      startDate: IntlUtil.parseWorkAnniversary(json["start_date"]),
      status: json["status"],
      timeoffId: json["timeoff_id"],
      tskIds: json["tsk_ids"],
      tskUserId: json["tsk_user_id"],
      workflow: json["workflow"] == null
          ? []
          : List<WorkFlow>.from(json["workflow"].map((x) => WorkFlow.fromJson(x))));
}
