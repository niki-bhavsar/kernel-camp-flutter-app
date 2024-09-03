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

  factory LeaveInfo.fromJson(Map<String, dynamic> json) => LeaveInfo(
        id: json["id"],
        employeeId: json["employee_id"],
        tskUserId: json["tsk_user_id"],
        year: json["year"],
        paidLeave: json["paid_leave"],
        usedPaidLeave: json["used_paid_leaves"],
        balance: json["balance"],
        usedBalance: json["used_balance"],
        lwp: json["lwp"],
        usedCasualLeave: json["used_casual_leaves"],
        casualLeave: json["casual_leave"] == null
            ? null
            : double.parse(json["casual_leave"]),
        sickLeave: json["sick_leave"] == null
            ? null
            : double.parse(json["sick_leave"]),
        usedSickLeave: json["used_sick_leaves"] == null
            ? null
            : (json["used_sick_leaves"] as num).toDouble(),
        pendingSickLeaves: json["pending_sick_leaves"] == null
            ? null
            : (json["pending_sick_leaves"] as num).toDouble(),
        pendingPaidLeaves: json["pending_paid_leaves"] == null
            ? null
            : (json["pending_paid_leaves"] as num).toDouble(),
        pendingCasualLeave: json["pending_casual_leaves"] == null
            ? null
            : (json["pending_casual_leaves"] as num).toDouble(),
        totalLeaves: json["total_leaves"] == null
            ? null
            : (json["total_leaves"] as num).toDouble(),
        totalUsed: json["total_used"] == null
            ? null
            : (json["total_used"] as num).toDouble(),
        totalPending: json["total_pending"] == null
            ? null
            : (json["total_pending"] as num).toDouble(),
        availableSickLeaves: json["available_sick_leaves"] == null
            ? null
            : (json["available_sick_leaves"] as num).toDouble(),
        availablePaidLeaves: json["available_paid_leaves"] == null
            ? null
            : (json["available_paid_leaves"] as num).toDouble(),
        availableCasualLeave: json["available_casual_leaves"] == null
            ? null
            : (json["available_casual_leaves"] as num).toDouble(),
        availableBalance: json["available_balance"] == null
            ? null
            : (json["available_balance"] as num).toDouble(),
        totalAvailable: json["total_available"] == null
            ? null
            : (json["total_available"] as num).toDouble(),
      );
}
