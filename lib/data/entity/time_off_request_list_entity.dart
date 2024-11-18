import 'dart:convert';

import 'model/time_off_request.dart';

TimeOffRequestListEntity timeOffRequestListEntityFromJson(String str) =>
    TimeOffRequestListEntity.fromJson(json.decode(str));

class TimeOffRequestListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<TimeOffRequest> timeOffRequestList;

  TimeOffRequestListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.timeOffRequestList,
  });

  factory TimeOffRequestListEntity.fromRawJson(String str) =>
      TimeOffRequestListEntity.fromJson(json.decode(str));

  factory TimeOffRequestListEntity.fromJson(Map<String, dynamic> json) => TimeOffRequestListEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        timeOffRequestList: json["values"] == null
            ? []
            : List<TimeOffRequest>.from(json["values"].map((x) => TimeOffRequest.fromJson(x))),
      );
}
