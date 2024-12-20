import 'package:flutter/material.dart';

class TimeOffLeaveHelper {
  static String leaveDayString(int? leaveDay, double hours) {
    String leaveDaySting = "";
    if (hours < 8 || leaveDay == null) {
      leaveDaySting = "$hours Hours";
    } else if (leaveDay == 1) {
      leaveDaySting = "1 Day";
    } else if (leaveDay >= 1) {
      leaveDaySting = "$leaveDay Days";
    } else {
      leaveDaySting = "$hours Hours";
    }
    return leaveDaySting;
  }

  static String leaveTypeString(String? leaveType) {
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

  static bool isPendingLeave(String? status) {
    return status == "Pending";
  }

  static Color leaveStatusColor(String? status) {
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
}
