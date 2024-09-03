import 'dart:convert';

import 'package:kernel_camp/data/entity/model/project.dart';

ProjectListEntity projectListEntityFromJson(String str) =>
    ProjectListEntity.fromJson(json.decode(str));

class ProjectListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<Project> projectList;

  ProjectListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.projectList,
  });

  factory ProjectListEntity.fromRawJson(String str) =>
      ProjectListEntity.fromJson(json.decode(str));

  factory ProjectListEntity.fromJson(Map<String, dynamic> json) =>
      ProjectListEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        projectList: json["values"]["projectList"] == null
            ? []
            : List<Project>.from(
                json["values"]["projectList"].map((x) => Project.fromJson(x))),
      );
}
