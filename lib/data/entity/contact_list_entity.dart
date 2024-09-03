import 'dart:convert';

import 'package:kernel_camp/data/entity/model/contact.dart';

ContactListEntity contactListEntityFromJson(String str) =>
    ContactListEntity.fromJson(json.decode(str));

class ContactListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<Contact> contactList;

  ContactListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.contactList,
  });

  factory ContactListEntity.fromRawJson(String str) =>
      ContactListEntity.fromJson(json.decode(str));

  factory ContactListEntity.fromJson(Map<String, dynamic> json) =>
      ContactListEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        contactList: json["values"] == null
            ? []
            : List<Contact>.from(
                json["values"].map((x) => Contact.fromJson(x))),
      );
}
