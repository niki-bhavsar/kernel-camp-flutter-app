import 'dart:convert';
import 'model/expertise.dart';

ExpertiseListEntity expertiseListEntityFromJson(String str) =>
    ExpertiseListEntity.fromJson(json.decode(str));

class ExpertiseListEntity {
  final String message;
  final int status;
  final String method;
  final List<Expertise> expertise;

  ExpertiseListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.expertise,
  });

  factory ExpertiseListEntity.fromRawJson(String str) =>
      ExpertiseListEntity.fromJson(json.decode(str));

  factory ExpertiseListEntity.fromJson(Map<String, dynamic> json) =>
      ExpertiseListEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        expertise: List<Expertise>.from(
          json["values"].map((x) => Expertise.fromJson(x)),
        ),
      );
}
