import 'dart:convert';

LeaveInfo leaveInfoFromJson(String str) => LeaveInfo.fromJson(json.decode(str));

class LeaveInfo {
  final String? id;
  final String? employeeId;
  final String? tskUserId;
  final String? year;
  final String? paidLeave;
  final String? usedPaidLeave;
  final double? casualLeave;
  final String? usedCasualLeave;
  final double? sickLeave;
  final int? usedSickLeave;
  final String? balance;
  final String? usedBalance;
  final String? lwp;
  final int? pendingSickLeaves;
  final int? pendingPaidLeaves;
  final int? pendingCasualLeave;
  final int? totalLeaves;
  final int? totalUsed;
  final int? totalPending;
  final int? availableSickLeaves;
  final int? availablePaidLeaves;
  final int? availableCasualLeave;
  final int? availableBalance;
  final int? totalAvailable;

  LeaveInfo({
    this.id,
    this.employeeId,
    this.tskUserId,
    this.year,
    this.paidLeave,
    this.usedPaidLeave,
    this.casualLeave,
    this.usedCasualLeave,
    this.sickLeave,
    this.usedSickLeave,
    this.balance,
    this.usedBalance,
    this.lwp,
    this.pendingSickLeaves,
    this.pendingPaidLeaves,
    this.pendingCasualLeave,
    this.totalLeaves,
    this. totalUsed,
    this.totalPending,
    this.availableSickLeaves,
    this. availablePaidLeaves,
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
    casualLeave: json["casual_leave"]==null ? 0 : double.parse(json["casual_leave"]),
    usedCasualLeave: json["used_casual_leaves"],
    sickLeave:json["sick_leave"]==null ? 0 : double.parse(json["sick_leave"]),
    usedSickLeave: json["used_sick_leaves"],
    balance:json["balance"],
    usedBalance: json["used_balance"],
    lwp: json["lwp"],
    pendingSickLeaves: json["pending_sick_leaves"],
    pendingPaidLeaves: json["pending_paid_leaves"],
    pendingCasualLeave: json["pending_casual_leaves"],
    totalLeaves: json["total_leaves"],
    totalUsed: json["total_used"],
    totalPending: json["total_pending"],
    availableSickLeaves: json["available_sick_leaves"],
    availablePaidLeaves: json["available_paid_leaves"],
    availableCasualLeave: json["available_casual_leaves"],
    availableBalance:json["available_balance"],
    totalAvailable: json["total_available"],

  );
}
