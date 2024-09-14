import 'package:kernel_camp/app/env.dart';
import '../entity/add_album_entity.dart';
import '../entity/albums_list_entity.dart';
import 'base_service.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

class AlbumsServices extends BaseService {

  Future<CallResult<AlbumsListEntity>> getAlbums() async {
    final uri =
        Uri.parse("${Environment.baseUrl}?route=apiv2/album/get");
    return safeGetApiCall(
        uri: uri, jsonParser: albumsListEntityFromJson, requiredLogin: true);
  }


  Future<CallResult<AddAlbumEntity>> addAlbumsEntry(
      String title,
      String startDate,
      String endDate,
      String description,
      String coverImage,
      String venueName,
      String venueLocation,
      String link) async {
    final uri = Uri.parse(
        "${Environment.baseUrl}?route=apiv2/album/add");

    Map<String, dynamic> params = {};
    params["description"] = description;
    params["title"] = title;
    params["start_date"] = startDate;
    params["end_date"] = endDate;
    params["cover_image"] = coverImage;
    params["venue_name"] = venueName;
    params["venue_location"] = venueLocation;
    params["link"] = link;
    return safePostApiCall(
        uri: uri,
        params: params,
        jsonParser: addAlbumEntityFromJson,
        requiredLogin: true);
  }

  Future<CallResult<AddAlbumEntity>> updateAlbumsEntry(
      String albumId,
      String title,
      String startDate,
      String endDate,
      String description,
      String coverImage,
      String venueName,
      String venueLocation,
      String link) async {
    final uri = Uri.parse(
        "${Environment.baseUrl}?route=apiv2/album/update");

    Map<String, dynamic> params = {};
    params["album_id"] = albumId;
    params["description"] = description;
    params["title"] = title;
    params["start_date"] = startDate;
    params["end_date"] = endDate;
    params["cover_image"] = coverImage;
    params["venue_name"] = venueName;
    params["venue_location"] = venueLocation;
    params["link"] = link;
    return safePostApiCall(
        uri: uri,
        params: params,
        jsonParser: addAlbumEntityFromJson,
        requiredLogin: true);
  }

  Future<CallResult<AddAlbumEntity>> deleteAlbumsEntry(
      String albumId,
      ) async {
    final uri = Uri.parse(
        "${Environment.baseUrl}?route=apiv2/album/delete");

    Map<String, dynamic> params = {};
    params["album_id"] = albumId;

    return safePostApiCall(
        uri: uri,
        params: params,
        jsonParser: addAlbumEntityFromJson,
        requiredLogin: true);
  }
}
