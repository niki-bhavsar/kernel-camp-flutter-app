import 'dart:convert';

import 'package:kernel_camp/data/entity/model/leave_info.dart';

Dashboard dashboardFromJson(String str) => Dashboard.fromJson(json.decode(str));

class Dashboard {
  final int? meetings;
  final LeaveInfo? leaveInfo;
  final int? timeOffRequestCount;
  final double? timeTracker;
  final TimeTrackerInfo? timeTrackerInfo;

  Dashboard({
    this.meetings = 0,
    this.leaveInfo,
    this.timeOffRequestCount,
    this.timeTracker,
    this.timeTrackerInfo,
  });

  factory Dashboard.fromJson(Map<String, dynamic> json) => Dashboard(
        meetings: json["meetings"],
        timeOffRequestCount: json["time_off"] == null ? 0 : int.parse(json["time_off"].toString()),
        timeTracker:
            json["time_tracker"] == null ? 0 : double.parse(json["time_tracker"].toString()),
        leaveInfo: json["leave_info"] == null ? null : LeaveInfo.fromJson(json["leave_info"]),
        timeTrackerInfo: json["time_tracker_info"] == null
            ? null
            : TimeTrackerInfo.fromJson(json["time_tracker_info"]),
      );
}

class TimeTrackerInfo {
  final double submittedHours;
  final double totalHours;
  final double missingHours;

  TimeTrackerInfo({
    required this.submittedHours,
    required this.totalHours,
    required this.missingHours,
  });

  factory TimeTrackerInfo.fromJson(Map<String, dynamic> json) => TimeTrackerInfo(
        submittedHours: json["submitted_hours"] == null ? 0 : double.parse(json["submitted_hours"]),
        totalHours: json["total_hours"] == null ? 0 : double.parse(json["total_hours"].toString()),
        missingHours:
            json["missing_hours"] == null ? 0 : double.parse(json["missing_hours"].toString()),
      );
}
