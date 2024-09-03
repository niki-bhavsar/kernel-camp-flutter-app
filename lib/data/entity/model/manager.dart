import 'dart:convert';

Manager managerFromJson(String str) => Manager.fromJson(json.decode(str));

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
