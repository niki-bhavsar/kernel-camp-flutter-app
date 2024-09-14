import 'dart:convert';

AddAlbumEntity addAlbumEntityFromJson(String str) =>
    AddAlbumEntity.fromJson(json.decode(str));

class AddAlbumEntity {
  final String? message;
  final int? status;
  final String? method;

  AddAlbumEntity({
    this.message,
    this.status,
    this.method
  });

  factory AddAlbumEntity.fromJson(Map<String, dynamic> json) =>
      AddAlbumEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
      );
}
