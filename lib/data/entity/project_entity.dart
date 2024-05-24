import 'dart:convert';

import 'package:kernel_camp/data/entity/model/project.dart';

ProjectEntity projectEntityFromJson(String str) =>
    ProjectEntity.fromJson(json.decode(str));

class ProjectEntity {
  final String? message;
  final int? status;
  final String? method;
  final Project project;

  ProjectEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.project,
  });

  factory ProjectEntity.fromRawJson(String str) =>
      ProjectEntity.fromJson(json.decode(str));

  factory ProjectEntity.fromJson(Map<String, dynamic> json) =>
      ProjectEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        project: Project.fromJson(json["values"]["projectList"]),
      );
}
