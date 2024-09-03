import 'dart:convert';

BaseEntity baseEntityFromJson(String str) =>
    BaseEntity.fromJson(json.decode(str));

class BaseEntity {
  final String message;
  final bool isSuccess;
  final Map<String, dynamic>? additional;

  BaseEntity({
    required this.message,
    this.isSuccess = false,
    this.additional,
  });

  factory BaseEntity.fromJson(Map<String, dynamic> json) => BaseEntity(
        message: json["message"] ?? "",
        isSuccess: json["status"] == 1,
        additional: json,
      );

  factory BaseEntity.dummy() => BaseEntity(
        message: "",
      );

  @override
  String toString() {
    return 'BaseEntity{message: $message, additional: $additional}';
  }
}
