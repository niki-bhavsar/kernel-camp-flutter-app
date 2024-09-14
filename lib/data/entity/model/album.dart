import 'dart:convert';
import 'package:kernel_camp/util/intl_util.dart';

Album albumFromJson(String str) => Album.fromJson(json.decode(str));
AlbumYear albumYearFromJson(String str) => AlbumYear.fromJson(json.decode(str));

class AlbumYear {
  final String? year;
  final List<Album> album;
  AlbumYear({
    this.year,
    required this.album,
  });

  factory AlbumYear.fromJson(Map<String, dynamic> json) => AlbumYear(
        year: json["year"],
        album: json["album"] == null
            ? []
            : List<Album>.from(json["album"].map((x) => Album.fromJson(x))),
      );
}

class Album {
  final String? albumId;
  final String? description;
  final DateTime startDate;
  final DateTime endDate;
  final String? title;
  final String? coverImage;
  final String? venueName;
  final String? venueLocation;
  final String? link;
  final String? createdBy;

  Album(
      {this.albumId,
      this.description,
      required this.startDate,
      required this.endDate,
      this.title,
      this.coverImage,
      this.venueName,
      this.venueLocation,
      this.link,
      this.createdBy});

  factory Album.fromJson(Map<String, dynamic> json) => Album(
        albumId: json["album_id"],
        description: json["description"],
        startDate: IntlUtil.parseWorkAnniversary(json["start_date"]) as DateTime,
        endDate: IntlUtil.parseWorkAnniversary(json["end_date"]) as DateTime,
        title: json["title"],
        coverImage: json["cover_image"],
        venueName: json["venue_name"],
        venueLocation: json["venue_location"],
        link: json["link"],
        createdBy: json["created_by"],
      );
}
