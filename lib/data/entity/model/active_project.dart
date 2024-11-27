import 'dart:convert';

ActiveProject activeProjectFromJson(String str) =>
    ActiveProject.fromJson(json.decode(str));

class ActiveProject {
  final String? loggedHours;
  final String? projectName;
  final String? projectId;

  ActiveProject({
        this.loggedHours,
      this.projectName,
      this.projectId,
    });

  factory ActiveProject.fromJson(Map<String, dynamic> json) => ActiveProject(
    loggedHours: json["logged_hours"],
    projectName: json["projectName"],
    projectId: json["project_id"],
      );

}
