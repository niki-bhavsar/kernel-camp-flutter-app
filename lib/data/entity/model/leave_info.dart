import 'dart:convert';

import 'package:kernel_camp/extension/collections_extension.dart';

LeaveInfo leaveInfoFromJson(String str) => LeaveInfo.fromJson(json.decode(str));

class LeaveInfo {
  final String? id;
  final String? employeeId;
  final String? employeeName;
  final String? employeeRoleId;
  final DateTime? employeeHireDate;
  final String? tskUserId;
  final String? year;
  final double? paidLeave;
  final double? usedPaidLeave;
  final String? balance;
  final String? usedBalance;
  final double? lwp;
  final double? usedCasualLeave;
  final double? casualLeave;
  final double? sickLeave;
  final double? usedSickLeave;
  final double? pendingSickLeaves;
  final double? pendingPaidLeaves;
  final double? pendingCasualLeave;
  final double? totalLeaves;
  final double? totalUsed;
  final double? totalPending;
  final double? availableSickLeaves;
  final double? availablePaidLeaves;
  final double? availableCasualLeave;
  final double? availableBalance;
  final double? totalAvailable;

  LeaveInfo({
    this.id,
    this.employeeId,
    this.employeeName,
    this.employeeRoleId,
    this.employeeHireDate,
    this.tskUserId,
    this.year,
    this.paidLeave,
    this.usedPaidLeave,
    this.balance,
    this.usedBalance,
    this.lwp,
    this.usedCasualLeave,
    this.casualLeave,
    this.sickLeave,
    this.usedSickLeave,
    this.pendingSickLeaves,
    this.pendingPaidLeaves,
    this.pendingCasualLeave,
    this.totalLeaves,
    this.totalUsed,
    this.totalPending,
    this.availableSickLeaves,
    this.availablePaidLeaves,
    this.availableCasualLeave,
    this.availableBalance,
    this.totalAvailable,
  });

  double getTotalPaidLeave() {
    return (availablePaidLeaves ?? 0) + (usedPaidLeave ?? 0) + (pendingPaidLeaves ?? 0);
  }

  double getTotalCasualLeave() {
    return (availableCasualLeave ?? 0) + (usedCasualLeave ?? 0) + (pendingCasualLeave ?? 0);
  }

  double getTotalSickLeave() {
    return (availableSickLeaves ?? 0) + (usedSickLeave ?? 0) + (pendingSickLeaves ?? 0);
  }

  static double parseValue(dynamic value) {
    return double.tryParse(value.toString()) ?? 0.0;
  }

  static String convertToString(dynamic value) {
    if (value is String) {
      return value;
    } else if (value is int || value is double) {
      return value.toString();
    } else {
      return ''; // Fallback if the value is not a String, int, or double
    }
  }

  factory LeaveInfo.fromJson(Map<String, dynamic> json) => LeaveInfo(
        id: convertToString(json["id"]),
        employeeId: convertToString(json["employee_id"]),
        employeeName: convertToString(json["name"]),
        employeeRoleId: convertToString(json["role_id"]),
        employeeHireDate: json.parseDateTime("hire_date"),
        tskUserId: convertToString(json["tsk_user_id"]),
        year: convertToString(json["year"]),
        paidLeave: parseValue(json["paid_leave"]),
        usedPaidLeave: parseValue(json["used_paid_leaves"]),
        balance: convertToString(json["balance"]),
        usedBalance: convertToString(json["used_balance"]),
        lwp: parseValue(json["lwp"]),
        usedCasualLeave: parseValue(json["used_casual_leaves"]),
        casualLeave: parseValue(json["casual_leave"]),
        sickLeave: parseValue(json["sick_leave"]),
        usedSickLeave: parseValue(json["used_sick_leaves"]),
        pendingSickLeaves: parseValue(json["pending_sick_leaves"]),
        pendingPaidLeaves: parseValue(json["pending_paid_leaves"]),
        pendingCasualLeave: parseValue(json["pending_casual_leaves"]),
        totalLeaves: parseValue(json["total_leaves"]),
        totalUsed: parseValue(json["total_used"]),
        totalPending: parseValue(json["total_pending"]),
        availableSickLeaves: parseValue(json["available_sick_leaves"]),
        availablePaidLeaves: parseValue(json["available_paid_leaves"]),
        availableCasualLeave: parseValue(json["available_casual_leaves"]),
        availableBalance: parseValue(json["available_balance"]),
        totalAvailable: parseValue(json["total_available"]),
      );
}
