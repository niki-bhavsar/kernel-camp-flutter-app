import 'dart:convert';

ChangePasswordEntity changePasswordEntityFromJson(String str) =>
    ChangePasswordEntity.fromJson(json.decode(str));

class ChangePasswordEntity {
  final String? message;
  final int? status;
  final String? method;
  final String? values;

  ChangePasswordEntity({
    this.message,
    this.status,
    this.method,
    this.values
  });

  factory ChangePasswordEntity.fromJson(Map<String, dynamic> json) => ChangePasswordEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
       values: json["values"],
      );
}
