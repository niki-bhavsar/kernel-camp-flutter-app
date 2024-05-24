import 'dart:convert';

import 'package:kernel_camp/data/entity/model/task.dart';

TaskEntity taskEntityFromJson(String str) =>
    TaskEntity.fromJson(json.decode(str));

class TaskEntity {
  final String? message;
  final int? status;
  final String? clientName;
  final Task task;

  TaskEntity({
    required this.message,
    required this.status,
    required this.clientName,
    required this.task,
  });

  factory TaskEntity.fromRawJson(String str) =>
      TaskEntity.fromJson(json.decode(str));

  factory TaskEntity.fromJson(Map<String, dynamic> json) =>
      TaskEntity(
        message: json["message"],
        status: json["status"],
        clientName: json["client_name"],
        task: Task.fromJson(json["values"]["taskList"]),
      );
}
