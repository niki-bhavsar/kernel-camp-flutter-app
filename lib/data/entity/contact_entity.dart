import 'dart:convert';

import 'package:kernel_camp/data/entity/model/contact.dart';

ContactEntity contactEntityFromJson(String str) =>
    ContactEntity.fromJson(json.decode(str));

class ContactEntity {
  final String? message;
  final int? status;
  final String? method;
  final Contact contact;

  ContactEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.contact,
  });

  factory ContactEntity.fromRawJson(String str) =>
      ContactEntity.fromJson(json.decode(str));

  factory ContactEntity.fromJson(Map<String, dynamic> json) =>
      ContactEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        contact: Contact.fromJson(json["values"]),
      );
}
