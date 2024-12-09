import 'dart:convert';

import 'package:kernel_camp/extension/collections_extension.dart';

ActiveProject activeProjectFromJson(String str) => ActiveProject.fromJson(json.decode(str));

class ActiveProject {
  final double loggedHours;
  final String projectName;
  final String projectId;

  ActiveProject({
    required this.loggedHours,
    required this.projectName,
    required this.projectId,
  });

  factory ActiveProject.fromJson(Map<String, dynamic> json) => ActiveProject(
        loggedHours: json.parseDouble("logged_hours"),
        projectName: json["projectName"],
        projectId: json["project_id"],
      );
}
