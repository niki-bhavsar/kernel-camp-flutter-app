import 'dart:convert';
import 'package:kernel_camp/data/entity/model/album.dart';

import '../../util/intl_util.dart';

AlbumsListEntity albumsListEntityFromJson(String str) =>
    AlbumsListEntity.fromJson(json.decode(str));

class AlbumsListEntity {
  final String? message;
  final int? status;
  final String? method;
  final List<AlbumYear> albumList;

  AlbumsListEntity({
    required this.message,
    required this.status,
    required this.method,
    required this.albumList,
  });

  factory AlbumsListEntity.fromRawJson(String str) => AlbumsListEntity.fromJson(json.decode(str));

  factory AlbumsListEntity.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> res = json;
    List<dynamic> values = res["values"];
    List<Map<String, dynamic>> albumsValues = [{}];

    for (var val in values) {
      Map<String, dynamic> dictAlbum = {};
      Map<String, dynamic> dic = {};
      dic = val;
      dictAlbum["year"] = IntlUtil.getYear(val["start_date"]);
      dictAlbum["album"] = dic;
      albumsValues.add(dictAlbum);
    }
    albumsValues.removeAt(0);

    List<Map<String, dynamic>> newAlbumsValues = [{}];
    List<String> yearArray = [];
    for (Map<String, dynamic> alb in albumsValues) {
      var year = alb["year"];
      yearArray.add(year);
    }
    var newYearsArray = yearArray.toSet().toList();

    for (var str in newYearsArray) {
      Map<String, dynamic> dict = {};
      dict["year"] = str;
      List<Map<String, dynamic>> arr = [{}];
      for (Map<String, dynamic> alb in albumsValues) {
        if (str == alb["year"]) {
          arr.add(alb["album"]);
        }
      }
      arr.removeAt(0);
      dict["album"] = arr;
      newAlbumsValues.add(dict);
    }

    newAlbumsValues.removeAt(0);
    Map<String, dynamic> newResponse = {"values": newAlbumsValues};

    return AlbumsListEntity(
      message: json["message"],
      status: json["status"],
      method: json["method"],
      albumList: newResponse["values"] == null
          ? []
          : List<AlbumYear>.from(newResponse["values"].map((x) => AlbumYear.fromJson(x))),
    );
  }
}
