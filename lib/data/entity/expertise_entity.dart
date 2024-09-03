import 'dart:convert';

ExpertiseEntity expertiseEntityFromJson(String str) =>
    ExpertiseEntity.fromJson(json.decode(str));

class ExpertiseEntity {
  final String message;
  final int status;
  final String method;
  final String values;

  ExpertiseEntity(
      {required this.message,
      required this.status,
      required this.method,
      required this.values});

  factory ExpertiseEntity.fromJson(Map<String, dynamic> json) =>
      ExpertiseEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        values: json["values"],
      );
}
