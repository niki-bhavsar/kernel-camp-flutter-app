import 'dart:convert';

BaseEntity baseEntityFromMap(String str) =>
    BaseEntity.fromMap(json.decode(str));

class BaseEntity {
  final String? message;
  final int? status;
  final String? method;

  BaseEntity({
    this.message,
    this.status,
    this.method,
  });

  factory BaseEntity.fromMap(Map<String, dynamic> json) => BaseEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
      );

  Map<String, dynamic> toMap() => {
        "message": message,
        "status": status,
        "method": method,
      };
}
