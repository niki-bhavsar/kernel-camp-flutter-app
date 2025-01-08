import 'dart:convert';

import 'package:kernel_camp/data/entity/model/leave_info.dart';

LeaveInfoEntity leaveInfoEntityFromJson(String str) => LeaveInfoEntity.fromJson(json.decode(str));

class LeaveInfoEntity {
  final String message;
  final int status;
  final String method;
  final LeaveInfo leaveInfo;

  LeaveInfoEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.leaveInfo,
  });

  factory LeaveInfoEntity.fromRawJson(String str) => LeaveInfoEntity.fromJson(json.decode(str));

  factory LeaveInfoEntity.fromJson(Map<String, dynamic> json) => LeaveInfoEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        leaveInfo: LeaveInfo.fromJson(json["values"]),
      );
}
