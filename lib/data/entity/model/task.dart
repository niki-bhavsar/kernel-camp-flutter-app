import 'dart:convert';

Task taskFromJson(String str) => Task.fromJson(json.decode(str));

class Task {
  final String? taskId;
  final String? taskShortName;
  final String? taskTitle;

  Task({
    this.taskId,
    this.taskShortName,
    this.taskTitle,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
        taskId: json["task_id"],
        taskShortName: json["task_short_name"],
        taskTitle: json["task_title"],
      );
}
