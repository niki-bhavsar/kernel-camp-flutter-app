import 'dart:convert';

LeaveInfo leaveInfoFromJson(String str) => LeaveInfo.fromJson(json.decode(str));

class LeaveInfo {
  final String? id;
  final String? employeeId;
  final String? tskUserId;
  final String? year;
  final String? paidLeave;
  final String? usedPaidLeave;
  final String? balance;
  final String? usedBalance;
  final String? lwp;
  final String? usedCasualLeave;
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
        tskUserId: convertToString(json["tsk_user_id"]),
        year: convertToString(json["year"]),
        paidLeave: convertToString(json["paid_leave"]),
        usedPaidLeave: convertToString(json["used_paid_leaves"]),
        balance: convertToString(json["balance"]),
        usedBalance: convertToString(json["used_balance"]),
        lwp: convertToString(json["lwp"]),
        usedCasualLeave: convertToString(json["used_casual_leaves"]),
        casualLeave: parseValue(json["casual_leave"]),
        //json["casual_leave"] == null ? null : double.parse(json["casual_leave"]),
        sickLeave: parseValue(json["sick_leave"]),
        //json["sick_leave"] == null ? null : double.parse(json["sick_leave"]),
        usedSickLeave: parseValue(json["used_sick_leaves"]),
        // json["used_sick_leaves"] == null ? null : (json["used_sick_leaves"] as num).toDouble(),
        pendingSickLeaves: parseValue(json["pending_sick_leaves"]),
        //json["pending_sick_leaves"] == null
        //? null
        //: (json["pending_sick_leaves"] as num).toDouble(),
        pendingPaidLeaves: parseValue(json["pending_paid_leaves"]),
        //json["pending_paid_leaves"] == null
        // ? null
        // : (json["pending_paid_leaves"] as num).toDouble(),

        pendingCasualLeave: parseValue(json["pending_casual_leaves"]),
        //json["pending_casual_leaves"] == null
        // ? null : double.parse(json["pending_casual_leaves"]),
        totalLeaves: parseValue(json["total_leaves"]),
        //json["total_leaves"] == null ? null : (json["total_leaves"] as num).toDouble(),
        totalUsed: parseValue(json["total_used"]),
        //json["total_used"] == null ? null : (json["total_used"] as num).toDouble(),
        totalPending: parseValue(json["total_pending"]),
        // json["total_pending"] == null ? null : (json["total_pending"] as num).toDouble(),
        availableSickLeaves: parseValue(json["available_sick_leaves"]),
        //json["available_sick_leaves"] == null
        // ? null
        // : (json["available_sick_leaves"] as num).toDouble(),
        availablePaidLeaves: parseValue(json["available_paid_leaves"]),
        //json["available_paid_leaves"] == null
        // ? null
        // : (json["available_paid_leaves"] as num).toDouble(),
        availableCasualLeave: parseValue(json["available_casual_leaves"]),
        //json["available_casual_leaves"] == null
        // ? null
        // : (json["available_casual_leaves"] as num).toDouble(),
        availableBalance: parseValue(json["available_balance"]),
        //json["available_balance"] == null
        // ? null
        // : (json["available_balance"] as num).toDouble(),
        totalAvailable: parseValue(json["total_available"]),
        //  json["total_available"] == null ? null : (json["total_available"] as num).toDouble(),
      );
}
