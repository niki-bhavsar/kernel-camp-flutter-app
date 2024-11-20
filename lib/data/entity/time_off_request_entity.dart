import 'dart:convert';

import 'package:kernel_camp/data/entity/model/time_off_request.dart';

TimeOffRequestEntity timeOffRequestEntityFromJson(String str) =>
    TimeOffRequestEntity.fromJson(json.decode(str));

class TimeOffRequestEntity {
  final String? message;
  final int? status;
  final String? method;
  final TimeOffRequest timeOffRequest;

  TimeOffRequestEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.timeOffRequest,
  });

  factory TimeOffRequestEntity.fromRawJson(String str) =>
      TimeOffRequestEntity.fromJson(json.decode(str));

  factory TimeOffRequestEntity.fromJson(Map<String, dynamic> json) => TimeOffRequestEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        timeOffRequest: TimeOffRequest.fromJson(json["values"]),
      );
}
