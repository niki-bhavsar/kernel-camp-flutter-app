import 'dart:convert';

Manager managerFromJson(String str) => Manager.fromJson(json.decode(str));

ManagerEntity managerEntityFromJson(String str) => ManagerEntity.fromJson(json.decode(str));

class Manager {
  final String? userName;
  final String? userId;

  Manager({
    this.userName,
    this.userId,
  });

  factory Manager.fromJson(Map<String, dynamic> json) => Manager(
        userName: json["user_name"],
        userId: json["user_id"],
      );
}

class ManagerEntity {
  final String message;
  final List<Manager> values;
  final int status;

  ManagerEntity({
    required this.message,
    required this.values,
    required this.status,
  });

  factory ManagerEntity.fromJson(Map<String, dynamic> json) => ManagerEntity(
        message: json["message"],
        values: List<Manager>.from(json["values"].map((x) => Manager.fromJson(x))),
        status: json["status"],
      );
}
