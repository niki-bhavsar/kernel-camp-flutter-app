import 'dart:convert';

import 'package:kernel_camp/data/entity/model/contact.dart';

LoginEntity loginEntityFromJson(String str) =>
    LoginEntity.fromJson(json.decode(str));

class LoginEntity {
  final String? message;
  final int? status;
  final String? method;
  final Contact? contact;

  LoginEntity({
    this.message,
    this.status,
    this.method,
    this.contact,
  });

  factory LoginEntity.fromJson(Map<String, dynamic> json) => LoginEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        contact:
            json["values"] == null ? null : Contact.fromJson(json["values"]),
      );
}
