import 'dart:convert';
import 'package:kernel_camp/data/entity/model/leave_info.dart';

Dashboard dashboardFromJson(String str) => Dashboard.fromJson(json.decode(str));

class Dashboard {
  final int? meetings;
  final LeaveInfo? leaveInfo;
  // final int? timeOff;
  final double? timeTracker;

  Dashboard({
    this.meetings = 0,
    this.leaveInfo,
    // this.timeOff,
    this.timeTracker,
  });

  factory Dashboard.fromJson(Map<String, dynamic> json) => Dashboard(
        meetings: json["meetings"],
        // timeOff: json["time_off"],
        timeTracker: json["time_tracker"] == null
            ? 0
            : double.parse(json["time_tracker"]),
        leaveInfo: json["leave_info"] == null
            ? null
            : LeaveInfo.fromJson(json["leave_info"]),
      );
}
