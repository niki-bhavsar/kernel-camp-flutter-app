import 'dart:convert';

import 'package:kernel_camp/data/entity/model/dashboard.dart';

DashboardEntity dashboardEntityFromJson(String str) =>
    DashboardEntity.fromJson(json.decode(str));

class DashboardEntity {
  final String? message;
  final int? status;
  final String? method;
  final Dashboard? dashboardData;

  DashboardEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.dashboardData,
  });

  factory DashboardEntity.fromRawJson(String str) =>
      DashboardEntity.fromJson(json.decode(str));

  factory DashboardEntity.fromJson(Map<String, dynamic> json) =>
      DashboardEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        dashboardData:
            json["values"] == null ? null : Dashboard.fromJson(json["values"]),
      );
}
