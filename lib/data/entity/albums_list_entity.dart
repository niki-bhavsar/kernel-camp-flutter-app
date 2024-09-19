import 'dart:convert';

import 'package:kernel_camp/data/entity/model/album.dart';

AlbumsListEntity albumsListEntityFromJson(String str) =>
    AlbumsListEntity.fromJson(json.decode(str));

class AlbumsListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<Album> albumList;

  AlbumsListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.albumList,
  });

  factory AlbumsListEntity.fromRawJson(String str) => AlbumsListEntity.fromJson(json.decode(str));

  factory AlbumsListEntity.fromJson(Map<String, dynamic> json) {
    return AlbumsListEntity(
      message: json["message"],
      status: json["status"],
      method: json["method"],
      albumList: json["values"] == null
          ? []
          : List<Album>.from(json["values"].map((x) => Album.fromJson(x))),
    );
  }
}
