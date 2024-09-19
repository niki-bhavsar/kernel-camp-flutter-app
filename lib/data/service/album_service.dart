import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import '../entity/albums_list_entity.dart';
import 'base_service.dart';

class AlbumServices extends BaseService {
  Future<CallResult<AlbumsListEntity>> getAlbums() {
    final uri = toApiUri("apiv2/album/get");
    return safeGetApiCall(
      uri: uri,
      jsonParser: albumsListEntityFromJson,
    );
  }

  Future<CallResult<BaseEntity>> addOrUpdateAlbum(
    String title,
    String startDate,
    String endDate,
    String description,
    String coverImage,
    String venueName,
    String venueLocation,
    String link, {
    String? albumId,
  }) {
    Map<String, dynamic> params = {};

    Uri uri = toApiUri("apiv2/album/add");
    if (albumId != null && albumId.isNotEmpty) {
      uri = toApiUri("apiv2/album/update");
      params["album_id"] = albumId;
    }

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
      jsonParser: baseEntityFromJson,
    );
  }

  Future<CallResult<BaseEntity>> deleteAlbum(String albumId) {
    final uri = toApiUri("apiv2/album/delete");
    Map<String, dynamic> params = {"album_id": albumId};
    return safePostApiCall(
      uri: uri,
      params: params,
      jsonParser: baseEntityFromJson,
    );
  }
}
