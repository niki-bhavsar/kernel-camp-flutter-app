import 'dart:convert';

import 'package:kernel_camp/data/entity/model/leave_info.dart';
import 'package:kernel_camp/data/entity/model/workflow.dart';
import 'package:kernel_camp/extension/collections_extension.dart';

import '../../../util/intl_util.dart';

TimeOffRequest timeOffRequestFromJson(String str) => TimeOffRequest.fromJson(json.decode(str));

class TimeOffRequest {
  final String? actionStatus;
  final int? cancelRequest;
  final String? details;
  final double hours;
  final int? leaveDay;
  final LeaveInfo? leaveInfo;
  final String? leaveType;
  final String? officeLocation;
  final String? requestedBy;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime createdOn;

  final String? status;
  final String? timeoffId;
  final String? userName;
  final List<WorkFlow> workflow;

  TimeOffRequest({
    this.actionStatus,
    this.cancelRequest,
    this.details,
    required this.hours,
    this.leaveDay,
    this.leaveInfo,
    this.leaveType,
    this.officeLocation,
    this.requestedBy,
    required this.startDate,
    required this.endDate,
    required this.createdOn,
    this.status,
    this.timeoffId,
    this.userName,
    required this.workflow,
  });

  factory TimeOffRequest.fromJson(Map<String, dynamic> json) => TimeOffRequest(
      actionStatus: json["action_status"],
      cancelRequest: json["cancel_request"],
      details: json["details"],
      createdOn: IntlUtil.parseWorkAnniversary(json["created_on"]) as DateTime,
      endDate: IntlUtil.parseWorkAnniversary(json["end_date"]) as DateTime,
      hours: json.parseDouble("hours"),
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
