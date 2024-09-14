import 'dart:convert';
import 'package:kernel_camp/data/entity/model/album.dart';

AlbumsEntity albumsEntityFromJson(String str) =>
    AlbumsEntity.fromJson(json.decode(str));

class AlbumsEntity {
  final String? message;
  final int? status;
  final String? method;
  final AlbumYear album;

  AlbumsEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.album,
  });

  factory AlbumsEntity.fromRawJson(String str) =>
      AlbumsEntity.fromJson(json.decode(str));

  factory AlbumsEntity.fromJson(Map<String, dynamic> json) => AlbumsEntity(
        message: json["message"],
        status: json["status"],
        method: json["method"],
        album: AlbumYear.fromJson(json["values"]),
      );
}
