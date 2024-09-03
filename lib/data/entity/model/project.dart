import 'dart:convert';

Project projectFromJson(String str) => Project.fromJson(json.decode(str));

class Project {
  final String? projectId;
  final String? projectName;
  final String? projectStatusId;
  final String? projectClientId;
  final String? hourType;
  final String? projectManager;
  final String? relationshipManager;

  Project({
    this.projectId,
    this.projectName,
    this.projectStatusId,
    this.projectClientId,
    this.hourType,
    this.projectManager,
    this.relationshipManager,
  });

  factory Project.fromJson(Map<String, dynamic> json) => Project(
        projectId: json["project_id"],
        projectName: json["projectName"],
        projectStatusId: json["projectstatus_id"],
        projectClientId: json["projectclientId"],
        hourType: json["hourtype"],
        projectManager: json["projectName"],
        relationshipManager: json["project_manager"],
      );
}
