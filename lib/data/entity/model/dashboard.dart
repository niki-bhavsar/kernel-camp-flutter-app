import 'dart:convert';

import 'package:kernel_camp/data/entity/model/leave_info.dart';

Dashboard dashboardFromJson(String str) => Dashboard.fromJson(json.decode(str));

class Dashboard {
  final int? meetings;
  final LeaveInfo? leaveInfo;
  final String? timeOff;
  final double? timeTracker;

  Dashboard({
    this.meetings = 0,
    this.leaveInfo,
    this.timeOff,
    this.timeTracker,
  });

  static String convertToString(dynamic value) {
    if (value is String) {
      return value;
    } else if (value is int || value is double) {
      return value.toString();
    } else {
      return ''; // Fallback if the value is not a String, int, or double
    }
  }

  factory Dashboard.fromJson(Map<String, dynamic> json) => Dashboard(
        meetings: json["meetings"],
        timeOff: convertToString(json["time_off"]),
        timeTracker: json["time_tracker"] == null ? 0 : double.parse(json["time_tracker"]),
        leaveInfo: json["leave_info"] == null ? null : LeaveInfo.fromJson(json["leave_info"]),
      );
}
