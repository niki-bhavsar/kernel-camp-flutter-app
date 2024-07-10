import 'dart:convert';

import 'package:kernel_camp/data/entity/model/time_off.dart';
import 'package:kernel_camp/data/entity/model/leave_info.dart';

import 'model/manager.dart';

TimeOffEntity timeOffEntityFromJson(String str) =>
    TimeOffEntity.fromJson(json.decode(str));

class TimeOffEntity {
  final String? message;
  final int? status;
  final TimeOff timeOffData;
  final LeaveInfo? leaveInfo;
  final List<Manager> managers;

  TimeOffEntity({
    required this.message,
    required this.status,
    required this.timeOffData,
    required this.leaveInfo,
    required this.managers,
  });

  factory TimeOffEntity.fromRawJson(String str) =>
      TimeOffEntity.fromJson(json.decode(str));

  factory TimeOffEntity.fromJson(Map<String, dynamic> json) => TimeOffEntity(
      message: json["message"],
      status: json["status"],
      timeOffData: TimeOff.fromJson(json["values"]),
      leaveInfo: json["attrs"]["leave_info"] == null
          ? null
          : LeaveInfo.fromJson(json["attrs"]["leave_info"]),
      managers: json["attrs"]["managers"] == null
          ? []
          : List<Manager>.from(
              json["attrs"]["managers"].map((x) => Manager.fromJson(x))));
}
