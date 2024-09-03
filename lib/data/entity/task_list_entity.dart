import 'dart:convert';

import 'package:kernel_camp/data/entity/model/task.dart';

TaskListEntity taskListEntityFromJson(String str) =>
    TaskListEntity.fromJson(json.decode(str));

class TaskListEntity {
  final String? message;
  final int? status;
  final String? clientName;
  final List<Task> taskList;

  TaskListEntity({
    required this.message,
    required this.status,
    required this.clientName,
    required this.taskList,
  });

  factory TaskListEntity.fromRawJson(String str) =>
      TaskListEntity.fromJson(json.decode(str));

  factory TaskListEntity.fromJson(Map<String, dynamic> json) => TaskListEntity(
        message: json["message"],
        status: json["status"],
        clientName: json["client_name"],
        taskList: json["values"]["taskList"] == null
            ? []
            : List<Task>.from(
                json["values"]["taskList"].map((x) => Task.fromJson(x))),
      );
}
