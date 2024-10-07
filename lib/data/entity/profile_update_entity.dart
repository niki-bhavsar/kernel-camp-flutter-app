import 'dart:convert';

ProfileUpdateEntity profileUpdateEntityFromJson(String str) =>
    ProfileUpdateEntity.fromJson(json.decode(str));

class ProfileUpdateEntity {
  final String message;
  final int status;
  final String method;
  final dynamic values;

  ProfileUpdateEntity(
      {required this.message, required this.status, required this.method, required this.values});

  factory ProfileUpdateEntity.fromJson(Map<String, dynamic> json) => ProfileUpdateEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        values: json["values"],
      );
}
