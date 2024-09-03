import 'dart:convert';
import 'package:kernel_camp/data/entity/model/time_off.dart';
import 'package:kernel_camp/data/entity/model/leave_info.dart';

import 'model/manager.dart';

TimeOffListEntity timeOffListEntityFromJson(String str) =>
    TimeOffListEntity.fromJson(json.decode(str));

class TimeOffListEntity {
  final String? message;
  final int? status;
  final List<TimeOff> timeOffList;
  final LeaveInfo? leaveInfo;
  final List<Manager>? managers;

  TimeOffListEntity({
    required this.message,
    required this.status,
    required this.timeOffList,
    required this.leaveInfo,
    required this.managers,
  });

  factory TimeOffListEntity.fromRawJson(String str) =>
      TimeOffListEntity.fromJson(json.decode(str));

  factory TimeOffListEntity.fromJson(Map<String, dynamic> json) =>
      TimeOffListEntity(
          message: json["message"],
          status: json["status"],
          timeOffList: json["values"] == null
              ? []
              : List<TimeOff>.from(
                  json["values"].map((x) => TimeOff.fromJson(x))),
          leaveInfo: json["attrs"]["leave_info"] == null
              ? null
              : LeaveInfo.fromJson(json["attrs"]["leave_info"]),
          managers: json["attrs"]["managers"] == null
              ? []
              : List<Manager>.from(
                  json["attrs"]["managers"].map((x) => Manager.fromJson(x))));
}
